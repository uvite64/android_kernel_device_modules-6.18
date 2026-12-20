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
    # Board drivers (panel, touch, charger, haptic, audio) are added as
    # they are ported from the 6.12 RS4 module tree.
}

s666ln_runtime_modules = {}
s666ln_runtime_modules.update(transsion_common_modules)
s666ln_runtime_modules.update(mt6789_soc_modules)
s666ln_runtime_modules.update(_s666ln_board_modules)
