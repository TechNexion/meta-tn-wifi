FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "file://0001-mxm_wifiex-disable-debugging-messages.patch"

# NXP disabled IW416 by default in 050edff239bf.
EXTRA_OEMAKE:append = " CONFIG_SD8978=y"
