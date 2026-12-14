#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# The stock vendor overlays are prebuilt RROs. They must land in
# /vendor/overlay, so use a Make prebuilt rather than android_app_import
# (which always installs under /vendor/app).
LOCAL_PATH := $(call my-dir)

AT30AO_OVERLAYS := $(patsubst $(LOCAL_PATH)/%.apk,%,$(wildcard $(LOCAL_PATH)/*.apk))

define add-at30ao-overlay
include $(CLEAR_VARS)
LOCAL_MODULE := $(1)
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_SRC_FILES := $(1).apk
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/overlay
LOCAL_IS_RUNTIME_RESOURCE_OVERLAY := true
LOCAL_PROPRIETARY_MODULE := true
include $(BUILD_PREBUILT)
endef

$(foreach overlay,$(AT30AO_OVERLAYS),$(eval $(call add-at30ao-overlay,$(overlay))))
