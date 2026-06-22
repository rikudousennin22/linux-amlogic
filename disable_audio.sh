#!/bin/bash
# Final cleanup - disable all remaining problematic modules

CONFIG_FILE=".config"

echo "Disabling audio and measurement modules..."

# Disable audio completely to avoid aout_register_client dependency
sed -i 's/^CONFIG_AMLOGIC_SND_SOC=m/# CONFIG_AMLOGIC_SND_SOC is not set/' "$CONFIG_FILE"
sed -i 's/^CONFIG_AMLOGIC_SND_SOC_AUGE=y/# CONFIG_AMLOGIC_SND_SOC_AUGE is not set/' "$CONFIG_FILE"  
sed -i 's/^CONFIG_AMLOGIC_SND_SOC_COMMON=y/# CONFIG_AMLOGIC_SND_SOC_COMMON is not set/' "$CONFIG_FILE"

echo "Audio and problematic modules disabled."
echo ""
echo "Final configuration for HDMI:"
grep -E "CONFIG_AMLOGIC_(HDMITX|VOUT)" .config | grep "=y"
