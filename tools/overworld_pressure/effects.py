"""Transient effect bundles: every effect keeps its parent and consumes a struct."""
from functools import lru_cache
from itertools import product


@lru_cache(maxsize=16384)
def weighted_choices(groups, capacity):
    states = {(0,0): (0, ())}
    for group in groups:
        following = {}
        for (used,dust), (value, choices) in states.items():
            for i, (cost, weight, extra_dust) in enumerate(group):
                key=used+cost,dust+extra_dust
                if key[0] <= capacity and key[1]<=1 and (key not in following or value+weight > following[key][0]):
                    following[key] = value+weight, choices+(i,)
        states = following
    return max(states.values(), key=lambda x:x[0])


@lru_cache(maxsize=2048)
def palette_choices(groups, base, capacity):
    identities = sorted(set(base) | {p for g in groups for cost,keys,dust in g for p in keys}, key=str)
    bits = {p:1<<i for i,p in enumerate(identities)}
    states = {(sum(bits[p] for p in set(base)),0): (0, ())}
    for group in groups:
        following = {}
        for (mask,dust), (used, choices) in states.items():
            for i,(cost,keys,extra_dust) in enumerate(group):
                if used+cost>capacity or dust+extra_dust>1:continue
                added=mask
                for key in keys:added |= bits[key]
                key=added,dust+extra_dust
                if key not in following or used+cost<following[key][0]:
                    following[key] = used+cost, choices+(i,)
        states = following
    (mask,dust), (_, chosen) = max(states.items(), key=lambda item:item[0][0].bit_count())
    return mask.bit_count(), chosen


@lru_cache(maxsize=4096)
def follower_shadow_rows(body_shape, shadow_shape, origin, shadow_offsets):
    """Couple the fast follower jump's raised body to its attached shadow.

Follower interaction / STEP_BIKE / faster catch-up jumps end their shadow on
landing. The grounded body and live shadow never coexist. Keep all heights in
-12..-4 as a conservative envelope of the compiled jump table.
"""
    from .model import emitted_profile
    _, baseline = emitted_profile((body_shape,), (origin,), -4)
    rows = [0] * 144
    for height, offset in product(range(-12, -3), shadow_offsets):
        _, body = emitted_profile((body_shape,), (origin,), -4 + height)
        _, shadow = emitted_profile((shadow_shape,), (origin,), -4 + offset)
        rows = [max(old, b+s) for old,b,s in zip(rows,body,shadow)]
    return tuple(value-ground for value,ground in zip(rows,baseline))


class Effects:
    def __init__(self, analyzer):
        self.a, self.r = analyzer, analyzer.rom
        r=self.r
        self.defs={
            'grass': (r.c['PAL_OW_COPY_BG_GREEN'], ('FacingGrass1','FacingGrass2'), (0,)),
            'splash': (r.c['PAL_OW_BLUE'], ('FacingSplash1','FacingSplash2'), (0,)),
            'shadow': (r.c['PAL_OW_EMOTE_GRAY'], ('FacingShadow',), (12,14)),
            'dust': (r.c['PAL_OW_EMOTE_GRAY'], ('FacingBoulderDust1','FacingBoulderDust2'), (-4,2,8)),
        }

    def eligible(self, identity, obj, positions, cells, player):
        r=self.r
        result={}
        # DoStepSideEffect explicitly returns for FOLLOWER. Wandering NPCs use
        # RandomWalkContinue, which also does not call DoStepSideEffect.
        if identity=='player' or obj and obj.scripted:
            for kind,tiles in [('grass',(r.c['COLL_LONG_GRASS'],r.c['COLL_TALL_GRASS'])),('splash',(r.c['COLL_PUDDLE'],))]:
                points={p for p in positions if cells.get(p) in tiles}
                if points: result[kind]=points
        if identity in ('player','follower'):
            from .model import neighbors
            points={p for p in positions if cells.get(p,0)&0xf0==0xa0
                    and any(abs(q[0]-p[0])+abs(q[1]-p[1])==2 for q in neighbors(cells,r.permissions,p))}
            if identity=='follower':
                # FollowerScript's jump_in_place interaction and catch-up jumps
                # use SpawnShadow. The player has no free-standing jump action.
                points |= {p for p in positions if (r.permissions[cells.get(p,7)]&15)==0}
            if points:result['shadow']=points
        if obj:
            jumping={p for s in obj.scripted for p in s.get('jumps',[])}
            points=set(positions)&jumping
            if points:result['shadow']=points
            if 'STRENGTH_BOULDER' in r.name('SPRITEMOVEDATA_',obj.movement):
                # Only the boulder adjacent to the player can be actively pushed.
                points={p for p in positions if abs(p[0]-player[0])+abs(p[1]-player[1])==1
                        and (p[0]+p[0]-player[0],p[1]+p[1]-player[1]) in obj.positions}
                if points:result['dust']=points
        return result

    def augment(self, case, nearby, cells, player, fp, host, budget, fixed_oam, fixed_rows, actor_options):
        from .model import emitted_profile
        a,r=self.a,self.r
        groups=[]
        candidates={o.id:o for o,ps in nearby}
        fixed={v['id']:v for v in case['actors'] if v['id']!='emote'}
        specs=[]
        for identity,actor in fixed.items():
            specs.append((identity,candidates.get(identity),{tuple(actor['position'])},True))
        for o,ps in nearby:
            if o.id in fixed:continue
            ps={p for p in ps if not fp or not a.obstacle(o) or fp not in a.occupied(o,p)}
            if ps:specs.append((o.id,o,ps,False))
        if not any(self.eligible(i,o,ps,cells,player) for i,o,ps,fixed in specs):return None
        for identity,obj,positions,mandatory in specs:
            group=[{'cost':0,'oam':0,'rows':(0,)*144,'keys':(), 'body':None, 'effect':None}]
            if not mandatory:
                n,rows=a.contribution(obj,positions,player,True)
                for pal in a.options(obj,positions,cells,True):
                    group.append({'cost':1,'oam':n,'rows':rows,'keys':(pal,), 'body':(obj,positions,pal), 'effect':None})
            for kind,points in self.eligible(identity,obj,positions,cells,player).items():
                pal,names,offsets=self.defs[kind]
                shapes=tuple(r.face(n) for n in names)
                # Keep position/glow association so one NPC doesn't light two palettes at once.
                for glow in {r.glows.get(cells.get(p,0),0) for p in points}:
                    ps={p for p in points if r.glows.get(cells.get(p,0),0)==glow}
                    effect_key=('normal',pal,glow,glow)
                    origins=tuple(sorted({(64+16*(p[0]-player[0]),64+16*(p[1]-player[1])+offset) for p in ps for offset in offsets}))
                    n,rows=emitted_profile(shapes,origins,-4)
                    coupled = identity=='follower' and kind=='shadow'
                    if coupled:
                        origin=(64+16*(fp[0]-player[0]),64+16*(fp[1]-player[1]))
                        rows=follower_shadow_rows(r.face('FacingStepDown0'),shapes[0],origin,offsets)
                    keys=[()] if mandatory else [(key,) for key in a.options(obj,ps,cells,True) if key[2]==glow]
                    if not mandatory:
                        body_n,body_rows=a.contribution(obj,ps,player,True)
                        rows=tuple(x+y for x,y in zip(rows,body_rows));n+=body_n
                    for body_keys in keys:
                        group.append({'cost':1 if mandatory else 2,'oam':n,'rows':rows,
                                      'keys':body_keys+(effect_key,),
                                      'body':None if mandatory else (obj,ps,body_keys[0]),
                                      'effect':{'id':kind+':'+identity,'parent':identity,'kind':kind,'points':ps,
                                                'shapes':shapes,'offsets':offsets,'palette':effect_key,'coupled_follower':coupled,
                                                'trigger': ('follower interaction jump / catch-up jump' if identity=='follower' and kind=='shadow' else 'reachable ledge jump' if identity=='player' and kind=='shadow' else 'scripted jump' if kind=='shadow' else kind)}})
            groups.append(group)
        unconstrained = sum(max(v['cost'] for v in g) for g in groups)<=budget and sum(any(v['effect'] and v['effect']['kind']=='dust' for v in g) for g in groups)<=1
        if unconstrained:
            ochosen=tuple(max(range(len(g)),key=lambda i:g[i]['oam']) for g in groups)
            oam=sum(g[i]['oam'] for g,i in zip(groups,ochosen))
        else:
            weighted=tuple(tuple((v['cost'],v['oam'],int(bool(v['effect'] and v['effect']['kind']=='dust'))) for v in g) for g in groups)
            oam,ochosen=weighted_choices(weighted,budget)
        scans=[]
        for line in range(144):
            if unconstrained:
                chosen=tuple(max(range(len(g)),key=lambda i:g[i]['rows'][line]) for g in groups)
                weight=sum(g[i]['rows'][line] for g,i in zip(groups,chosen))
            else:
                key=tuple(tuple((v['cost'],v['rows'][line],int(bool(v['effect'] and v['effect']['kind']=='dust'))) for v in g) for g in groups)
                weight,chosen=weighted_choices(key,budget)
            scans.append((fixed_rows[line]+weight+case['weather_oam'],chosen))
        line=max(range(144),key=lambda y:scans[y][0])
        palette_groups=tuple(tuple((v['cost'],v['keys'],int(bool(v['effect'] and v['effect']['kind']=='dust'))) for v in g) for g in groups)
        pvalue,pchosen,pactors=-1,None,None
        for keys in product(*(sorted(o,key=str) for o in actor_options)):
            base=tuple(sorted(set(keys)|set(map(tuple,case['reserved_palettes'])),key=str))
            value,chosen=palette_choices(palette_groups,base,budget)
            if value>pvalue:
                pvalue,pchosen=value,chosen
                pactors=[{**actor,'palette':key,'position':options[key][0],'previous':options[key][1]}
                         for actor,key,options in zip(case['actors'],keys,actor_options)]
        result={**case,'effects_mode':'movement', 'oam':fixed_oam+oam+case['weather_oam'],
                'scanline':scans[line][0],'scanline_y':line,
                'palettes':pvalue+int(bool(case['weather_oam']))+len(case['reserved_palettes'])-len(set(map(tuple,case['reserved_palettes']))),
                '_effect_palette_actors':pactors,
                '_effect_groups':[[{k:v for k,v in option.items() if k!='rows'} for option in g] for g in groups],'_effect_choices':{'oam':ochosen,'scanline':scans[line][1],'palettes':pchosen}}
        return result

    def decorate(self, case):
        from .model import emitted_profile
        a=self.a
        case['actors']=[dict(actor) for actor in case['actors']]
        groups,choices=case.pop('_effect_groups'),case.pop('_effect_choices')[case['metric']]
        palette_actors=case.pop('_effect_palette_actors')
        if case['metric']=='palettes':case['actors']=[dict(actor) for actor in palette_actors]
        placements=[]
        for group,choice in zip(groups,choices):
            v=group[choice]
            if v['body']:
                obj,ps,pal=v['body']
                if case['metric']=='palettes':
                    options=a.glow_options(a.palette_cache[obj.id],ps,obj.positions,
                                           a._glow_context_cells,scripted=obj.scripted)
                    if pal in options:ps={options[pal][0]}
                place=a.placement(obj,ps,tuple(case['player']),case['metric'],case['scanline_y'])
                placements.append({**place,'id':obj.id,'selected':True,'palette':pal,'domain':sorted(ps),'source':obj.source,'scripted_paths':obj.scripted})
            effect=v['effect']
            if effect:
                best=None
                ps=effect['points']
                if v['body'] and case['metric']=='palettes':ps={tuple(placements[-1]['position'])}
                heights=range(-12,-3) if effect.get('coupled_follower') else (0,)
                for p,shape,offset,height in product(sorted(ps),effect['shapes'],effect['offsets'],heights):
                    origin=(64+16*(p[0]-case['player'][0]),64+16*(p[1]-case['player'][1])+offset)
                    n,rows=emitted_profile((shape,),(origin,),-4)
                    _,visible=emitted_profile((shape,),(origin,),-4,True)
                    count=rows[case['scanline_y']] if case['metric']=='scanline' else n
                    score=count
                    if effect.get('coupled_follower') and case['metric']=='scanline':
                        body_origin=(origin[0],origin[1]-offset)
                        _,body=emitted_profile((a.rom.face('FacingStepDown0'),),(body_origin,),-4+height)
                        score+=body[case['scanline_y']]
                    if best is None or score>best['_score']:
                        best={'id':effect['id'],'parent':effect['parent'],'effect':effect['kind'],'position':p,
                              'shape':shape,'y_offset':-4+offset,'phase_y':0,'selected':True,
                              'contribution':count,'palette':effect['palette'],'domain':sorted(ps),
                              '_score':score,'parent_jump_offset':height,
                              'trigger':effect['trigger'], 'hardware_on_scanline':rows[case['scanline_y']],
                              'visible_on_scanline':visible[case['scanline_y']]}
                best.pop('_score')
                if effect.get('coupled_follower'):
                    next(actor for actor in case['actors'] if actor['id']=='follower')['jump_offset']=best['parent_jump_offset']
                placements.append(best)
        case['placements']=placements
        case['offscreen_scanline_entries']=sum(p['hardware_on_scanline']-p['visible_on_scanline'] for p in placements) if case['metric']=='scanline' else None
        case['palette_options']=sorted({tuple(a['palette']) for a in case['actors']}|{tuple(p['palette']) for p in placements}|set(map(tuple,case['reserved_palettes'])),key=str)
        case['effect_structs']=sum(bool(p.get('effect')) for p in placements)
        case['temporary_effects']=[p['effect'] for p in placements if p.get('effect')]
        case['witness_note']='Movement-effect bound with parent + effect struct costs. Follower body/shadow heights are coupled; other actor/effect timing and unresolved event coexistence remain relaxed; confirm simultaneous states in a replay.'
