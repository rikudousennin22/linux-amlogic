#!/bin/bash
# Script to fix HDMI linker errors by enabling required media modules

CONFIG_FILE=".config"

echo "Fixing Amlogic Media Framework configuration for HDMI support..."

# Function to enable a config option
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

# Backup current config
cp "$CONFIG_FILE" "${CONFIG_FILE}.backup_media_$(date +%Y%m%d_%H%M%S)"
echo "Backup created"
echo ""

# Core Media Framework (already enabled by enable_hdmi.sh, but checking)
echo "1. Ensuring Media Framework is enabled..."
enable_config "CONFIG_AMLOGIC_MEDIA_ENABLE"
enable_config "CONFIG_AMLOGIC_MEDIA_MODULE"
enable_config "CONFIG_AMLOGIC_MEDIA_COMMON"
enable_config "CONFIG_AMLOGIC_MEDIA_DRIVERS"
echo ""

# Common modules (required for DRM)
echo "2. Enabling Common Media Modules..."
enable_config "CONFIG_AMLOGIC_CANVAS"
enable_config "CONFIG_AMLOGIC_ION_DEV"
enable_config "CONFIG_AMLOGIC_UVM_CORE"
enable_config "CONFIG_AMLOGIC_DMABUF_HEAP"
enable_config "CONFIG_AMLOGIC_CODEC_MM"
enable_config "CONFIG_AMLOGIC_PIXEL_PROBE"
enable_config "CONFIG_AMLOGIC_VFM"
enable_config "CONFIG_AMLOGIC_MEDIA_VPU"
echo ""

# VOUT module (Video Output - required for HDMI)
echo "3. Enabling Video Output (VOUT) Modules..."
enable_config "CONFIG_AMLOGIC_VOUT"
enable_config "CONFIG_AMLOGIC_VOUT_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT2_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT3_SERVE"
enable_config "CONFIG_AMLOGIC_VCLK_SERVE"
echo ""

# HDMI TX
echo "4. Ensuring HDMI TX is enabled..."
enable_config "CONFIG_AMLOGIC_HDMITX"
echo ""

# CVBS (Composite Video)
echo "5. Enabling CVBS..."
enable_config "CONFIG_AMLOGIC_CVBS_OUTPUT"
echo ""

# Video Sink and OSD
echo "6. Enabling Video Sink and OSD..."
enable_config "CONFIG_AMLOGIC_VIDEO_KERNEL"
enable_config "CONFIG_AMLOGIC_VIDEOBUF_RESOURCE"
enable_config "CONFIG_AMLOGIC_MEDIA_OSD"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO2"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO3"
echo ""

# VIN (Video Input - for writeback)
echo "7. Enabling Video Input (VDIN)..."
enable_config "CONFIG_AMLOGIC_VIN"
enable_config "CONFIG_AMLOGIC_VDIN"
enable_config "CONFIG_AMLOGIC_VDIN_MIPI"
echo ""

echo "=========================================="
echo "Configuration completed!"
echo ""
echo "Next steps:"
echo "1. Run: make olddefconfig"
echo "2. Run: make -j\$(nproc)"
echo ""
