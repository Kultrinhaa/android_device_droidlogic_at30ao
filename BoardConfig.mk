#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/droidlogic/at30ao

# A/B
AB_OTA_UPDATER := true

# The tree updates these partitions. The list follows the stock package except
# for vbmeta_system, whose image the OEM package does not ship. bootloader, oem
# and odm_ext are deliberately excluded: the bootloader is vendor-signed, oem
# stays stock and is chained from the generated vbmeta, and odm_ext carries the
# TV panel/tuner database.
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    odm \
    odm_dlkm \
    product \
    system \
    system_dlkm \
    system_ext \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm

# Architecture
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_SMP := true
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a55
TARGET_KERNEL_ARCH := arm

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := at30ao
TARGET_NO_BOOTLOADER := true

## BUILD_BROKEN_*
# extract-utils installs vendor libraries and binaries with PRODUCT_COPY_FILES.
# This is the same escape hatch used by the upstream Amlogic common tree.
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Display
TARGET_SCREEN_DENSITY := 240

# Kernel
# The stock kernel is a 32-bit ARM Linux 5.4.242 uImage. It is loaded from
# vendor_boot; the v4 vendor_boot header carries the load addresses.
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_BASE := 0
BOARD_KERNEL_CMDLINE := androidboot.dynamic_partitions=true androidboot.dynamic_partitions_retrofit=true androidboot.dtbo_idx=0 androidboot.boot_devices=soc/ffe07000.mmc use_uvm=1 printk.devkmsg=on
BOARD_KERNEL_IMAGE_NAME := uImage
BOARD_KERNEL_PAGESIZE := 2048
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --kernel_offset 0x02080000 --ramdisk_offset 0x01000000 --tags_offset 0x100 --dtb_offset 0x1f00000
BOARD_RAMDISK_USE_LZ4 := true

# Kernel - prebuilt
# No kernel source tree is shipped. Use the stock uImage, DTB and DTBO.
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_KERNEL_VERSION := 5.4
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilts/kernel
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilts/dtb
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilts/dtbo.img

# Kernel modules
# The stock vendor_dlkm carries 71 modules. Keep the stock load order and let
# the build generate modules.dep/alias/softdep for this exact set.
BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(DEVICE_PATH)/prebuilts/modules/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(addprefix $(DEVICE_PATH)/prebuilts/modules/,$(shell cat $(DEVICE_PATH)/prebuilts/modules/modules.load))

# Partitions
BOARD_FLASH_BLOCK_SIZE := 131072 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 2097152
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 25165824
BOARD_METADATAIMAGE_PARTITION_SIZE := 16777216
BOARD_USES_METADATA_PARTITION := true

# Partitions - dynamic
# Stock super is 0x74400000 (1860 MiB); the group is 0x74000000 (1856 MiB).
BOARD_SUPER_PARTITION_SIZE := 1950351360
BOARD_SUPER_PARTITION_GROUPS := smarttv_dynamic_partitions
BOARD_BUILD_SUPER_IMAGE_BY_DEFAULT := true
BOARD_SMARTTV_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    system \
    system_dlkm \
    system_ext \
    product \
    vendor \
    vendor_dlkm \
    odm \
    odm_dlkm
BOARD_SMARTTV_DYNAMIC_PARTITIONS_SIZE := 1946157056

# Partitions - file systems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_ODM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

# Partitions - DLKM mount points
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm

# Platform
TARGET_BOARD_PLATFORM := t5w

# Properties
# The stock system_ext/system_dlkm/odm/odm_dlkm/vendor_dlkm build.prop files
# only contain generated identity data, so they are not overridden here.
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop

# Recovery
# Recovery lives in vendor_boot, matching the stock layout. The fstab is
# also copied to first_stage_ramdisk/fstab.amlogic by device.mk.
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.amlogic
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888

# Security patch level
VENDOR_SECURITY_PATCH := 2023-04-05

# Verified Boot
# Stock signs the top-level vbmeta with the public AOSP RSA-2048 test key
# (public key SHA-1 cdbb77177f731920bbe0a0f94f84d9038ae0617d). The stock oem
# partition is a chained vbmeta signed with the public RSA-4096 test key
# (SHA-1 2597c218aae470a130f61162feaae70afd97f011); the tree does not rebuild
# oem but keeps the chain descriptor so the stock partition stays verifiable
# and mountable. The top-level vbmeta has Flags: 0, so no --flags argument is
# passed.
BOARD_AVB_ENABLE := true
BOARD_AVB_ALGORITHM := SHA256_RSA2048
BOARD_AVB_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_ROLLBACK_INDEX := 0
# Match the stock chain descriptor: oem at rollback index location 1.
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += \
    --chain_partition oem:1:$(DEVICE_PATH)/avb/oem.avbpubkey
# The stock fstab verifies system, system_ext and system_dlkm against a
# separate vbmeta_system, so chain that partition from the top-level vbmeta.
BOARD_AVB_VBMETA_SYSTEM := system system_ext system_dlkm
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2

# VINTF
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += vendor/lineage/config/device_framework_matrix.xml

# Inherit the proprietary files
include vendor/droidlogic/at30ao/BoardConfigVendor.mk
