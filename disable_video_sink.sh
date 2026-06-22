#!/bin/bash
# Disable all video sink and OSD modules

sed -i 's/^CONFIG_AMLOGIC_MEDIA_VIDEO=y/# CONFIG_AMLOGIC_MEDIA_VIDEO is not set/' .config
sed -i 's/^CONFIG_AMLOGIC_VIDEOBUF_RESOURCE=y/# CONFIG_AMLOGIC_VIDEOBUF_RESOURCE is not set/' .config
sed -i 's/^CONFIG_AMLOGIC_MEDIA_OSD=y/# CONFIG_AMLOGIC_MEDIA_OSD is not set/' .config
sed -i 's/^CONFIG_AMLOGIC_V4L_VIDEO=y/# CONFIG_AMLOGIC_V4L_VIDEO is not set/' .config
sed -i 's/^CONFIG_AMLOGIC_V4L_VIDEO2=y/# CONFIG_AMLOGIC_V4L_VIDEO2 is not set/' .config
sed -i 's/^CONFIG_AMLOGIC_V4L_VIDEO3=y/# CONFIG_AMLOGIC_V4L_VIDEO3 is not set/' .config

echo "All video sink modules disabled. Only HDMI TX and VOUT remain."
