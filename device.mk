#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Audio
PRODUCT_PACKAGES += \
    mixer_paths.xml

$(call soong_config_set,samsungAudioVars,soundbooster_dsp_library,//vendor/samsung/r11s:lib_SoundBooster_ver2000)

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.0.vendor

# Camera (ID 5 -> primary, ID 6 -> telephoto)
$(call soong_config_set,samsungCameraVars,extra_ids,$(firstword 5,6))

# Fingerprint
$(call soong_config_set,samsungUdfpsVars,dim_layer_zorder,0xff)
$(call soong_config_set,samsungUdfpsVars,udfps_zorder,0x100)
$(call soong_config_set,surfaceflinger,udfps_lib,//hardware/samsung/fingerprint:libudfps_extension.samsung)

# Display
PRODUCT_PACKAGES += \
    displayconfig.xml

# Init
PRODUCT_PACKAGES += \
    init.r11s.rc

# NFC
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.sec \
    android.hardware.secure_element-service.thales-st33 \
    libnfc-sec-vendor.conf \
    libse-gto-hal.conf

# Overlays 
PRODUCT_PACKAGES += \
    ApertureOverlayDevice \
    FrameworkResOverlayDevice \
    SettingsProviderOverlayDevice \
    SettingsOverlayDevice \
    SystemUIOverlayDevice \
    WiFiOverlayDevice

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    hardware/qcom-caf/wlan \
    hardware/qcom-caf/wlan/qcwcn

# TEEgris
$(call soong_config_set,s5e9925,modem_partition,sda18)

# Wi-Fi
PRODUCT_PACKAGES += \
    android.hardware.wifi-service \
    hostapd \
    libcld80211 \
    wpa_supplicant \
    wpa_supplicant.conf

# Inherit from Common Tree
$(call inherit-product, device/samsung/s5e9925-common/device-common.mk)

# Inherit from the proprietary version
$(call inherit-product-if-exists, vendor/samsung/r11s/r11s-vendor.mk)
