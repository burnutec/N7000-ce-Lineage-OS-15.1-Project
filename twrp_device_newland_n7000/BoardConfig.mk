# Newland N7000-CE  |  MT6735 (hct6735_66t_c_l1)  |  2 GB / 16 GB eMMC  |  720x1280
LOCAL_PATH := device/newland/n7000

# ---- Architecture ----
TARGET_ARCH                 := arm64
TARGET_ARCH_VARIANT         := armv8-a
TARGET_CPU_ABI              := arm64-v8a
TARGET_CPU_ABI2             :=
TARGET_CPU_VARIANT          := cortex-a53

TARGET_2ND_ARCH             := arm
TARGET_2ND_ARCH_VARIANT     := armv7-a-neon
TARGET_2ND_CPU_ABI          := armeabi-v7a
TARGET_2ND_CPU_ABI2         := armeabi
TARGET_2ND_CPU_VARIANT      := cortex-a53

TARGET_BOARD_SUFFIX         := _64
TARGET_USES_64_BIT_BINDER   := true
TARGET_CPU_SMP              := true

# ---- Platform ----
TARGET_BOARD_PLATFORM          := mt6735
TARGET_BOOTLOADER_BOARD_NAME   := hct6735_66t_c_l1
TARGET_NO_BOOTLOADER           := true
TARGET_OTA_ASSERT_DEVICE       := n7000-ce,n7000,N7000,hct6735_66t_c_l1

# ---- Kernel (prebuilt stock, identical in stock boot and recovery) ----
TARGET_PREBUILT_KERNEL  := $(LOCAL_PATH)/prebuilt/Image.gz-dtb
BOARD_KERNEL_CMDLINE    := bootopt=64S3,32N2,64N2
BOARD_KERNEL_BASE       := 0x40078000
BOARD_KERNEL_PAGESIZE   := 2048
BOARD_MKBOOTIMG_ARGS    := --kernel_offset 0x00008000 \
                           --ramdisk_offset 0x03f88000 \
                           --second_offset 0x00e88000 \
                           --tags_offset 0x0df88000 \
                           --board 1547038938

# Stock kernel has an LZMA initramfs decompressor; keeps recovery under 16 MiB
LZMA_RAMDISK_TARGETS := recovery

# ---- Partitions (current stock Android 5.1 layout, from scatter/GPT) ----
BOARD_FLASH_BLOCK_SIZE              := 131072
# 0x1000000
BOARD_BOOTIMAGE_PARTITION_SIZE      := 16777216
# 0x1000000
BOARD_RECOVERYIMAGE_PARTITION_SIZE  := 16777216
# 0x60000000
BOARD_SYSTEMIMAGE_PARTITION_SIZE    := 1610612736
# 0x19000000
BOARD_CACHEIMAGE_PARTITION_SIZE     := 419430400
# 0x326380000
BOARD_USERDATAIMAGE_PARTITION_SIZE  := 13527154688
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE   := ext4
TARGET_USERIMAGES_USE_EXT4          := true
TARGET_USERIMAGES_USE_F2FS          := true

# ---- Recovery ----
TARGET_RECOVERY_FSTAB := $(LOCAL_PATH)/recovery.fstab
BOARD_HAS_NO_SELECT_BUTTON := true
BOARD_SUPPRESS_SECURE_ERASE := true

# Graphics (mtkfb). If colours come out swapped, change to "BGRA_8888".
TARGET_RECOVERY_PIXEL_FORMAT      := "RGBA_8888"
RECOVERY_GRAPHICS_USE_LINELENGTH  := true
TW_SCREEN_BLANK_ON_BOOT           := true

# ---- TWRP ----
TW_THEME                 := portrait_hdpi
TW_BRIGHTNESS_PATH       := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS        := 255
TW_DEFAULT_BRIGHTNESS    := 160
TW_CUSTOM_CPU_TEMP_PATH  := /sys/devices/virtual/thermal/thermal_zone1/temp
TARGET_USE_CUSTOM_LUN_FILE_PATH := /sys/devices/virtual/android_usb/android0/f_mass_storage/lun/file
# MTK sensor input node confuses touch
TW_INPUT_BLACKLIST       := "hwmdata"
TW_INTERNAL_STORAGE_PATH := "/data/media/0"
TW_INTERNAL_STORAGE_MOUNT_POINT := "data"
TW_EXTERNAL_STORAGE_PATH := "/external_sd"
TW_EXTERNAL_STORAGE_MOUNT_POINT := "external_sd"
RECOVERY_SDCARD_ON_DATA  := true
TW_INCLUDE_CRYPTO        := true
TW_EXCLUDE_SUPERSU       := true
TW_USE_TOOLBOX           := true
TW_NO_EXFAT_FUSE         := true
TW_EXTRA_LANGUAGES       := false
