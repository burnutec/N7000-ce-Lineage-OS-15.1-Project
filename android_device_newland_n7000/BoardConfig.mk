#
# LineageOS 15.1 (Android 8.1, full - not Go) - Newland N7000-CE (Symphone N7000)
# MediaTek MT6735 1.3 GHz, 2 GB RAM, 16 GB eMMC, 720x1280, 32-bit kernel + userspace, dual SIM
# Non-Treble: no vendor partition, vendor files (Nokia 1 8.1) live in /system/vendor.
# Ported from the working VFD500 tree.
#
DEVICE_PATH := device/newland/n7000
VENDOR_PATH := vendor/newland/n7000

# ---------------------------------------------------------------- Platform
# mt6737m = the Nokia 1 vendor blobs' platform name (HAL lookups); the SoC is MT6735
TARGET_BOARD_PLATFORM := mt6737m
TARGET_BOOTLOADER_BOARD_NAME := mt6735
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
BOARD_USES_MTK_HARDWARE := true
MTK_HARDWARE := true

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_SMP := true

# ---------------------------------------------------------------- Kernel
# N7000 3.18.79 kernel = Nokia 1 source + N7000 patches 0001-0004 (N7000_defconfig):
# tzdnew/booy/himax/qdcg LCMs, Goodix GT9xx touch, 32-bit boot via bootopt 32N2.
# Boot and recovery must carry the same kernel (lk takes the DTB from the image it boots).
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_IMAGE_NAME := zImage-dtb
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,32N2 androidboot.selinux=permissive
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x04000000
BOARD_KERNEL_TAGS_OFFSET := 0x0e000000
BOARD_MKBOOTIMG_ARGS := \
    --kernel_offset $(BOARD_KERNEL_OFFSET) \
    --ramdisk_offset $(BOARD_RAMDISK_OFFSET) \
    --tags_offset $(BOARD_KERNEL_TAGS_OFFSET) \
    --board N7000

# ---------------------------------------------------------------- Partitions (N7000 GPT)
# boot p7, recovery p8, metadata p19, system p20, cache p21, userdata p22
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 16777216
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1610612736
BOARD_CACHEIMAGE_PARTITION_SIZE := 419430400
BOARD_USERDATAIMAGE_PARTITION_SIZE := 13526106112
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_COPY_OUT_VENDOR := system/vendor

# ---------------------------------------------------------------- Non-Treble 8.1
# (no BOARD_VNDK_VERSION, no PRODUCT_FULL_TREBLE) -> no linker namespaces

# ---------------------------------------------------------------- Display / graphics (Mali-T720, Nokia r18p0)
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1280
USE_OPENGL_RENDERER := true
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_USES_HWC2 := true
MAX_VIRTUAL_DISPLAY_DIMENSION := 1

# ---------------------------------------------------------------- Dexpreopt (2 GB: full Android, not Go)
WITH_DEXPREOPT := true
DONT_DEXPREOPT_PREBUILTS := true

# ---------------------------------------------------------------- Wi-Fi (MT6735 CONSYS via WMT)
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_HOSTAPD_DRIVER := NL80211
WIFI_DRIVER_FW_PATH_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_FW_PATH_STA := STA
WIFI_DRIVER_FW_PATH_AP := AP
WIFI_DRIVER_FW_PATH_P2P := P2P
WIFI_DRIVER_STATE_CTRL_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_STATE_ON := 1
WIFI_DRIVER_STATE_OFF := 0

# ---------------------------------------------------------------- Bluetooth / GPS / FM
BOARD_HAVE_BLUETOOTH := true
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/bluetooth
BOARD_GPS_LIBRARIES := true
BOARD_CONNECTIVITY_MODULE := conn_soc
MTK_FM_SUPPORT := true

# ---------------------------------------------------------------- Audio / media / camera
USE_XML_AUDIO_POLICY_CONF := 1
BOARD_USES_MTK_AUDIO := true
USE_CAMERA_STUB := true
TARGET_USES_MEDIA_EXTENSIONS := true
TARGET_HAS_LEGACY_CAMERA_HAL1 := true
TARGET_CAMERA_NEEDS_CLIENT_INFO := true

# ---------------------------------------------------------------- Charger
BOARD_CHARGER_ENABLE_SUSPEND := true
BACKLIGHT_PATH := /sys/class/leds/lcd-backlight/brightness

# ---------------------------------------------------------------- Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.mt6735
TARGET_RECOVERY_PIXEL_FORMAT := "RGBA_8888"
BOARD_HAS_NO_SELECT_BUTTON := true

# ---------------------------------------------------------------- OTA zip
# Matches our TWRP (ro.product.device=n7000) and the stock name
TARGET_OTA_ASSERT_DEVICE := n7000,N7000,N7000-CE

# ---------------------------------------------------------------- Misc
BOARD_USES_PREBUILT_KERNEL := true
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_LD_SHIM_LIBS :=

-include $(VENDOR_PATH)/BoardConfigVendor.mk

# ---------------------------------------------------------------- Fingerprint
# One fixed fingerprint for system, vendor and boot image -> no "vendor mismatch" dialog
# (the build number otherwise differs between incremental make runs)
BUILD_FINGERPRINT := Newland/lineage_n7000/n7000:8.1.0/OPM7.181205.001/n7000:userdebug/test-keys
