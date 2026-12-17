#!/usr/bin/env bash
# Apply N7000 kernel patches 0005-0008 and rebuild; copies zImage-dtb to BUILT.
set -e
P="/mnt/d/N7000 Flashtools Files/Lineage N7000 Project"
cd ~/n7000-kernel
for f in 0005-N7000-power-key-alone-8s-reset.patch 0006-N7000-export-vcorefs_request_dvfs_opp.patch 0007-N7000-GT9xx-capacitive-key-events.patch 0008-N7000-green-led-gpio121.patch; do
  git log --oneline -12 | grep -q "$(sed -n 's/^Subject: \[PATCH\] //p' "$P/kernel/$f" | cut -c1-40)" && echo "already applied: $f" || git am "$P/kernel/$f"
done
export ARCH=arm CROSS_COMPILE=~/lineage/prebuilts/gcc/linux-x86/arm/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
make O=out N7000_defconfig
make O=out -j$(nproc)
grep -E 'ONEKEY|LPRST' out/.config
grep -c vcorefs_request_dvfs_opp out/Module.symvers
cp out/arch/arm/boot/zImage-dtb "$P/BUILT/zImage-dtb"
cp out/Module.symvers "$P/BUILT/Module.symvers"
# into the Lineage tree + re-fix the connectivity module CRCs
if [ -d ~/lineage/device/newland/n7000 ]; then
  cp out/arch/arm/boot/zImage-dtb ~/lineage/device/newland/n7000/prebuilt/kernel
  python3 ~/lineage/device/newland/n7000/tools/fix-module-crcs.py ~/n7000-kernel
fi
echo "-> BUILT/zImage-dtb updated"
