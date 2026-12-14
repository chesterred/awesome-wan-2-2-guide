#!/usr/bin/env bash
# Quick resumable downloader for Wan 2.2 ComfyUI weights (FP8 + VAE + UMT5-XXL)
# Full directory & VRAM guide: https://wan27.org/blog/wan-2-2-download-guide
# Free browser alternative (no GPU needed): https://wan27.org/wan2-2-free

set -euo pipefail
COMFY_DIR="${1:-./ComfyUI}"

mkdir -p "$COMFY_DIR/models/diffusion_models" \
         "$COMFY_DIR/models/text_encoders" \
         "$COMFY_DIR/models/vae"

echo "Downloading UMT5-XXL FP8 text encoder..."
huggingface-cli download Comfy-Org/Wan_2.2_ComfyUI_Repackaged \
  split_files/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors \
  --local-dir "$COMFY_DIR/models/text_encoders"

echo "Downloading Wan 2.1/2.2 VAE..."
huggingface-cli download Comfy-Org/Wan_2.2_ComfyUI_Repackaged \
  split_files/vae/wan_2.1_vae.safetensors \
  --local-dir "$COMFY_DIR/models/vae"

echo "Done! Place your chosen TI2V-5B or A14B GGUF/FP8 diffusion weights in $COMFY_DIR/models/diffusion_models"
