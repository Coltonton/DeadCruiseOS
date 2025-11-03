#!/bin/bash
# change_hotspot_name.sh
# Changes Openpilot hotspot SSID to "RedRocket-WiFi"

set -e

NEW_NAME="RedRocket-WiFi"

echo "Setting hostname to $NEW_NAME ..."
hostnamectl set-hostname "$NEW_NAME" || {
  echo "hostnamectl not found, using setprop instead..."
  setprop persist.sys.hostname "$NEW_NAME"
}

echo "Updating Wi-Fi SSID (if managed by hostname)..."
# Some devices cache the hotspot SSID separately
if [ -f /data/data/com.termux/files/usr/etc/hostname ]; then
  echo "$NEW_NAME" > /data/data/com.termux/files/usr/etc/hostname
fi

echo "Done. Rebooting to apply changes..."
reboot