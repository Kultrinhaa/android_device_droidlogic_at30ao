#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from at30ao device
$(call inherit-product, device/droidlogic/at30ao/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := at30ao
PRODUCT_NAME := lineage_at30ao
PRODUCT_BRAND := HQ
PRODUCT_MODEL := Y037B
PRODUCT_MANUFACTURER := HQ

PRODUCT_GMS_CLIENTID_BASE := android-droid-tv

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="SmartTV-userdebug 13 eng.qiuguo.20250207.102342 test-keys" \
    BuildFingerprint=Droidlogic/at30ao/at30ao:13/AML962T/qiuguorong02071023:userdebug/test-keys
