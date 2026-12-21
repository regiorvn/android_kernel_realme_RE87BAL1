### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## Configured for Realme C35 (RMX3511 / RE87BAL1) — BOOT PARTITION ONLY
## NEVER touches vendor_boot_a (TWRP 12.1 + 158 stock .ko modules live there)

### AnyKernel setup
# global properties
properties() { '
kernel.string=Nyx NetHunter Kernel for Realme C35 (RMX3511 / RE87BAL1)
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=RE87BAL1
device.name2=RMX3511
device.name3=RMX3511T2
device.name4=ums9230_nico
device.name5=
supported.versions=12 - 13
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
# boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install — ONLY replaces kernel Image inside boot_<active_slot>
split_boot;

flash_boot;
## end boot install
