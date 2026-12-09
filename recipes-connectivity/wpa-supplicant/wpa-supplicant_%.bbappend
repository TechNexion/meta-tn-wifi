# ConnMan uses the D-Bus control interface and introspection.
do_configure:append() {
    sed -i -e 's/^#CONFIG_CTRL_IFACE_DBUS_NEW=y$/CONFIG_CTRL_IFACE_DBUS_NEW=y/' \
           -e 's/^#CONFIG_CTRL_IFACE_DBUS_INTRO=y$/CONFIG_CTRL_IFACE_DBUS_INTRO=y/' \
           wpa_supplicant/.config
}
