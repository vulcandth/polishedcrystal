"""Direct Trade Corner records. Guest sockets need no optional dependencies."""

from __future__ import annotations

import hmac
from dataclasses import dataclass, field
from enum import IntEnum
from struct import Struct

# A request and its response share a sequence number. Only responses set bit 7.
HEADER = Struct(">16sIHBB")  # challenge, saved connection counter, sequence, verb, body size
PREFIX = Struct(">8sB")  # public key handle, length including SIV
REPLY = 0x80
MAX_SEALED = 128


class Action(IntEnum):
    PAIR = 1
    SIGNIN = 2
    RECEIPT = 3
    DEPOSIT = 4
    SEARCH = 5
    COLLECT = 6
    BROWSE = 7


def check_support() -> None:
    try:
        keys = Keys.derive(bytes(16))
        test = keys.seal(bytes(16), 1, 0, Action.SIGNIN, b"")
        keys.open(test, bytes(16), 0)
    except ImportError as exc:
        raise RuntimeError("Install the netcode[corner] extra to use --database") from exc


@dataclass(frozen=True)
class Keys:
    handle: bytes
    material: bytes = field(repr=False)

    @classmethod
    def derive(cls, secret: bytes) -> Keys:
        """NIST SP 800-108 counter mode. Three one-block AES-CMAC inputs."""
        from cryptography.hazmat.primitives.ciphers.algorithms import AES128
        from cryptography.hazmat.primitives.kdf.kbkdf import (
            KBKDFCMAC,
            CounterLocation,
            Mode,
        )

        kdf = KBKDFCMAC(
            algorithm=AES128, mode=Mode.CounterMode, length=48, rlen=4, llen=4,
            location=CounterLocation.BeforeFixed, label=b"PO-TC-1", context=b"", fixed=None,
        )
        derived = kdf.derive(secret)
        return cls(derived[:8], derived[16:])

    def seal(self, challenge: bytes, counter: int, sequence: int, verb: int, body: bytes) -> bytes:
        from cryptography.hazmat.primitives.ciphers.aead import AESSIV

        plain = HEADER.pack(challenge, counter, sequence, verb, len(body)) + body
        # Including the length makes the block padding unambiguous. The Game
        # Boy needs only the complete-block case of RFC 5297 (no extra AD).
        sealed = AESSIV(self.material).encrypt(plain + bytes(-len(plain) % 16), [])
        if len(sealed) > MAX_SEALED:
            raise ValueError("Trade Corner record too large")
        return PREFIX.pack(self.handle, len(sealed)) + sealed

    def open(self, record: bytes, challenge: bytes, sequence: int, *, reply: bool = False
             ) -> tuple[int, Action, bytes]:
        from cryptography.exceptions import InvalidTag
        from cryptography.hazmat.primitives.ciphers.aead import AESSIV

        if len(record) < PREFIX.size:
            raise PermissionError("incomplete envelope")
        handle, size = PREFIX.unpack_from(record)
        if (handle != self.handle or not 48 <= size <= MAX_SEALED or size % 16
                or size + PREFIX.size != len(record)):
            raise PermissionError("invalid envelope")
        try:
            plain = AESSIV(self.material).decrypt(record[PREFIX.size:], [])
        except InvalidTag:
            raise PermissionError("invalid record") from None
        nonce, counter, number, verb, length = HEADER.unpack_from(plain)
        end = HEADER.size + length
        if (not hmac.compare_digest(nonce, challenge) or number != sequence
                or bool(verb & REPLY) != reply or not 0 <= len(plain) - end < 16 or any(plain[end:])):
            raise PermissionError("unexpected record")
        try:
            action = Action(verb & 0x7F)
        except ValueError:
            raise PermissionError("unknown action") from None
        return counter, action, plain[HEADER.size:end]
