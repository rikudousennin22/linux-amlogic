#!/bin/bash
# Script to switch linux-amlogic config to use mainline DRM instead of vendor DRM
CONFIG_FILE=".config"

echo "Configuring linux-amlogic to use mainline DRM..."

# 1. Disable all vendor amlogic DRM options
sed -i 's/^CONFIG_AMLOGIC_DRM=y/# CONFIG_AMLOGIC_DRM is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_VPU=y/# CONFIG_DRM_MESON_VPU is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_HDMI=y/# CONFIG_DRM_MESON_HDMI is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_USE_ION=y/# CONFIG_DRM_MESON_USE_ION is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_EMULATE_FBDEV=y/# CONFIG_DRM_MESON_EMULATE_FBDEV is not set/' "$CONFIG_FILE"

# Disable vendor amlogic media framework options that were causing build errors
sed -i 's/^CONFIG_AMLOGIC_MEDIA_ENABLE=y/# CONFIG_AMLOGIC_MEDIA_ENABLE is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_MEDIA_MODULE=y/# CONFIG_AMLOGIC_MEDIA_MODULE is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_MEDIA_COMMON=y/# CONFIG_AMLOGIC_MEDIA_COMMON is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_MEDIA_DRIVERS=y/# CONFIG_AMLOGIC_MEDIA_DRIVERS is not set/' "$CONFIG_FILE"

# 2. Enable mainline DRM options
enable_config() {
    local config_name=$1
    if grep -q "^# ${config_name} is not set" "$CONFIG_FILE"; then
        sed -i "s/^# ${config_name} is not set/${config_name}=y/" "$CONFIG_FILE"
        echo "✓ Enabled: $config_name"
    elif grep -q "^${config_name}=y" "$CONFIG_FILE"; then
        echo "  Already enabled: $config_name"
    else
        echo "${config_name}=y" >> "$CONFIG_FILE"
        echo "✓ Added: $config_name"
    fi
}

enable_config "CONFIG_DRM"
enable_config "CONFIG_DRM_MESON"
enable_config "CONFIG_DRM_MESON_DW_HDMI"
enable_config "CONFIG_DRM_DW_HDMI"
enable_config "CONFIG_DRM_DW_HDMI_I2S_AUDIO"

echo "Configuration updated."
