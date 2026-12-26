# SPDX-License-Identifier: GPL-2.0-only
# Static registry mapping TARGET_DEVICE names to their runtime module allowlists.
# Starlark forbids dynamic load(), so each supported device is registered here.

load(":kernel/kleaf/devices/x6871_modules.bzl",
     "x6871_runtime_modules",
)
load(":kernel/kleaf/devices/s666ln_modules.bzl",
     "s666ln_ko_deps",
     "s666ln_runtime_modules",
)

DEVICE_MODULES = {
    "x6871": x6871_runtime_modules,
    "s666ln": s666ln_runtime_modules,
}

# Per device: ko_deps label -> label of the variant that device ships.
DEVICE_KO_DEPS = {
    "s666ln": s666ln_ko_deps,
}
