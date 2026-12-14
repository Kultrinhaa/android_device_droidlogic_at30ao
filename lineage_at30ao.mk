#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
#
# AOSP ATV base, split so that atv_vendor.mk is not inherited: the stock
# DroidLogic vendor tree already ships the TV input service,
# audio.primary.default.so and local_time.default.so, and the AOSP vendor
# fallback modules would install the same files.
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_default.mk)
$(call inherit-product, device/google/atv/products/atv_system.mk)
$(call inherit-product, device/google/atv/products/atv_system_ext.mk)
$(call inherit-product, device/google/atv/products/atv_product.mk)

# Inherit from at30ao device
$(call inherit-product, device/droidlogic/at30ao/device.mk)

# Inherit common LineageOS TV stuff.
$(call inherit-product, vendor/lineage/config/common_full_tv.mk)

PRODUCT_DEVICE := at30ao
PRODUCT_NAME := lineage_at30ao
PRODUCT_BRAND := HQ
PRODUCT_MODEL := Y037B
PRODUCT_MANUFACTURER := HQ

PRODUCT_GMS_CLIENTID_BASE := android-droid-tv

# Retain the stock fingerprint. The firmware itself uses the generic
# "SmartTV" identity; the internal model is HQ Y037B (Brazil, M043,
# TitanOS 1), a 50-inch 4K ISDB-T TV (retail HQS50NKHM class).
#
# On lineage-20 the fingerprint is consumed from the Make variable directly;
# BuildFingerprint= in PRODUCT_BUILD_PROP_OVERRIDES is not implemented.
BUILD_FINGERPRINT := SmartTV/SmartTV/SmartTV:13/AML962T/eng.qiuguo.20250207.102342:userdebug/test-keys
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="SmartTV-userdebug 13 eng.qiuguo.20250207.102342 test-keys"
