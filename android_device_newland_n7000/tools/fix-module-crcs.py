#!/usr/bin/env python3
"""Rewrite the __versions CRCs of the prebuilt connectivity modules so they match the
N7000 kernel's Module.symvers (the Nokia 1 binaries were built against HMD's tree).
usage: python3 device/newland/n7000/tools/fix-module-crcs.py ~/n7000-kernel   (dir or Module.symvers)"""
import sys, os, struct, glob
src = os.path.expanduser(sys.argv[1] if len(sys.argv) > 1 else "~/n7000-kernel")
if os.path.isdir(src):
    c = [p for p in glob.glob(src + "/**/Module.symvers", recursive=True)]
    if not c: sys.exit("no Module.symvers under " + src + " - build the kernel first")
    src = max(c, key=os.path.getmtime)
crc = {}
for l in open(src):
    f = l.split("\t")
    if len(f) >= 2: crc[f[1]] = int(f[0], 16)
print("symvers:", src, len(crc), "symbols")
mdir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "prebuilt", "modules")
bad = 0
for ko in sorted(glob.glob(mdir + "/*.ko")):
    b = bytearray(open(ko, "rb").read())
    assert b[:4] == b"\x7fELF" and b[4] == 1, ko
    shoff, = struct.unpack_from("<I", b, 0x20); shentsize, shnum, shstrndx = struct.unpack_from("<3H", b, 0x2e)
    sh = [struct.unpack_from("<10I", b, shoff + i * shentsize) for i in range(shnum)]
    stro = sh[shstrndx][4]
    name = lambda o: b[stro + o:b.index(b"\0", stro + o)].decode()
    vs = [s for s in sh if name(s[0]) == "__versions"]
    if not vs: print(ko, "no __versions"); continue
    off, size = vs[0][4], vs[0][5]; ch = miss = 0
    for o in range(off, off + size, 64):
        n = b[o + 4:o + 64].split(b"\0")[0].decode()
        if n not in crc: miss += 1; print("   missing in kernel:", os.path.basename(ko), n); continue
        if struct.unpack_from("<I", b, o)[0] != crc[n]:
            struct.pack_into("<I", b, o, crc[n]); ch += 1
    bad += miss
    open(ko, "wb").write(b)
    print(f"{os.path.basename(ko)}: {ch} CRCs updated, {miss} missing")
print("OK" if not bad else f"WARNING: {bad} symbols not exported by this kernel (check N7000_defconfig)")
