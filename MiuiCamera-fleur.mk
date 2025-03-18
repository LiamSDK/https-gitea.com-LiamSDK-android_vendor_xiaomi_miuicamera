#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, vendor/xiaomi/miuicamera/MiuiCamera.mk)

# MiuiCamera
PRODUCT_PACKAGES += \
    libcamera_algoup_jni.xiaomi \
    libcamera_ispinterface_jni.xiaomi

# Props
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.vendor.audio.us.proximity=true \
    ro.vendor.display.type=oled \
    ro.product.mod_device=fleur_global

# SOONG Namespaces
PRODUCT_SOONG_NAMESPACES += \
    vendor/xiaomi/miuicamera-fleur \
    vendor/xiaomi/miuicamera
