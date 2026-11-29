$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
ifneq ($(wildcard $(SRC_TARGET_DIR)/product/aosp_base.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
else ifneq ($(wildcard $(SRC_TARGET_DIR)/product/base_system.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base_system.mk)
else ifneq ($(wildcard $(SRC_TARGET_DIR)/product/base.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
endif
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/xiaomi/klimt/device.mk)

PRODUCT_DEVICE := klimt
PRODUCT_NAME := twrp_klimt
PRODUCT_BRAND := xiaomi
PRODUCT_MODEL := 2506BPN68G
PRODUCT_MANUFACTURER := xiaomi
