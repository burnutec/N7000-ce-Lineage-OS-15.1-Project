# Newland N7000-CE (Symphone) - TWRP device config (omni twrp-7.1 minimal manifest)

$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/omni/config/common.mk)

# Prebuilt stock kernel 3.10.65 (Image.gz + appended DTB), from N7000-CE ce_v1.1.3_17
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/Image.gz-dtb:kernel

PRODUCT_DEVICE       := n7000
PRODUCT_NAME         := omni_n7000
PRODUCT_BRAND        := Newland
PRODUCT_MODEL        := N7000-CE
PRODUCT_MANUFACTURER := Newland

# Match what the stock ROM reports, so flashable zips with asserts pass
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=n7000-ce \
    PRODUCT_NAME=n7000-ce
