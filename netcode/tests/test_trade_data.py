"""Protect the compact, standalone server tables against changes in the game."""

import re
from collections import Counter
from pathlib import Path

import pytest

from netcode.pokemon import (
    ANY,
    COSMETIC_MAX,
    EXTRA_FORMS,
    FEMALE,
    GENDERLESS,
    GROWTH,
    MALE,
    fixed_gender,
    valid_species,
)

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data/pokemon"
pytestmark = pytest.mark.skipif(not (DATA / "base_stats.asm").exists(), reason="requires the game source")


def test_species_and_forms_follow_the_game():
    constants = (ROOT / "constants/pokemon_constants.asm").read_text(encoding="utf-8")
    base = constants.split("DEF NUM_SPECIES", 1)[0]
    names = re.findall(r"^\s*const(?:_skip|\s+(\w+))", base, re.MULTILINE)
    species = {name: i for i, name in enumerate(names, 1) if name and name != "EGG"}
    assert set(species.values()) == {i for i in range(512) if valid_species(i)}
    assert len(GROWTH) == len(names) + 1

    cosmetic, variants = (DATA / "variant_forms.asm").read_text(encoding="utf-8").split(
        "VariantSpeciesAndFormTable:"
    )
    rows = re.compile(r"^\s*dp\s+(\w+),\s+(\w+)", re.MULTILINE)
    counts = Counter(species[name] for name, form in rows.findall(cosmetic) if form != "PICHU_SPIKY_EARED_FORM")
    assert {mon: count + 1 for mon, count in counts.items()} == COSMETIC_MAX

    # Regional forms have explicit values. The other variants follow ext_const
    # numbering, including the red form just after the last Magikarp pattern.
    forms = {key: int(n) for key, n in re.findall(r"DEF (\w+_FORM) EQU (\d+)", constants)}
    for group in constants.split("DEF FIRST_VARIANT_FORM_MON", 1)[1].split("ext_const_def ")[1:]:
        start = COSMETIC_MAX[species["MAGIKARP"]] + 1 if group.startswith("NUM_MAGIKARP") else 2
        for i, name in enumerate(re.findall(r"^\s*ext_const (\w+)", group, re.MULTILINE), start):
            forms[name] = i
    extra = [(species[name], forms[form]) for name, form in rows.findall(variants)]
    assert set(extra) == {(mon, form) for form, ids in EXTRA_FORMS.items() for mon in ids}

    files = re.findall(r'^INCLUDE "([^"]+)"', (DATA / "base_stats.asm").read_text(encoding="utf-8"), re.MULTILINE)
    entries = [(i, 1) for i in range(1, len(names) + 1)] + extra
    for (mon, form), path in zip(entries, files, strict=True):
        if not valid_species(mon):
            continue
        stats = (ROOT / path).read_text(encoding="utf-8")
        growth = ("MEDIUM_FAST", "MEDIUM_SLOW", "FAST", "SLOW")[int(GROWTH[mon])]
        assert set(re.findall(r"^\s*db\s+GROWTH_(\w+)", stats, re.MULTILINE)) == {growth}, path
        genders = re.findall(r"^\s*dn\s+GENDER_(\w+)", stats, re.MULTILINE)
        fixed = {"F0": MALE, "F100": FEMALE, "UNKNOWN": GENDERLESS}
        assert {fixed.get(g, ANY) for g in genders} == {fixed_gender(mon, form)}, path
