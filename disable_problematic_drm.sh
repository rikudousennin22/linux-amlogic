#!/bin/bash
# Disable DRM modules that have too many dependencies
CONFIG_FILE=".config"

echo "Disabling problematic DRM modules..."

# Disable DRM completely for now - we'll use legacy HDMI
sed -i 's/^CONFIG_AMLOGIC_DRM=y/# CONFIG_AMLOGIC_DRM is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_VPU=y/# CONFIG_DRM_MESON_VPU is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_HDMI=y/# CONFIG_DRM_MESON_HDMI is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_USE_ION=y/# CONFIG_DRM_MESON_USE_ION is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_DRM_MESON_EMULATE_FBDEV=y/# CONFIG_DRM_MESON_EMULATE_FBDEV is not set/' "$CONFIG_FILE"

# Disable media enhancement (VECM) that's causing issues  
sed -i 's/^CONFIG_AMLOGIC_MEDIA_ENHANCEMENT=y/# CONFIG_AMLOGIC_MEDIA_ENHANCEMENT is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_MEDIA_ENHANCEMENT_VECM=y/# CONFIG_AMLOGIC_MEDIA_ENHANCEMENT_VECM is not set/' "$CONFIG_FILE"

# Disable VDIN (video input) - not needed for HDMI output
sed -i 's/^CONFIG_AMLOGIC_VIN=y/# CONFIG_AMLOGIC_VIN is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_VDIN=y/# CONFIG_AMLOGIC_VDIN is not set/' "$CONFIG_FILE"

# Disable UVM processors that need GE2D
sed -i 's/^CONFIG_AMLOGIC_UVM_CORE=y/# CONFIG_AMLOGIC_UVM_CORE is not set/' "$CONFIG_FILE"

echo "Now kernel will use LEGACY HDMI driver (not DRM mode)"
echo "This is simpler and should work for basic console/framebuffer output"

echo ""
echo "Run: make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- -j\$(nproc)"
