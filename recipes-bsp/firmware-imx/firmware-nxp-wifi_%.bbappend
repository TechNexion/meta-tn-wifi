# Fetch only IW416 from the parent of NXP's removal (31b5bec4e2e6).
IW416_FW_URI = "https://raw.githubusercontent.com/nxp-imx/imx-firmware/a8b01e0fc3f1fbc292201e96995a016b4baa3e64/FwImage_IW416_SD"
SRC_URI:append = " \
    ${IW416_FW_URI}/sdiw416_wlan.bin;name=iw416wlan;subdir=iw416 \
    ${IW416_FW_URI}/sduartiw416_combo.bin;name=iw416combo;subdir=iw416 \
    ${IW416_FW_URI}/uartiw416_bt.bin;name=iw416bt;subdir=iw416 \
"
SRC_URI[iw416wlan.sha256sum] = "ca59ec4112dc03885604d9367bb21c926399d51fa69c476e1901da22be291bc9"
SRC_URI[iw416combo.sha256sum] = "c84164769962cca1ecf3fee636ca31f5392a0afe5b2d6b64c05fffd5c0084580"
SRC_URI[iw416bt.sha256sum] = "d077a9faf33f4e91eb55f5b3b75c10fa1fc006994dff29025b0573d69e699596"

do_install:append() {
    fwdir=${D}${nonarch_base_libdir}/firmware/nxp
    install -m 0644 ${UNPACKDIR}/iw416/*.bin "$fwdir/"
    printf '\nSDIW416 = {\n\tcal_data_cfg=none\n}\n' >> "$fwdir/wifi_mod_para.conf"
}

# meta-imx applies :remove to the original package and all-sdio dependency.
PACKAGES:prepend = "${PN}-iw416-sdio "
RDEPENDS:${PN}-all-sdio:append = " ${PN}-iw416-sdio"
FILES:${PN}-iw416-sdio = "${nonarch_base_libdir}/firmware/nxp/*iw416*"
RDEPENDS:${PN}-iw416-sdio = "${PN}-nxp-common"
RPROVIDES:${PN}-iw416-sdio = "${PN}-nxpiw416-sdio linux-firmware-nxpiw416-sdio"
RREPLACES:${PN}-iw416-sdio = "${PN}-nxpiw416-sdio linux-firmware-nxpiw416-sdio"
RCONFLICTS:${PN}-iw416-sdio = "${PN}-nxpiw416-sdio linux-firmware-nxpiw416-sdio"
