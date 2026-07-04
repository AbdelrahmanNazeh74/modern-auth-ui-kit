# Demo Assets — Master Index

This folder contains storyboards and specifications for all demo/marketing motion assets.

## Contents

| File | Type | Duration | Description |
|------|------|----------|-------------|
| `demo-gif-storyboard.md` | GIF Storyboard | 30s | Loopable GIF for Gumroad, social media, README |
| `demo-video-storyboard.md` | Video Storyboard | 60s | Full HD product demo video |
| `demo.gif` | GIF (placeholder) | 30s | Final rendered GIF (replace placeholder) |
| `demo.mp4` | Video (placeholder) | 60s | Final rendered video (replace placeholder) |

## Quick Reference

### GIF (30s)
- **Dimensions:** 720×1560px (portrait, phone format) or 720×360px (landscape)
- **Frame rate:** 15 FPS
- **Max size:** 10 MB
- **Colour palette:** Adaptive 256 (Floyd-Steinberg dithering)
- **Loop:** Infinite
- **Tooling:** After Effects + Gifski → Gifsicle optimisation

### Video (60s)
- **Dimensions:** 1920×1080px
- **Frame rate:** 29.97 FPS / 30 FPS
- **Max size:** 50 MB
- **Codec:** H.264 2-pass VBR
- **Audio:** AAC 48kHz 128kbps
- **Tooling:** Premiere Pro / Final Cut Pro + After Effects

## Production Workflow

1. Record individual screen captures from the Flutter app on simulator
2. Edit screen captures into seamless transitions
3. Add device frames, callouts, and motion graphics
4. Compose background music + sound effects (royalty-free)
5. Record voiceover (optional but recommended)
6. Render at final specs
7. Optimise file size within limits
8. Replace placeholder files with final renders
