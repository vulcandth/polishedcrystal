'use strict';
(async () => {
const element=document.getElementById('data');
const bytes=Uint8Array.from(atob(element.textContent.trim()),c=>c.charCodeAt(0));
const text=await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))).text();
const report = JSON.parse(text);
const $ = id => document.getElementById(id);
const limits = report.limits, labels = {scanline:'Sprites on one scanline',oam:'Total OAM entries',palettes:'Object palette slots'};
const sourceMaps = report.maps || [];
const traceCases = (report.trace?.maxima || []).map((c,i) => ({...c,id:i,scenario:`follower=${c.follower?'on':'off'},weather=${c.weather_minimum||0},emote=observed`,severity:c[c.metric]>c.limit?'exceeds':'below_limit'}));
const maps = sourceMaps.length ? sourceMaps : [...new Set(traceCases.map(c=>c.map))].map(name => ({map:name,width:(report.artwork?.[name]?.width||320)/16,height:(report.artwork?.[name]?.height||288)/16,cases:traceCases.filter(c=>c.map===name),location_cases:traceCases.filter(c=>c.map===name),objects:[],hotspots:[],glow_cells:[],connections:[],warnings:[],reachable:[]}));
let currentMap = null, currentCase = null, locationCell = null, selectedActor = null, visibleMaps = [], navigation = [];
const images = new Map();
const artwork = report.artwork || {};
function imageFor(name) {
  if (!artwork[name]) return null;
  if (!images.has(name)) {const img=new Image();img.onload=draw;img.src=artwork[name].data;images.set(name,img);}
  return images.get(name);
}
function follow(c) {return c.scenario.includes('follower=on');}
function accepts(c) {
  if ($('resource').value!=='all' && c.metric!==$('resource').value) return false;
  if ($('follower').value!=='both' && follow(c)!==($('follower').value==='on')) return false;
  if ($('weather').value!=='both' && !!(c.weather_oam||c.weather_minimum)!==($('weather').value==='on')) return false;
  if ($('effects').value!=='both' && (c.effects_mode==='movement')!==($('effects').value==='on')) return false;
  if ($('emote').value!=='both' && !!c.emote!==($('emote').value==='on')) return false;
  return true;
}
function gaps(m) {return [...(m.warnings||[]),...(m.script_warnings||[]),...(m.visibility_warnings||[])];}
function exceeds(c) {return c[c.metric]>c.limit;}
function cases(m) {return (m.location_cases||m.cases).filter(accepts);}
function peaks(m) {return m.cases.filter(accepts);}
function caseText(c) {return `${labels[c.metric]} ${c[c.metric]}/${c.limit} · (${c.player.join(', ')})`;}
function scenarioText(c) {return `${follow(c)?'Pikachu visible':'No follower'} · ${c.weather_oam||c.weather_minimum?`weather +${c.weather_oam||c.weather_minimum} OAM`:'clear'} · ${c.emote?'emote: '+c.emote:'no emote'} · ${c.effects_mode==='movement'?'movement effects: '+((c.temporary_effects||[]).join(', ')||'eligible'):'no movement effects'} · ${['morning','day','night','evening'][c.time]||c.confidence}`;}
function addText(parent,tag,text,cls) {const e=document.createElement(tag);e.textContent=text;if(cls)e.className=cls;parent.append(e);return e;}
function button(parent,text,fn,cls='') {const b=addText(parent,'button',text,cls);b.type='button';b.onclick=fn;return b;}
function setHash() {if(currentMap&&currentCase) history.replaceState(null,'',`#${encodeURIComponent(currentMap.map)}/${currentCase.id}`);}
function stats() {
  $('stats').replaceChildren();
  const badMaps=maps.filter(m=>cases(m).some(exceeds));
  const positions=new Set(badMaps.flatMap(m=>cases(m).filter(exceeds).map(c=>m.map+':'+c.player.join(','))));
  const cards=[['Candidate maps',badMaps.length,'problems'],['Candidate locations',positions.size,'problems'],['Coverage gaps',maps.filter(m=>gaps(m).length).length,'gaps']];
  for(const [label,value,status] of cards){const b=button($('stats'),'',()=>{$('status').value=status;rebuild();},'stat');addText(b,'strong',String(value));addText(b,'span',label);}
  for(const metric of Object.keys(limits)){const total=maps.reduce((n,m)=>n+peaks(m).filter(c=>c.metric===metric&&exceeds(c)).length,0);const b=button($('stats'),'',()=>{$('resource').value=metric;$('status').value='problems';rebuild();},'stat');addText(b,'strong',String(total));addText(b,'span',`${metric} exceeded peaks`);}
}
function rebuild(preferMap=null,preferCase=null) {
  stats();
  const query=$('search').value.toLowerCase(), status=$('status').value;
  visibleMaps=maps.filter(m=>m.map.toLowerCase().includes(query) && (status==='all'||status==='gaps'&&gaps(m).length||status==='problems'&&cases(m).some(exceeds)));
  visibleMaps.sort((a,b)=>Math.max(0,...peaks(b).map(c=>c[c.metric]/c.limit))-Math.max(0,...peaks(a).map(c=>c[c.metric]/c.limit))||a.map.localeCompare(b.map));
  $('maps').replaceChildren();$('map-count').textContent=`${visibleMaps.length} / ${maps.length} maps`;
  navigation=[];
  for(const m of visibleMaps) {
    const bad=cases(m).filter(exceeds), count=new Set(bad.map(c=>c.player.join(','))).size;
    const b=button($('maps'),'',()=>selectMap(m),'mapbutton');b.dataset.map=m.map;addText(b,'strong',m.map);
    addText(b,'small',gaps(m).length?`${gaps(m).length} coverage gaps`:`${count} candidate positions · ${peaks(m).filter(exceeds).map(c=>c.metric).filter((v,i,a)=>a.indexOf(v)===i).join(', ')||'No exceeded peaks'}`);
    const items=peaks(m).filter(c=>status==='all'||exceeds(c));for(const c of items)navigation.push([m,c]);
  }
  const desired=visibleMaps.find(m=>m.map===preferMap)||visibleMaps.find(m=>m===currentMap)||visibleMaps[0];
  if(desired){selectMap(desired,preferCase);}else{currentMap=null;currentCase=null;render();}
}
function selectMap(m,caseId=null) {
  currentMap=m;locationCell=null;selectedActor=null;
  const list=peaks(m), preferred=list.find(c=>c.id===caseId)||cases(m).find(c=>c.id===caseId);
  currentCase=preferred||list.find(exceeds)||list[0]||null;
  if(preferred&&!list.includes(preferred))locationCell=preferred.player;
  render();
}
function selectCase(c) {currentCase=c;selectedActor=null;setHash();renderCaseList();renderDetails();draw();updateNav();}
function updateNav() {
  const i=navigation.findIndex(([m,c])=>m===currentMap&&c.id===currentCase?.id);
  $('navigation').textContent=navigation.length?`${i<0?'Location selected':`${i+1} / ${navigation.length}`} · peak-case navigation`:'No cases match';
  $('previous').disabled=!navigation.length;$('next').disabled=!navigation.length;
}
function navigate(delta) {if(!navigation.length)return;let i=navigation.findIndex(([m,c])=>m===currentMap&&c.id===currentCase?.id);i=(Math.max(i,0)+delta+navigation.length)%navigation.length;selectMap(navigation[i][0],navigation[i][1].id);}
function render() {
  for(const b of $('maps').children)b.setAttribute('aria-current',String(b.dataset.map===currentMap?.map));
  $('map-title').textContent=currentMap?.map||'No maps match these filters';
  $('summary').textContent=currentMap?(currentMap.reachable_cells===undefined?'Observed replay frames. No-follower rows are demand-only counterfactuals.':`${currentMap.reachable_cells} terrain-reachable cells · ${new Set(cases(currentMap).filter(exceeds).map(c=>c.player.join(','))).size} candidate positions. ${currentMap.warnings.join(' ')}`):'Try another resource, follower setting, or All maps.';
  $('script-coverage').textContent=gaps(currentMap||{}).join('\n')||'No unresolved callback or literal movement commands found. Shared scripts, trigger order and runtime starts still require replay.';
  $('path-review').textContent=(currentMap?.follower_path_candidates||[]).map(p=>`${p.source}: ${p.object}, ${p.label}\n  Possible follower landings: ${p.crossings.map(c=>`(${c.follower.join(',')})`).join(' ')}`).join('\n\n')||'No literal NPC path crossings with terrain-reachable follower positions found.';
  $('art-note').textContent=artwork[currentMap?.map]?.note||'Map artwork was not included in this report.';
  renderCaseList();renderDetails();draw();updateNav();setHash();
}
function renderCaseList() {
  $('cases').replaceChildren();$('casepicker').replaceChildren();
  if(!currentMap)return;
  let list=locationCell?cases(currentMap).filter(c=>c.player[0]===locationCell[0]&&c.player[1]===locationCell[1]):peaks(currentMap);
  list=list.filter(c=>$('status').value==='all'||exceeds(c));
  list.sort((a,b)=>b[b.metric]/b.limit-a[a.metric]/a.limit);
  for(const c of list){const option=addText($('casepicker'),'option',caseText(c)+' · '+scenarioText(c));option.value=c.id;const b=button($('cases'),'',()=>selectCase(c),'casebutton');b.setAttribute('aria-current',String(c.id===currentCase?.id));addText(b,'span',caseText(c),exceeds(c)?'bad':'good');addText(b,'small',scenarioText(c));}
  if(currentCase)$('casepicker').value=currentCase.id;
  if(!list.length)addText($('cases'),'p','No cases at this location for these filters.');
}
function paletteText(p) {if(!p)return '';const glow=v=>report.glow_types?.[v]||String(v);return `${p[0]} ${typeof p[1]==='number'?'0x'+p[1].toString(16).padStart(2,'0'):p[1]} · glow ${glow(p[3])} → ${glow(p[2])}`;}
function actors() {
  const c=currentCase;if(!c)return [];
  if(c.actors)return [...c.actors.map(a=>({...a,selected:true})),...(c.placements||[])];
  return (c.contributors||[]).map(a=>({...a,id:a.struct===0?'player':a.struct===1?'follower':`#${a.map_object}`,position:[a.x,a.y],selected:true}));
}
function renderDetails() {
  $('budgets').replaceChildren();$('actors').replaceChildren();$('detail').textContent='';
  $('case-title').textContent=currentCase?caseText(currentCase):'No selected case';
  $('visibility').textContent='';$('scanline-note').textContent='';
  $('resource-summary').textContent='';$('assumption').textContent='';$('focus-note').textContent='';
  if(!currentCase)return;
  const c=currentCase;
  for(const metric of Object.keys(limits)){const row=addText($('budgets'),'div','', 'budget');addText(row,'span',labels[metric]);addText(row,'strong',`${c[metric]} / ${limits[metric]}`,c[metric]>limits[metric]?'bad':'good');}
  $('resource-summary').textContent=`Selected resource: ${labels[c.metric]}. ${scenarioText(c)}. ${c.context||'Emulator snapshot'}.`;
  $('assumption').textContent=(currentMap?.manual_review ? currentMap.manual_review+' ' : '')+(c.witness_note||c.note||'')+(currentMap?.script_warnings?.length?` ${currentMap.script_warnings.length} unresolved script paths; see map coverage below.`:'');
  const hidden=c.visibility?.hidden_objects||[];
  $('visibility').textContent=c.visibility?`${c.visibility.conditions.join(' OR ')||'Explored event state'}. Hidden objects: ${hidden.join(', ')||'none established'}.\n${c.visibility.evidence.join('\n')}`:'Visibility observed in emulator snapshot.';
  $('scanline-note').textContent=c.offscreen_scanline_entries!==null&&c.offscreen_scanline_entries!==undefined&&c.metric==='scanline'?`${c.scanline-c.offscreen_scanline_entries} entries intersect the screen on this line; ${c.offscreen_scanline_entries} emitted entries are horizontally invisible. Hardware counts both. Normal overworld frames can emit objects on either horizontal loading edge; objects outside the loading window are excluded.`:'';
  $('focus-note').textContent=`Player (${c.player.join(', ')}). Solid rectangle is the 10×9-tile screen; dashed rectangle includes the extra loading cell on every side. Select an object for its movement envelope.`;
  for(const a of actors()){const b=button($('actors'),'',()=>{selectedActor=selectedActor===a.id?null:a.id;renderDetails();draw();},'actor');b.setAttribute('aria-current',String(selectedActor===a.id));addText(b,'span',`${a.selected?'●':'○'} ${a.id} at (${a.position.join(', ')})`);addText(b,'small',paletteText(a.palette)||`${a.candidate_cells||1} possible cells${a.selected?' · contributes to bound':' · alternative candidate'}`);if(a.source)addText(b,'small',a.source);if(a.trigger)addText(b,'small',a.trigger);if(c.metric==='scanline'&&a.hardware_on_scanline!==undefined)addText(b,'small',`${a.hardware_on_scanline} hardware entries · ${a.visible_on_scanline} intersect screen`);if(a.scripted_paths?.length)addText(b,'small',`${a.scripted_paths.length} scripted path candidates`);if(a.previous&&a.previous.join(',')!==a.position.join(','))addText(b,'small',`Glow origin (${a.previous.join(', ')})`);}
  $('detail').textContent=JSON.stringify(c,null,2);
}
function drawWorld(ctx,view,scale) {
  const m=currentMap,c=currentCase;ctx.fillStyle='#0c121b';ctx.fillRect(0,0,ctx.canvas.width,ctx.canvas.height);
  function art(name,x=0,y=0){const img=imageFor(name);if(img?.complete&&img.naturalWidth)ctx.drawImage(img,(x-view.x)*scale,(y-view.y)*scale,img.naturalWidth/16*scale,img.naturalHeight/16*scale);}
  for(const conn of m.connections||[]){if(c?.context==='retained:'+conn[0])art(conn[0],conn[1],conn[2]);}
  art(m.map);
  if(!artwork[m.map]){ctx.fillStyle='#24354a';ctx.fillRect(-view.x*scale,-view.y*scale,m.width*scale,m.height*scale);}
  if($('reach').checked){ctx.fillStyle='#32cdd249';for(const [x,y] of m.reachable||[])ctx.fillRect((x-view.x)*scale,(y-view.y)*scale,scale,scale);}
  const glowCells=[...(m.glow_cells||[])];for(const conn of m.connections||[]){if(c?.context==='retained:'+conn[0]){const neighbor=maps.find(n=>n.map===conn[0]);for(const [x,y,g] of neighbor?.glow_cells||[])glowCells.push([x+conn[1],y+conn[2],g]);}}
  if($('glow').checked){for(const [x,y,g] of glowCells){ctx.fillStyle=g===1?'#ffac444f':'#cb8cff4f';ctx.fillRect((x-view.x)*scale,(y-view.y)*scale,scale,scale);ctx.strokeStyle='#ffc079aa';ctx.lineWidth=1;ctx.strokeRect((x-view.x)*scale+.5,(y-view.y)*scale+.5,scale-1,scale-1);}}
  if($('heat').checked){const spots=new Map();for(const h of m.hotspots||[]){const cs=(h.case_ids||[]).map(i=>(m.location_cases||[]).find(c=>c.id===i)).filter(c=>c&&accepts(c)&&exceeds(c));if(cs.length)spots.set(h.x+','+h.y,h);}ctx.fillStyle='#ef405959';for(const h of spots.values())ctx.fillRect((h.x-view.x)*scale,(h.y-view.y)*scale,scale,scale);}
  if($('anchors').checked){ctx.fillStyle='#fff';ctx.strokeStyle='#172430';ctx.lineWidth=1;for(const obj of m.objects||[]){if(c?.visibility?.hidden_objects.includes(obj.id))continue;ctx.beginPath();ctx.arc((obj.x+.5-view.x)*scale,(obj.y+.5-view.y)*scale,Math.max(1.4,scale*.12),0,Math.PI*2);ctx.fill();ctx.stroke();}}
  if($('gridlines').checked){ctx.strokeStyle='#1c283f77';ctx.lineWidth=.5;for(let x=Math.ceil(view.x);x<view.x+view.width;x++){ctx.beginPath();ctx.moveTo((x-view.x)*scale,0);ctx.lineTo((x-view.x)*scale,view.height*scale);ctx.stroke();}for(let y=Math.ceil(view.y);y<view.y+view.height;y++){ctx.beginPath();ctx.moveTo(0,(y-view.y)*scale);ctx.lineTo(view.width*scale,(y-view.y)*scale);ctx.stroke();}}
}
function drawOverlay(ctx,view,scale,focus) {
  const c=currentCase;if(!c)return;
  const origin=c.screen||{x:c.player[0]-4,y:c.player[1]-4,width:10,height:9};
  const load=c.load_window||{x:c.player[0]-5,y:c.player[1]-5,width:12,height:11};
  function rectangle(r,color,dash=[]){ctx.strokeStyle=color;ctx.lineWidth=2;ctx.setLineDash(dash);ctx.strokeRect((r.x-view.x)*scale,(r.y-view.y)*scale,r.width*scale,r.height*scale);ctx.setLineDash([]);}
  if(focus){ctx.fillStyle='#00000066';const sx=(origin.x-view.x)*scale,sy=(origin.y-view.y)*scale;ctx.fillRect(0,0,ctx.canvas.width,sy);ctx.fillRect(0,sy+origin.height*scale,ctx.canvas.width,ctx.canvas.height);ctx.fillRect(0,sy,sx,origin.height*scale);ctx.fillRect(sx+origin.width*scale,sy,ctx.canvas.width,origin.height*scale);}
  rectangle(load,'#ffce78',[6,4]);rectangle(origin,'#74e4c1');
  if(c.metric==='scanline'){const y=(origin.y-view.y+c.scanline_y/16)*scale;ctx.strokeStyle='#ff789f';ctx.lineWidth=2;ctx.beginPath();ctx.moveTo((origin.x-view.x)*scale,y);ctx.lineTo((origin.x+10-view.x)*scale,y);ctx.stroke();}
  for(const a of actors()) {
    const p=a.position, active=selectedActor===a.id;
    if(active){ctx.fillStyle='#cba5ff44';for(const [x,y] of a.domain||[p])ctx.fillRect((x-view.x)*scale,(y-view.y)*scale,scale,scale);for(const path of a.scripted_paths||[]){ctx.strokeStyle='#81d4f8';ctx.lineWidth=2;ctx.beginPath();path.path.forEach(([x,y],i)=>{const px=(x+.5-view.x)*scale,py=(y+.5-view.y)*scale;i?ctx.lineTo(px,py):ctx.moveTo(px,py);});ctx.stroke();}if(a.previous){ctx.strokeStyle='#fff4ad';ctx.lineWidth=3;ctx.beginPath();ctx.moveTo((a.previous[0]+.5-view.x)*scale,(a.previous[1]+.5-view.y)*scale);ctx.lineTo((p[0]+.5-view.x)*scale,(p[1]+.5-view.y)*scale);ctx.stroke();}}
    const x=(p[0]+(a.effect?.9:.5)-view.x)*scale,y=(p[1]+(a.effect?1:.5)-view.y)*scale+(a.id==='emote'?-scale:0);
    ctx.globalAlpha=a.selected?1:.5;
    ctx.strokeStyle=active?'#ffffff':'#172430';ctx.lineWidth=active?3:1.5;
    ctx.fillStyle=a.id==='player'?'#176e9b':a.id==='follower'?'#a57a13':a.id==='emote'?'#c6435a':a.effect?'#357364':'#7954a3';
    ctx.beginPath();ctx.arc(x,y,Math.max(3,scale*.32),0,Math.PI*2);ctx.fill();ctx.setLineDash(a.selected?[]:[2,2]);ctx.stroke();ctx.setLineDash([]);
    if(scale>=12){ctx.font=`bold ${Math.max(9,Math.min(15,scale*.43))}px system-ui`;ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillStyle='#fff';ctx.fillText(a.id==='player'?'P':a.id==='follower'?'F':a.id==='emote'?'!':a.effect?{grass:'G',splash:'W',shadow:'S',dust:'D'}[a.effect]:a.id.split('#').at(-1),x,y);}
    if(focus&&a.shape&&(a.selected||active)){ctx.strokeStyle=active?'#f4eeff':'#d6b4ffb0';ctx.lineWidth=1;for(const [dx,dy] of a.shape){const bx=p[0]+((a.phase_x||0)+dx)/16,by=p[1]+((a.y_offset||0)+(a.phase_y||0)+dy)/16;ctx.strokeRect((bx-view.x)*scale,(by-view.y)*scale,scale/2,scale/2);}}
    ctx.globalAlpha=1;
  }
  if(focus){ctx.fillStyle='#101720dd';ctx.fillRect(4,4,235,22);ctx.font='12px system-ui';ctx.textAlign='left';ctx.textBaseline='middle';ctx.fillStyle='#ffc977';ctx.fillText(`Load anchors: x ${load.x}…${load.x+load.width-1}, y ${load.y}…${load.y+load.height-1}`,10,15);}
}
let overviewView=null,overviewScale=1;
function draw() {
  for(const id of ['overview','focus']){const canvas=$(id),ctx=canvas.getContext('2d');if(!currentMap){canvas.width=1;canvas.height=1;continue;}
    const focus=id==='focus';const view=focus&&currentCase?{x:currentCase.player[0]-6,y:currentCase.player[1]-6,width:14,height:13}:{x:0,y:0,width:currentMap.width,height:currentMap.height};
    const scale=focus?40:Math.max(3,Math.min(16,640/view.width,470/view.height));canvas.width=Math.ceil(view.width*scale);canvas.height=Math.ceil(view.height*scale);ctx.imageSmoothingEnabled=false;
    drawWorld(ctx,view,scale);drawOverlay(ctx,view,scale,focus);
    if(!focus){overviewView=view;overviewScale=scale;}
  }
}
function mapPoint(e){const r=$('overview').getBoundingClientRect();return [Math.floor((e.clientX-r.left)*$('overview').width/r.width/overviewScale+overviewView.x),Math.floor((e.clientY-r.top)*$('overview').height/r.height/overviewScale+overviewView.y)];}
$('overview').onmousemove=e=>{if(!currentMap)return;const p=mapPoint(e), cs=cases(currentMap).filter(c=>c.player.join(',')===p.join(',')), g=currentMap.glow_cells?.find(g=>g[0]===p[0]&&g[1]===p[1]);$('position').textContent=`(${p.join(', ')}) · ${cs.filter(exceeds).length} exceeded cases${g?' · glow '+(report.glow_types?.[g[2]]||g[2]):''}`;};
$('overview').onclick=e=>{if(!currentMap)return;const p=mapPoint(e),cs=cases(currentMap).filter(c=>c.player.join(',')===p.join(',')&&exceeds(c));if(cs.length){locationCell=p;selectCase(cs[0]);}else{$('position').textContent=`(${p.join(', ')}) has no retained exceeded case for these filters.`;}};
$('casepicker').onchange=()=>{const c=cases(currentMap).find(c=>String(c.id)===$('casepicker').value);if(c)selectCase(c);};
$('all-locations').onclick=()=>{locationCell=null;renderCaseList();};
$('previous').onclick=()=>navigate(-1);$('next').onclick=()=>navigate(1);
for(const id of ['status','resource','follower','weather','emote','effects'])$(id).onchange=()=>rebuild();
$('search').oninput=()=>rebuild();for(const id of ['heat','glow','reach','gridlines','anchors'])$(id).onchange=draw;
$('metadata').textContent=JSON.stringify({...report,maps:undefined,trace:undefined,artwork:undefined},null,2);
const [hashMap,hashId]=decodeURIComponent(location.hash.slice(1)).split('/');
if(hashMap&&maps.some(m=>m.map===hashMap))$('status').value='all';
if(!sourceMaps.length)$('status').value='all';
rebuild(hashMap,hashId===undefined?null:Number(hashId));

})().catch(error=>{document.getElementById('summary').textContent='Could not open report: '+error.message;console.error(error);});
