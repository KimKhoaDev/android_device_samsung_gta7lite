#
# Copyright (C) 2023-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Samsung Galaxy Tab A7 Lite LTE (SM-T225, gta7lite)

# Inherit from mt6765-common
$(call inherit-product, device/samsung/mt6765-common/mt6765.mk)

# Dalvik Heap Configuration tuned for 3 GB RAM + 2 GB LZ4 ZRAM
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=256m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=2m \
    dalvik.vm.heapmaxfree=8m

# Enable full LTE / RIL stack in mt6765-common
TARGET_IS_WIFI-ONLY := false

# Boot animation
TARGET_SCREEN_HEIGHT := 1340
TARGET_SCREEN_WIDTH := 800

# Shipping API Level
PRODUCT_SHIPPING_API_LEVEL := 30

# Tablet form factor
PRODUCT_CHARACTERISTICS := tablet

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Device overlays (fixes ExactCalculator sw600dp portrait clipping at 213 dpi)
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Inherit from vendor blobs (MT6765 TEE blobs shared with gta7litewifi)
$(call inherit-product, vendor/samsung/gta7litewifi/gta7litewifi-vendor.mk)
