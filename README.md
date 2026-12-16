# Awesome Wan 2.2 & Open-Weight AI Video Guide (2026)

A practical, benchmark-backed reference for running **Alibaba Wan 2.2** (`TI2V-5B`, `T2V-A14B`, `I2V-A14B`, `Animate-14B`, `S2V-14B`) locally on consumer GPUs (8GB–24GB VRAM) in **ComfyUI**, plus GGUF quantization benchmarks, LightX2V 4-step LoRA recipes, and free browser tools.

## Quick Links

- **Official Weights (Apache 2.0)**: [Wan-AI on HuggingFace](https://huggingface.co/Wan-AI) · [Wan-Video/Wan2.2 on GitHub](https://github.com/Wan-Video/Wan2.2)
- **Complete Download & ComfyUI Folder Guide**: [Wan 2.2 Download Guide (HuggingFace, ModelScope & GGUF)](https://wan27.org/blog/wan-2-2-download-guide)
- **GGUF Quantization & VRAM Benchmarks**: [Wan 2.2 GGUF Guide (8GB–24GB GPU)](https://wan27.org/blog/wan-2-2-gguf-guide)
- **ComfyUI Workflow Walkthrough**: [Wan 2.2 ComfyUI Workflow Guide](https://wan27.org/blog/wan-2-2-comfyui-workflow-guide)
- **Free Browser Sandbox (No Local GPU Needed)**: [Wan 2.2 Free Online Generator](https://wan27.org/wan2-2-free)
- **Post-Processing Utility (Smooth AI Frame Stepping)**: [Free Browser Motion Blur Tool (Video & Photo)](https://wan27.org/motion-blur)

---

## 1. Which Wan 2.2 Checkpoint Fits Your GPU?

| Variant | Active / Total Params | Min VRAM (GGUF / FP8) | Disk Size | Best Use Case |
|---|---|---|---|---|
| `Wan2.2-TI2V-5B` | 5B dense | 8–12 GB | ~10 GB | Fast 720p T2V + I2V on consumer RTX 3060 / 4060 / 4070 |
| `Wan2.2-T2V-A14B` | 14B active / 27B MoE | 12–16 GB (GGUF Q4_K_M) | ~14–28 GB | High-motion cinematic text-to-video (High-Noise + Low-Noise pair) |
| `Wan2.2-I2V-A14B` | 14B active / 27B MoE | 12–16 GB (GGUF Q4_K_M) | ~14–28 GB | Image-to-video animation with faithful subject preservation |
| `Wan2.2-Animate-14B` | 14B MoE | 16–24 GB | ~16–28 GB | Character replacement & motion transfer |

For full filename breakdowns (including High-Noise vs Low-Noise MoE pairs and why shape-mismatch errors happen), see [Wan 2.2 Model Files Explained](https://wan27.org/blog/wan-2-2-model-files-explained).

---

## 2. Exact ComfyUI Directory Layout

```text
ComfyUI/
└── models/
    ├── diffusion_models/
    │   ├── wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors
    │   ├── wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors
    │   └── (or .gguf files inside models/unet/ if using ComfyUI-GGUF)
    ├── text_encoders/
    │   └── umt5_xxl_fp8_e4m3fn_scaled.safetensors
    ├── vae/
    │   └── wan_2.1_vae.safetensors   # (use wan2.2_vae.safetensors for TI2V-5B)
    └── loras/
        └── lightx2v_I2V_14B_480p_cfg_step_distill_rank64_bf16.safetensors
```

---

## 3. Speeding Up Generation with LightX2V (4–6 Steps)

Standard Wan 2.2 A14B takes 20–30 steps per expert. Pairing it with the **LightX2V step-distill LoRA** cuts render time by ~4–5×:

- **Steps:** `4` to `6` (split 2–3 High-Noise + 2–3 Low-Noise)
- **CFG:** `1.0` (distilled LoRAs over-saturate above CFG 1.5)
- **Sampler / Scheduler:** `euler` + `simple`
- Full settings & benchmarks: [Wan 2.2 LightX2V Guide](https://wan27.org/blog/wan-2-2-lightx2v-guide)

---

## 4. Prompting & Post-Processing Tips

- **Structured Prompt Formula:** `[Camera Movement] + [Subject & Action] + [Lighting & Atmosphere] + [Lens / Motion Style]`. See the 2,000-test benchmark in [Wan 2.2 Prompt Guide](https://wan27.org/blog/wan-2-2-prompt-guide).
- **Smoothing AI Video Frame-Stepping:** High-detail AI clips sometimes look overly crisp during fast pans. Adding 12%–20% directional motion blur in a local browser tool like [wan27.org/motion-blur](https://wan27.org/motion-blur) (or [Motion Blur Photo Editor](https://wan27.org/motion-blur-photo) for keyframe stills) restores a natural 180° shutter-angle feel.

## License

MIT

### Free Browser Post-Processing Effects (Zero Upload)
- [VHS Effect Online Free](https://wan27.org/vhs-effect) — Add 90s VHS tape RGB shift, CRT scanlines, tracking wobble, and VCR date stamps to videos & photos locally in browser.
- [How to Add VHS Effect to Video & Photos (2026 Guide)](https://wan27.org/blog/how-to-add-vhs-effect-to-video) — Browser, Premiere Pro, DaVinci Resolve, Photoshop, and FFmpeg recipes.
- **[Glitch Effect Online Free (Video & Photo)](https://wan27.org/glitch-effect)** — Free 100% local HTML5 Canvas RGB channel split, horizontal slice tear, datamosh block corruption & scanline generator (PNG & WebM export, zero upload, zero watermark).
- **[How to Add Glitch Effect to Video & Photos (2026 Guide)](https://wan27.org/blog/how-to-add-glitch-effect-to-video-and-photo)** — Browser, Photoshop, Premiere Pro, After Effects, and FFmpeg glitch recipes.
