"""Trade Corner validation for this branch's 48-byte party records."""

from __future__ import annotations

from dataclasses import dataclass

from .constants import (
    MON_NAME_LENGTH,
    NAME_LENGTH,
    PARTY_LENGTH,
    PARTYMON_STRUCT_LENGTH,
    Error,
)

RECORD_SIZE = PARTYMON_STRUCT_LENGTH + MON_NAME_LENGTH + NAME_LENGTH
ANY, MALE, FEMALE, GENDERLESS = range(4)
# See constants/pokemon_constants.asm and data/pokemon/variant_forms.asm.
# 0xff is Egg and 0x100 is padding. Form 1 is the base form.
GENDERLESS_IDS = {81, 82, 100, 101, 120, 121, 132, 137, 144, 145, 146, 150, 151,
                  201, 233, 243, 244, 245, 249, 250, 251, 265, 277}
FEMALE_IDS = {29, 30, 31, 113, 115, 124, 238, 241, 242, 261}
MALE_IDS = {32, 33, 34, 106, 107, 128, 236, 237}
EXTRA_FORMS = {
    2: {19, 20, 26, 27, 28, 37, 38, 50, 51, 52, 53, 74, 75, 76, 88, 89, 103, 105,
        128, 150, 285, 288},
    3: {52, 77, 78, 79, 80, 83, 110, 122, 128, 144, 145, 146, 199, 222},
    4: {58, 59, 100, 101, 157, 211, 215},
    5: {128, 194},
    21: {130},
}
COSMETIC_MAX = {24: 6, 25: 6, 129: 20, 201: 28}

# Species-indexed growth curves (0..3 in data/growth_rates.asm order).
# Include the unused species slots so extended IDs work without remapping.
GROWTH = (
    "0111111111000000111000000000011111122002200111000000000000331111111111113"
    "3111000000000000033111000000033000000033200000033000003333300000000003333"
    "3333311111111110000222203302222001111220111121100000102000000102200131000"
    "0332002333300003200000323333333312023321002331003000200013000200300100000"
)


class TradeError(Exception):
    def __init__(self, code: Error) -> None:
        self.code = code
        super().__init__(code.name)


def valid_species(species: int) -> bool:
    return 1 <= species <= 254 or 257 <= species <= 291


def fixed_gender(species: int, form: int = 1) -> int:
    if species in GENDERLESS_IDS:
        return GENDERLESS
    if species in FEMALE_IDS:
        return FEMALE
    if species in MALE_IDS or (species, form) == (285, 2):
        return MALE
    return ANY


def check_request(species: int, preference: int) -> None:
    if (not valid_species(species) or preference not in (ANY, MALE, FEMALE)
            or (preference and fixed_gender(species) not in (ANY, preference))):
        raise TradeError(Error.BAD_INFO)


def minimum_exp(species: int, level: int) -> int:
    if level == 1:
        return 0
    cube = level ** 3
    return (cube, 6 * cube // 5 - 15 * level ** 2 + 100 * level - 140,
            4 * cube // 5, 5 * cube // 4)[int(GROWTH[species])]


def _name(raw: bytes) -> bytes:
    # No text commands. Terminate in the visible field and clear stale suffixes.
    text = raw.partition(b"\x53")[0]
    if not text or len(text) >= len(raw) or min(text) < 0x7F:
        raise TradeError(Error.UNTRADEABLE)
    return text.ljust(len(raw), b"\x53")


def summary(raw: bytes) -> bytes:
    """The ten bytes sent per slot by TC_Sync, including the extended species bit."""
    return raw[:1] + raw[6:8] + raw[17:22] + raw[34:36]


@dataclass(frozen=True, repr=False)
class TradeProfile:
    """An authenticated trainer and a minimal party snapshot. Contains no guest data."""
    trainer: bytes
    slots: tuple[bytes, ...] = ()

    @classmethod
    def login(cls, otid: int, name: bytes) -> TradeProfile:
        return cls(otid.to_bytes(2, "big") + _name(name))

    def snapshot(self, data: bytes) -> TradeProfile:
        count = data[0] if data else 0
        if not 1 <= count <= PARTY_LENGTH or len(data) != 1 + count * 10:
            raise TradeError(Error.BAD_INFO)
        return TradeProfile(self.trainer, tuple(data[i:i + 10] for i in range(1, len(data), 10)))

    def contains(self, record: bytes, *, exclude: int | None = None) -> bool:
        # HP changes between visits. Check species, OT, DVs and personality.
        identity = summary(record)[:8]
        return any(i != exclude and entry[:8] == identity for i, entry in enumerate(self.slots))

    def check_slot(self, slot: int, record: bytes) -> None:
        if not 0 <= slot < len(self.slots) or self.slots[slot] != summary(record):
            raise TradeError(Error.BAD_INFO)
        fit = any(i != slot and not entry[7] & 0x40 and any(entry[8:])
                  for i, entry in enumerate(self.slots))
        if not fit or self.contains(record, exclude=slot):
            raise TradeError(Error.UNTRADEABLE)


@dataclass(frozen=True)
class Pokemon:
    species: int
    gender: int
    level: int
    data: bytes

    @classmethod
    def parse(cls, raw: bytes) -> Pokemon:
        if len(raw) != RECORD_SIZE:
            raise TradeError(Error.BAD_INFO)
        bits = raw[21]
        species = raw[0] | ((bits & 0x20) << 3)
        form = bits & 0x1F
        if (not valid_species(species) or bits & 0x40 or raw[1]
                or not (1 <= form <= COSMETIC_MAX.get(species, 1)
                        or species in EXTRA_FORMS.get(form, ()))):
            # This also excludes the event-only Spiky-eared Pichu.
            raise TradeError(Error.UNTRADEABLE)
        level = raw[31]
        exp = int.from_bytes(raw[8:11], "big")
        if not 1 <= level <= 100 or raw[20] & 31 >= 25 or not raw[20] & 0x60:
            raise TradeError(Error.UNTRADEABLE)
        if not minimum_exp(species, level) <= exp <= minimum_exp(species, 100):
            raise TradeError(Error.UNTRADEABLE)
        if level < 100 and exp >= minimum_exp(species, level + 1):
            raise TradeError(Error.UNTRADEABLE)
        moves = raw[2:6].rstrip(b"\x00")
        if not moves or 0 in moves or 255 in moves or len(set(moves)) != len(moves):
            raise TradeError(Error.UNTRADEABLE)
        hp = int.from_bytes(raw[34:36], "big")
        maximum = int.from_bytes(raw[36:38], "big")
        if not 0 < maximum <= 999 or hp > maximum:
            raise TradeError(Error.UNTRADEABLE)
        gender = fixed_gender(species, form) or (FEMALE if bits & 0x80 else MALE)
        # OT occupies eight bytes. The last three store game metadata.
        data = raw[:48] + _name(raw[48:59]) + _name(raw[59:67]) + raw[67:]
        return cls(species, gender, level, data)
