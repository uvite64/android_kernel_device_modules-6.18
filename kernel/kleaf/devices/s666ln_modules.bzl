# SPDX-License-Identifier: GPL-2.0-only
# Authoritative out-of-tree module target allowlist for the itel RS4
# (S666LN / MT6789). Combines transsion_common_modules, mt6789_soc_modules,
# and S666LN board targets.

load("@mgk_info//:kernel_version.bzl",
     "kernel_version",
)
load(":kernel/kleaf/transsion_common_modules.bzl",
     "transsion_common_modules",
)
load(":kernel/kleaf/soc/mt6789_modules.bzl",
     "mt6789_soc_modules",
)

_s666ln_board_modules = {
    "//kernel_device_modules-{}/drivers/gpu/drm/panel:panel-itel-ft8057s-dpt-ctc-vdo-120hz".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/input/touchscreen/focaltech_ft8057s_rs4:focaltech_ft8057s_rs4".format(kernel_version): True,
    "//kernel_device_modules-{}/sound/soc/transsion/fs1599:snd-soc-fs1599".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/power/supply:sc8950".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/power/supply:sc8548_charger".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/power/supply:rs4_rfc_ta".format(kernel_version): True,
    "//kernel_device_modules-{}/drivers/power/supply:sgm41516d".format(kernel_version): True,
    "//vendor/mediatek/kernel_modules/gpu/gpu_mali/mali_avalon/a16w_jm/drivers/gpu/arm/midgard:mali_kbase_mt6789_a16w_jm": True,
    "//vendor/mediatek/kernel_modules/gpu/gpu_mali/mali_avalon/a16w_jm/drivers/base/arm:mali_mgm_mt6789_a16w_jm": True,
    "//vendor/mediatek/kernel_modules/gpu/gpu_mali/mali_avalon/a16w_jm/drivers/base/arm:mali_prot_alloc_mt6789_a16w_jm": True,
}

s666ln_runtime_modules = {}
s666ln_runtime_modules.update(transsion_common_modules)
s666ln_runtime_modules.update(mt6789_soc_modules)
s666ln_runtime_modules.update(_s666ln_board_modules)
