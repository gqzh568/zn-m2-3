#!/bin/bash
set -euo pipefail

cd openwrt/bin/targets/*/*
rm -rf packages
echo "FIRMWARE=$PWD" >> "$GITHUB_ENV"

mkdir -p /tmp/release-firmware
cp -a . /tmp/release-firmware/

echo "Release firmware files:"
ls -la /tmp/release-firmware/
