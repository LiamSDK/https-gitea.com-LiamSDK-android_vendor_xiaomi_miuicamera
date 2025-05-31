# Configs
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,vendor/xiaomi/miuicamera/configs,$(TARGET_COPY_OUT_SYSTEM)/etc)

PRODUCT_PACKAGES += \
    libgui_shim_miuicamera

# Props
PRODUCT_SYSTEM_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.android.camera \
    ro.com.google.lens.oem_camera_package=com.android.camera \
    ro.miui.build.region?=in \
    ro.miui.notch=1 \
    ro.hardware.camera=xiaomi \
    ro.vendor.audio.us.proximity=true \
    ro.vendor.display.type=oled \
    ro.product.mod_device?=_global

TARGET_CAMERA_EXTRAPHOTO := true

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += \
	vendor/xiaomi/miuicamera/sepolicy/vendor

$(call inherit-product, vendor/xiaomi/miuicamera/miuicamera-vendor.mk)

