#!/bin/bash
# Complete fix for all HDMI media dependencies

CONFIG_FILE=".config"

echo "Enabling ALL required Amlogic Media modules for HDMI..."

enable_config() {
    local config_name=$1
    if grep -q "^# ${config_name} is not set" "$CONFIG_FILE"; then
        sed -i "s/^# ${config_name} is not set/${config_name}=y/" "$CONFIG_FILE"
        echo "✓ $config_name"
    elif grep -q "^${config_name}=m" "$CONFIG_FILE"; then
        sed -i "s/^${config_name}=m/${config_name}=y/" "$CONFIG_FILE"
        echo "✓ $config_name (m->y)"
    fi
}

cp "$CONFIG_FILE" "${CONFIG_FILE}.backup_alldeps_$(date +%Y%m%d_%H%M%S)"

echo ""
echo "=== Common Modules ==="
enable_config "CONFIG_AMLOGIC_CANVAS"
enable_config "CONFIG_AMLOGIC_ION_DEV"
enable_config "CONFIG_AMLOGIC_MESON_ION"
enable_config "CONFIG_AMLOGIC_UVM_CORE"
enable_config "CONFIG_AMLOGIC_DMABUF_HEAP"
enable_config "CONFIG_AMLOGIC_CODEC_MM"
enable_config "CONFIG_AMLOGIC_PIXEL_PROBE"
enable_config "CONFIG_AMLOGIC_VFM"
enable_config "CONFIG_AMLOGIC_MEDIA_VPU"
enable_config "CONFIG_AMLOGIC_VPU"
enable_config "CONFIG_AMLOGIC_GE2D"

echo ""
echo "=== Video Enhancement ==="
enable_config "CONFIG_AMLOGIC_MEDIA_ENHANCEMENT"
enable_config "CONFIG_AMLOGIC_MEDIA_ENHANCEMENT_VECM"
enable_config "CONFIG_AMLOGIC_MEDIA_ENHANCEMENT_DOLBYVISION"

echo ""
echo "=== Video Output ==="
enable_config "CONFIG_AMLOGIC_VOUT"
enable_config "CONFIG_AMLOGIC_VOUT_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT2_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT3_SERVE"
enable_config "CONFIG_AMLOGIC_VCLK_SERVE"
enable_config "CONFIG_AMLOGIC_VOUT_CLK_SERVE"

echo ""
echo "=== HDMI & CVBS ==="
enable_config "CONFIG_AMLOGIC_HDMITX"
enable_config "CONFIG_AMLOGIC_CVBS_OUTPUT"
enable_config "CONFIG_AMLOGIC_VDAC"

echo ""
echo "=== Video Sink & OSD ==="
enable_config "CONFIG_AMLOGIC_MEDIA_VIDEO"
enable_config "CONFIG_AMLOGIC_VIDEO_KERNEL"
enable_config "CONFIG_AMLOGIC_VIDEOBUF_RESOURCE"
enable_config "CONFIG_AMLOGIC_MEDIA_OSD"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO2"
enable_config "CONFIG_AMLOGIC_V4L_VIDEO3"

echo ""
echo "=== Video Input (VDIN) ==="
enable_config "CONFIG_AMLOGIC_VIN"
enable_config "CONFIG_AMLOGIC_VDIN"

echo ""
echo "=== Audio Output ==="
enable_config "CONFIG_AMLOGIC_SND_SOC_AUGE"

echo ""
echo "=== DRM ==="
enable_config "CONFIG_AMLOGIC_DRM"
enable_config "CONFIG_DRM_MESON_VPU"
enable_config "CONFIG_DRM_MESON_HDMI"
enable_config "CONFIG_DRM_MESON_USE_ION"

echo ""
echo "=========================================="
echo "Configuration updated!"
echo "Run: make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- olddefconfig"
echo "Then: make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- -j\$(nproc)"
