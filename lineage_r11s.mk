#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from r11s device
$(call inherit-product, device/samsung/r11s/device.mk)

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := r11s
PRODUCT_NAME := lineage_r11s
PRODUCT_MODEL := SM-S711B

# Use the latest approved GMS identifiers
PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceProduct=r11sxxx \
    SystemName=r11sxxx \
    BuildFingerprint=samsung/r11sxxx/r11s:12/SP1A.210812.016/S711BXXSHGZG1:user/release-keys \
    BuildDesc="r11sxxx-user 12 SP1A.210812.016 S711BXXSHGZG1 release-keys"
