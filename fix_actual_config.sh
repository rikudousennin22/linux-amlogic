#!/bin/bash
# Script to enable CORRECT media config options for Amlogic kernel
CONFIG_FILE=".config"

echo "Enabling correct Amlogic configuration options for HDMI/DRM..."

enable_config() {
    local config_name=$1
    if grep -q "^# ${config_name} is not set" "$CONFIG_FILE"; then
        sed -i "s/^# ${config_name} is not set/${config_name}=y/" "$CONFIG_FILE"
        echo "✓ Enabled: $config_name"
    elif grep -q "^${config_name}=y" "$CONFIG_FILE"; then
        echo "  Already enabled: $config_name"
    elif grep -q "^${config_name}=m" "$CONFIG_FILE"; then
        sed -i "s/^${config_name}=m/${config_name}=y/" "$CONFIG_FILE"
        echo "✓ Changed to built-in: $config_name"
    else
        echo "${config_name}=y" >> "$CONFIG_FILE"
        echo "✓ Added: $config_name"
    fi
}

# Backup
cp "$CONFIG_FILE" "${CONFIG_FILE}.backup_actual_$(date +%Y%m%d_%H%M%S)"

# Common
enable_config "CONFIG_AMLOGIC_MEDIA_CANVAS"
enable_config "CONFIG_AMLOGIC_MEDIA_GE2D"
enable_config "CONFIG_AMLOGIC_MEDIA_CODEC_MM"
enable_config "CONFIG_AMLOGIC_UVM_ALLOCATOR"
enable_config "CONFIG_AMLOGIC_MEDIA_VFM"
enable_config "CONFIG_AMLOGIC_ION"

# Video Sink / OSD
enable_config "CONFIG_AMLOGIC_MEDIA_FB"
enable_config "CONFIG_AMLOGIC_MEDIA_VIDEO"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO2"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO3"
enable_config "CONFIG_AMLOGIC_VIDEOBUF_RESOURCE"
enable_config "CONFIG_AMLOGIC_IONVIDEO"
enable_config "CONFIG_AMLOGIC_VIDEOBUF2_ION"

# Vout and Clock
enable_config "CONFIG_AMLOGIC_VOUT"
enable_config "CONFIG_AMLOGIC_VOUT_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT_CLK_SERVE"

# Video Input
enable_config "CONFIG_AMLOGIC_MEDIA_VIN"
enable_config "CONFIG_AMLOGIC_MEDIA_TVIN"
enable_config "CONFIG_AMLOGIC_MEDIA_VDIN"

# DRM
enable_config "CONFIG_AMLOGIC_DRM"
enable_config "CONFIG_DRM_MESON_VPU"
enable_config "CONFIG_DRM_MESON_HDMI"

echo "Done. Run 'make olddefconfig' now."
