#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)

from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/samsung/s5e9925-common',
    'hardware/samsung',
    'hardware/samsung_slsi-linaro/exynos',
    'hardware/samsung_slsi-linaro/graphics',
    'vendor/samsung/s5e9925-common',
]

blob_fixups: blob_fixups_user_type = {
    'vendor/lib64/libui-v31.so': blob_fixup()
        .replace_needed('android.hardware.graphics.common-V2-ndk_platform.so', 'android.hardware.graphics.common-V7-ndk.so'),
    'vendor/lib64/libexynosgraphicbuffer_camera.so': blob_fixup()
        .replace_needed('libui.so', 'libui-v31.so'),
    'vendor/lib64/hw/camera.s5e9925.so': blob_fixup()
        .replace_needed('libexynosgraphicbuffer.so', 'libexynosgraphicbuffer_camera.so')
        .replace_needed('libui.so', 'libui-v31.so')
        .sig_replace('21 01 80 52 14 6F 01 94', '21 01 80 52 1F 20 03 D5')  # NOP SecCameraIPCtoRIL::enable m_sendRequest()
        .sig_replace('21 01 80 52 C4 6E 01 94', '21 01 80 52 1F 20 03 D5'), # NOP SecCameraIPCtoRIL::disable m_sendRequest()
    (
        'vendor/lib64/sensors.sensorhub.so',
        'vendor/lib64/sensors.inputvirtual.so',
    ): blob_fixup()
        .remove_needed('libhidltransport.so')
        .add_needed('libutils-v32.so')
        .binary_regex_replace(b'_ZN7android6Thread3runEPKcim', b'_ZN7utils326Thread3runEPKcim'),
   'vendor/lib64/libeis_core.so': blob_fixup()
        .add_needed('libutils-v32.so')
        .binary_regex_replace(b'_ZN7android6Thread3runEPKcim', b'_ZN7utils326Thread3runEPKcim'),
    'vendor/lib64/libvdis_core.so': blob_fixup()
        .add_needed('libshim_sensorndkbridge.so')
        .add_needed('libutils-v32.so')
        .binary_regex_replace(b'_ZN7android6Thread3runEPKcim', b'_ZN7utils326Thread3runEPKcim'),
    'vendor/bin/hw/gpsd': blob_fixup()
        .binary_regex_replace(b'libcrypto.so', b'libcryptx.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'r11s',
    'samsung',
    namespace_imports=namespace_imports,
    blob_fixups=blob_fixups,
)

module.add_proprietary_file('../s5e9925-common/proprietary-files-device.txt')

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 's5e9925-common', module.vendor
    )
    utils.run()
