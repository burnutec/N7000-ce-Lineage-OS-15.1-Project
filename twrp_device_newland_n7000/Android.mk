LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),n7000)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
