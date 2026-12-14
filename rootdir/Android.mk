#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

# Recovery init configuration files
#
# The tree deliberately does not ship the stock init.recovery.amlogic.rc.
# It starts a root console and references stock-only systemcontrol_static /
# remotecfg binaries, and AOSP recovery brings its own init and UI. Recovery
# resources are merged into vendor_boot by BoardConfig.mk instead.
