#
# Copyright (C) 2025-2026 The LineageOS Project
# Copyright (C) 2026 Lunaris AOSP
#
# SPDX-License-Identifier: Apache-2.0
#
# Samsung Galaxy Tab A7 Lite LTE (SM-T225, gta7lite) — Lunaris AOSP 16.2

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from gta7lite device
$(call inherit-product, device/samsung/gta7lite/device.mk)

# Inherit Lunaris AOSP full tablet + telephony (LTE) configuration
$(call inherit-product, vendor/lineage/config/common_full_tablet.mk)

# Lunaris AOSP 16.2 build & performance configuration
# Keeps all Lunaris features intact while tuning for MT8768T / PowerVR GE8320 / 3 GB RAM
LUNARIS_BUILD_TYPE := Unofficial
TARGET_ENABLE_BLUR := true
TARGET_LOW_END_BLUR := true
TARGET_OPTIMIZED_DEXOPT := true
SURFACE_FLINGER_BOOST := true
TARGET_SUPPORTED_REFRESH_RATES := 60
TARGET_BOOT_ANIMATION_RES := 720
WITH_GMS ?= false

PRODUCT_NAME := lineage_gta7lite
PRODUCT_DEVICE := gta7lite
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-T225
PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-samsung
