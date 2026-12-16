#
# LineageOS 15.1 - Newland N7000-CE (full Android 8.1, 2 GB RAM)
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
# 2 GB, xhdpi: standard dalvik heap (no Go / low-RAM)
$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

$(call inherit-product, device/newland/n7000/device.mk)

$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := n7000
PRODUCT_NAME := lineage_n7000
PRODUCT_BRAND := Newland
PRODUCT_MODEL := N7000-CE
PRODUCT_MANUFACTURER := Newland
PRODUCT_RELEASE_NAME := Symphone N7000

PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=N7000 \
    PRODUCT_NAME=N7000

TARGET_VENDOR_PRODUCT_NAME := N7000
TARGET_VENDOR_DEVICE_NAME := N7000

PRODUCT_BUILD_PROP_OVERRIDES += \
    BUILD_FINGERPRINT=Newland/lineage_n7000/n7000:8.1.0/OPM7.181205.001/n7000:userdebug/test-keys
