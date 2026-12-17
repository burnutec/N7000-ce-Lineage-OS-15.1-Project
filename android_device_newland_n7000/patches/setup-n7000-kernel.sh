#!/bin/bash
# Creates ~/n7000-kernel from the (shallow) VFD500 kernel bundle and applies the N7000 patch.
# Run in WSL:  bash "/mnt/d/N7000 Flashtools Files/Lineage N7000 Project/kernel/setup-n7000-kernel.sh"
set -e
P="/mnt/d/N7000 Flashtools Files/Lineage N7000 Project/kernel"
D=~/n7000-kernel
rm -rf "$D"; mkdir -p "$D"; cd "$D"; git init -q
# the bundle comes from a depth-1 clone, so 'git clone bundle' fails: unpack it by hand
python3 - "$P/android_kernel_vodafone_vfd500.bundle" <<'PY'
import sys
f=open(sys.argv[1],'rb'); h=b''
while not h.endswith(b'\n\n'): h+=f.read(1)
open('.git/objects/pack/b.pack','wb').write(f.read())
PY
git index-pack .git/objects/pack/b.pack
echo 4f823316dac3de3463dfbea2be3812102a76e246 > .git/shallow
git update-ref refs/heads/android-8.1 c8daf9896485590bcf9eabdf8eb9c0e63aee4f7c
git checkout -q android-8.1
git checkout -q -b n7000
git -c user.name=n7000 -c user.email=n7000@local am "$P"/0001-N7000-CE-*.patch
git log --oneline -3
echo "OK -> $D"
