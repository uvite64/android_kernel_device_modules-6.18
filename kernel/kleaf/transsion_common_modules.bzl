# SPDX-License-Identifier: GPL-2.0-only
# Transsion common out-of-tree module targets shared across Transsion MTK devices.
# SoC targets belong in kernel/kleaf/soc/<soc>_modules.bzl and board/variant IC
# drivers belong in kernel/kleaf/devices/<device>_modules.bzl.

load("@mgk_info//:kernel_version.bzl",
     "kernel_version",
)

transsion_common_modules = {
    "//kernel_device_modules-{}/drivers/input/fingerprint:tran_fp".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/input/touchscreen/transsion/core:adaptive-ts".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/leds/tran_led:tran-led-core".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/misc/transsion/tkv:tkv".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/misc/transsion/tnek:tnek".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/power/supply:tc_common_class".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/regulator:tran_ldo".format(kernel_version): True,
    "//kernel_device_modules-{}/sound/soc/transsion/elliptic:elliptic-ultrasound".format(kernel_version): True,
    "//kernel_device_modules-{}/sound/soc/transsion/tran_audio_control:tran_audio_control".format(kernel_version): True,
}
