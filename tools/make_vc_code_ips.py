#!/usr/bin/env python3
"""CHS: code.ips for the Japanese Red/Green 3DS Virtual Console (Luma3DS game
patching: /luma/titles/<title id>/code.ips; Citra/Azahar: load/mods/<title
id>/exefs/code.ips), as pokegoldjpn's for Gold/Silver.

The VC finds the other 3DS through a wireless room, the UDS local communication
ID. The Japanese Gen 1 VC always opens 0x170C (Red's title unique ID), from a
literal at each of the four places that set up the network
(`ldr r1, =0x170C` / `ldr r0, [r0]` / `mov r2, #0` / `bl 0x17463C`). The
European/American Gen 1 VC uses 0x1710: the European/American Gold/Silver VC
opens 0x1710 for the Time Capsule, as the Japanese one opens 0x170C. So a
Japanese VC never meets a European/American one.

This patch makes the four `ldr r1, =0x170C` call a small routine at the end of
the zero padding after .text. The routine:
  - copies the receptionist's answer (CHS_OPT_LINK_OVERSEAS of wCHSOptions) to
    wLinkOverseasVCRoom, which tells the game (LinkOverseas_IsActive, through
    the VC patch Link_overseas_active) that the room really is a European/
    American one;
  - sets r1 to 0x1710 if it is set, else to 0x170C.
The GB addresses come from the .sym file of this build. Without the patch
wLinkOverseasVCRoom stays 0 and links stay Japanese.

The Japanese Red, Green, Blue and Pikachu code.bin are the same file (title IDs
0004000000170C00-0004000000170F00, v1.1.0/v1.2.0). Pass --check <code.bin> to
verify the bytes this patch expects.

usage: make_vc_code_ips.py [--check code.bin] <rom.sym> <out.ips>
"""
import struct
import sys

CODE_BASE = 0x100000  # .text load address; code.ips offsets are relative to it
ROOM_LOADS = (0x124FEC, 0x1435F0, 0x16F324, 0x17D634)  # ldr r1, =0x170C
NET_SETUP = 0x17463C  # the call two instructions after each of them
ROOM_JP = 0x170C
ROOM_OVERSEAS = 0x1710
# The routine goes at the end of the zero padding after .text (0x2011D4-0x202000):
# Luma3DS LayeredFS (the romfs folder) puts its own redirection code at the
# start of that padding (textSize).
CAVE_END = 0x202000
CAVE = CAVE_END - 0x40
# The VC's pointer to the GB WRAM ($C000-$DFFF, 8 KB in one block): the memory
# setup at 0x157F94 (Gold/Silver's 0x15AE68, whose 0x22F6C8 it matches) stores
# it here
WRAM_BASE_PTR = 0x21B6CC
CHS_OPT_LINK_OVERSEAS = 1  # constants/dfs_constants.asm


def read_sym(path, names):
    found = {}
    with open(path) as f:
        for line in f:
            line = line.split(';')[0].split()
            if len(line) == 2 and line[1] in names:
                bank, addr = line[0].split(':')
                found[line[1]] = (int(bank, 16), int(addr, 16))
    missing = [n for n in names if n not in found]
    if missing:
        sys.exit(f'{path}: missing {", ".join(missing)}')
    for name, (bank, addr) in found.items():
        if not 0xC000 <= addr < 0xE000:
            sys.exit(f'{name} ({bank:02x}:{addr:04x}) is not in WRAM')
    return {n: a - 0xC000 for n, (b, a) in found.items()}


# ARM (A32) encodings, condition AL unless given
AL, NE = 0xE, 0x1
R1, R3, IP, PC, LR = 1, 3, 12, 15, 14


def mem_imm(rt, rn, off, byte, load, cond=AL):
    assert -4096 < off < 4096
    u = off >= 0
    return (cond << 28 | 0b01 << 26 | 1 << 24 | u << 23 | byte << 22 | load << 20
            | rn << 16 | rt << 12 | abs(off))


def dp_imm(op, rd, rn, imm, cond=AL, s=0):
    # imm: an 8-bit value rotated right by an even amount
    for rot in range(16):
        v = (imm << (2 * rot) | imm >> (32 - 2 * rot)) & 0xFFFFFFFF if rot else imm
        if v < 0x100:
            return cond << 28 | 1 << 25 | op << 21 | s << 20 | rn << 16 | rd << 12 | rot << 8 | v
    sys.exit(f'{imm:#x} is not an ARM immediate')


def bl(src, dst):
    off = (dst - (src + 8)) >> 2
    assert -(1 << 23) <= off < (1 << 23)
    return 0xEB000000 | off & 0xFFFFFF


def build_cave(options, room):
    """options/room: offsets from GB $C000 of wCHSOptions/wLinkOverseasVCRoom"""
    # ip = GB $C000 + base, so that both offsets fit a 12-bit immediate
    base = options & ~0xFFF
    assert -4096 < room - base < 4096
    code = [
        ('lit', WRAM_BASE_PTR),                                 # ldr ip, =WRAM_BASE_PTR
        mem_imm(IP, IP, 0, byte=0, load=1),                     # ldr ip, [ip]
    ]
    if base:
        code.append(dp_imm(0b0100, IP, IP, base))               # add ip, ip, #base
    code += [
        mem_imm(R3, IP, options - base, byte=1, load=1),        # ldrb r3, [wCHSOptions]
        dp_imm(0b0000, R3, R3, 1 << CHS_OPT_LINK_OVERSEAS),     # and r3, r3, #2
        mem_imm(R3, IP, room - base, byte=1, load=0),           # strb r3, [wLinkOverseasVCRoom]
        dp_imm(0b1101, R1, 0, ROOM_JP & 0xFF00),                # mov r1, #0x1700
        dp_imm(0b1100, R1, R1, ROOM_JP & 0xFF),                 # orr r1, r1, #0x0C
        dp_imm(0b1010, 0, R3, 0, s=1),                          # cmp r3, #0
        dp_imm(0b0100, R1, R1, ROOM_OVERSEAS - ROOM_JP, NE),    # addne r1, r1, #4
        0xE12FFF1E,                                             # bx lr
    ]
    # r0 and r2 are untouched (the next instructions use them); r3 and ip are
    # free: 0x17463C loads r3 itself before its virtual call

    lits = sorted({w[1] for w in code if isinstance(w, tuple)})
    words = []
    pool_at = CAVE + 4 * len(code)
    for i, w in enumerate(code):
        if isinstance(w, tuple):
            here = CAVE + 4 * i
            w = mem_imm(IP, PC, pool_at + 4 * lits.index(w[1]) - (here + 8), byte=0, load=1)
        words.append(w)
    words += lits
    assert CAVE + 4 * len(words) <= CAVE_END
    return b''.join(struct.pack('<I', w) for w in words)


def ips(records):
    out = bytearray(b'PATCH')
    for vaddr, data in records:
        off = vaddr - CODE_BASE
        assert 0 <= off < 0x1000000 and off != 0x454F46 and len(data) < 0x10000
        out += off.to_bytes(3, 'big') + len(data).to_bytes(2, 'big') + data
    return bytes(out + b'EOF')


def check_code(path, cave):
    code = open(path, 'rb').read()

    def word(a):
        return struct.unpack('<I', code[a - CODE_BASE:a - CODE_BASE + 4])[0]

    for a in ROOM_LOADS:
        w = word(a)
        if w & 0xFFFFF000 != 0xE59F1000:  # ldr r1, [pc, #imm]
            sys.exit(f'{path}: unexpected code at {a:#x}')
        if word(a + 8 + (w & 0xFFF)) != ROOM_JP:
            sys.exit(f'{path}: the literal for {a:#x} is not {ROOM_JP:#x}')
        call = word(a + 12)
        off = call & 0xFFFFFF
        off -= (off & 0x800000) << 1
        if call >> 24 != 0xEB or a + 12 + 8 + 4 * off != NET_SETUP:
            sys.exit(f'{path}: no call to {NET_SETUP:#x} after {a:#x}')
    o = CAVE - CODE_BASE
    if any(code[o:o + len(cave)]):
        sys.exit(f'{path}: {CAVE:#x} is not free')
    # the memory setup that stores the WRAM pointer (str r0, [r5] with r5 = it)
    if word(0x158004) != 0xE59F5100 or word(0x15810C) != WRAM_BASE_PTR:
        sys.exit(f'{path}: not the expected GB memory setup')


def main(argv):
    check = None
    if argv[:1] == ['--check']:
        check, argv = argv[1], argv[2:]
    if len(argv) != 2:
        sys.exit(__doc__)
    sym, out = argv
    found = read_sym(sym, ('wCHSOptions', 'wLinkOverseasVCRoom'))
    cave = build_cave(found['wCHSOptions'], found['wLinkOverseasVCRoom'])
    if check:
        check_code(check, cave)
    records = [(CAVE, cave)]
    records += [(a, struct.pack('<I', bl(a, CAVE))) for a in ROOM_LOADS]
    with open(out, 'wb') as f:
        f.write(ips(records))


if __name__ == '__main__':
    main(sys.argv[1:])
