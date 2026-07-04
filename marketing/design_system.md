# Marketing Design System — Modern Auth UI Kit

> Version 1.0 — Commercial Design Brief

---

## 1. Overview

This design system defines the visual language for all marketing assets associated with Modern Auth UI Kit. It ensures consistency across Gumroad listings, CodeCanyon previews, GitHub repository assets, social media, video content, and documentation.

### 1.1 Design Principles
| Principle | Description |
|-----------|-------------|
| **Clarity over decoration** | Every element serves a purpose. Remove anything that doesn't communicate product value. |
| **Dark-first, accent-driven** | Dark backgrounds make buttons, badges, and device screens pop. Use colour sparingly for emphasis. |
| **Device as hero** | The Flutter app screens are the product. Device frames showcase them without distraction. |
| **Developer-respecting** | Clean, technical, premium. No cartoonish elements, no stock photography, no emoji. |

---

## 2. Asset Inventory

### 2.1 Required Marketing Assets

| Asset | Dimensions | Format | Max Size | Primary Use |
|-------|------------|--------|----------|-------------|
| Cover | 1920×1080 | PNG | 5 MB | Gumroad/CodeCanyon listing hero |
| Thumbnail | 1200×900 | PNG | 2 MB | YouTube, search results |
| Banner | 1600×600 | PNG | 3 MB | README.md, marketplace headers |
| Social Preview | 1200×630 | PNG | 1 MB | OG image, Twitter card, embeds |
| Screenshot 01 | 360×780 | PNG | 500 KB | Gallery — Login Light |
| Screenshot 02 | 360×780 | PNG | 500 KB | Gallery — Login Dark |
| Screenshot 03 | 360×780 | PNG | 500 KB | Gallery — Register |
| Screenshot 04 | 360×780 | PNG | 500 KB | Gallery — Forgot Password |
| Screenshot 05 | 360×780 | PNG | 500 KB | Gallery — OTP |
| Screenshot 06 | 360×780 | PNG | 500 KB | Gallery — Phone Auth |
| Screenshot 07 | 360×780 | PNG | 500 KB | Gallery — Email Verification |
| Screenshot 08 | 1080×1920 | PNG | 1 MB | Gallery — Components Grid |
| Screenshot 09 | 1024×1366 | PNG | 1 MB | Gallery — Tablet |
| Screenshot 10 | 1920×1080 | PNG | 1.5 MB | Gallery — Desktop |
| Demo GIF | 720×1560 | GIF | 10 MB | README.md, social media |
| Demo Video | 1920×1080 | MP4 | 50 MB | YouTube, Vimeo, product page |

### 2.2 Naming Convention
```
{type}-{variant}-{descriptor}.{ext}
```
Examples:
- `cover.png`
- `01_login_light.png`
- `demo.gif`
- `thumbnail.png`

---

## 3. Layout Grid System

### 3.1 Standard Grid
- **Columns:** 12
- **Gutter:** 20px
- **Margins:** 80px (desktop marketing), 40px (tablet), 20px (mobile)
- **Baseline grid:** 8px increments

### 3.2 Cover Layout (1920×1080)
```
+----------------------------------------------+
|  ← 100px margin →  |  content  |  mockups  |  |
|                     |   (50%)   |   (50%)   |  |
+----------------------------------------------+
```
- Left column (x=100 to x=960): Logo, title, subtitle, badges, features, CTA
- Right column (x=960 to x=1900): Phone mockups (light + dark), decorative elements
- Vertical centre: y=540

### 3.3 Banner Layout (1600×600)
```
+----------------------------------------------+
|  accent line (full-width, 4px)               |
|  logo | title + subtitle | device mockups    |
|       | badges row       | [phone][phone][tab]|
|       | CTA              |                    |
+----------------------------------------------+
```
- Left block: x=60 to x=600 (540px)
- Device mockups: x=800 to x=1550 (750px)

### 3.4 Thumbnail Layout (1200×900)
```
+----------------------------------------------+
|  accent line                                 |
|  Flutter badge (top-right)                   |
|                                              |
|         eyebrow                              |
|         TITLE (2 lines)                      |
|         subtitle                             |
|         [M3] [Resp] [Dark] badges            |
|              📱 icon                         |
|            [CTA button]                      |
|                                              |
+----------------------------------------------+
```
- All content centred on x=600
- Title at y=280–455
- CTA at y=740

### 3.5 Social Preview Layout (1200×630)
```
+----------------------------------------------+
|  accent line                                 |
|  border frame (20px inset)                   |
|                                              |
|        Flutter logo                          |
|        Title (1 line)                        |
|        subtitle                              |
|    [M3] [Dark] [Resp] [8 Scr] badges         |
|          [CTA button]                        |
|          stats row                           |
|                                              |
+----------------------------------------------+
```
- All content centred on x=600
- Title at y=220
- CTA at y=390

---

## 4. Component Library

### 4.1 Button Styles

| Style | Height | Radius | Typography | BG / Border | Shadow |
|-------|--------|--------|------------|-------------|--------|
| CTA Primary | 56px | 28px | 16px/700, tracking +1px | Indigo gradient `#818CF8`→`#6366F1` | y=4, blur=8, 25% black |
| CTA Medium | 48px | 24px | 15px/700, tracking +1px | Indigo gradient | y=4, blur=8, 30% black |
| CTA Small | 44px | 22px | 14px/700, tracking +1px | Indigo gradient | y=4, blur=8, 30% black |
| Badge Pill | 32–36px | 18px | 12–13px/700 | Solid colour (per badge) | None |

### 4.2 Badge Styles

| Badge | Colours | Size | Used On |
|-------|---------|------|---------|
| Material 3 | `#14B8A6` → `#0D9488` bg, white text | 120–140×32–36px | Cover, thumbnail, banner, social-preview |
| Responsive | `#8B5CF6` → `#7C3AED` bg, white text | 120–140×32–36px | Cover, thumbnail, banner, social-preview |
| Dark Mode | `#F59E0B` → `#D97706` bg, white text | 120–140×32–36px | Cover, thumbnail, banner, social-preview |
| 8 Screens | `#EC4899` bg, white text | 110×30px | Banner |
| 20+ Widgets | `#10B981` bg, white text | 110×30px | Banner |
| Transparent Pill | White at 8–10% bg, `#C7D2FE` text | 120×30px | Social preview |

### 4.3 Device Frame Templates

| Device | Frame Width | Frame Height | Screen Width | Screen Height | Corner Radius | Bezel Colour |
|--------|-------------|--------------|--------------|---------------|---------------|--------------|
| Phone (full) | 280px | 580px | 264px | 500px | 32px | `#1E293B` |
| Phone (small) | 160px | 340px | 150px | 292px | 20px | `#1E293B` |
| Tablet | 220px | 260px | 208px | 224px | 12px | `#1E293B` |
| Desktop | N/A | N/A | 1920×1080 | Window chrome | Browser frame | Chrome/macOS |

### 4.4 Content Spacing

| Relationship | Spacing |
|-------------|---------|
| Title to subtitle | 16–20px |
| Subtitle to badge row | 30–40px |
| Badge to CTA | 60–80px |
| Content block to device mockups | 60px min |
| CTA to edge of asset | 80px min |
| Between feature bullets | 8px |
| Between phone mockups (overlap) | 20px |

---

## 5. Typography Scale

| Token | Size | Weight | Line Height | Tracking | Used For |
|-------|------|--------|-------------|----------|----------|
| `display-xl` | 76px | 800 | 1.1 | -1px | Cover title |
| `display-lg` | 72px | 800 | 1.1 | -1px | Thumbnail title |
| `display-md` | 52px | 800 | 1.2 | -0.5px | Banner title |
| `display-sm` | 48px | 800 | 1.2 | -0.5px | Social preview title |
| `heading-lg` | 32px | 700 | 1.3 | 0 | Section headers |
| `heading-md` | 24px | 700 | 1.3 | 0 | Screenshot titles |
| `body-xl` | 22px | 400 | 1.4 | 0 | Subtitles |
| `body-lg` | 18px | 400 | 1.4 | 0 | Taglines |
| `body-md` | 16px | 400 | 1.5 | 0 | Feature bullets |
| `body-sm` | 14px | 400 | 1.5 | 0 | Descriptions |
| `label-sm` | 12px | 400 | 1.4 | 0 | Stats, footnotes |
| `eyebrow` | 13–16px | 700 | 1.0 | +3px | Eyebrow labels |
| `badge` | 11–13px | 700 | 1.0 | +1px | Feature pills |
| `cta` | 14–16px | 700 | 1.0 | +1px | Button text |

---

## 6. Colour Tokens

| Token | Hex | Usage |
|-------|-----|-------|
| `brand-bg-start` | `#0B0B1E` | Marketing background gradient start |
| `brand-bg-mid` | `#1A1A4E` | Marketing background gradient mid |
| `brand-bg-end` | `#4F46E5` | Marketing background gradient end |
| `brand-primary` | `#4F46E5` | Primary indigo |
| `brand-primary-light` | `#818CF8` | Lighter indigo (gradient start) |
| `brand-primary-dark` | `#3730A3` | Darker indigo |
| `brand-gradient-start` | `#818CF8` | CTA gradient left |
| `brand-gradient-end` | `#6366F1` | CTA gradient right |
| `text-on-dark` | `#FFFFFF` | Text on dark backgrounds |
| `text-on-dark-secondary` | `#C7D2FE` | Secondary text on dark |
| `text-on-dark-muted` | `#A5B4FC` | Muted text on dark |
| `text-stats` | `#64748B` | Statistics text |
| `badge-m3` | `#14B8A6` | Material 3 badge |
| `badge-responsive` | `#8B5CF6` | Responsive badge |
| `badge-dark-mode` | `#F59E0B` | Dark mode badge |
| `badge-screens` | `#EC4899` | 8 Screens badge |
| `badge-widgets` | `#10B981` | 20+ Widgets badge |
| `phone-frame` | `#1E293B` | Phone bezel colour |
| `phone-screen-light` | `#FFFFFF` | Light mode screen base |
| `phone-screen-dark` | `#0F172A` | Dark mode screen base |
| `grid-line` | `#FFFFFF` | Grid overlay (3% opacity) |
| `accent-line` | `#818CF8`→`#6366F1` | Top accent border |

---

## 7. Shadow & Elevation

| Token | Offset X | Offset Y | Blur | Opacity | Usage |
|-------|----------|----------|------|---------|-------|
| `shadow-sm` | 0 | 4px | 8px | 25% | Small CTAs, buttons |
| `shadow-md` | 0 | 4px | 8px | 30% | Medium CTAs |
| `shadow-lg` | 0 | 8px | 16px | 30% | Phone mockups (cover) |
| `shadow-overlay` | 0 | 6px | 12px | 40% | Thumbnail CTA |

---

## 8. Animation & Motion

### 8.1 GIF Timing
| Event | Duration | Easing |
|-------|----------|--------|
| Fade in / out | 0.3–0.5s | ease-in-out |
| Text type-in (per character) | 0.05s | linear |
| Screen slide | 0.3–0.4s | ease-out |
| Button pulse | 0.3s | ease-in-out |
| Phone rotate / flip | 0.5s | ease-in-out |
| Badge appear | 0.2s per badge | ease-out |

### 8.2 Video Transition Timing
| Transition | Duration | Type |
|------------|----------|------|
| Crossfade | 0.3s | Opacity blend |
| Slide (left/right/up) | 0.3s | Position offset |
| Phone 3D rotation | 0.5s | Scale + opacity |
| Zoom in/out | 0.3s | Scale |
| Morph (phone→tablet→desktop) | 0.5s | Scale + position |

---

## 9. File Export Specifications

| Asset | Format | Colour Profile | DPI | Compression |
|-------|--------|----------------|-----|-------------|
| All PNGs | PNG-24 | sRGB IEC61966-2.1 | 72 | pngquant --quality=80-95 |
| GIF | GIF | Adaptive 256 | 72 | Gifsicle -O3 |
| MP4 | H.264 | Rec. 709 | — | 2-pass VBR 6.5 Mbps |
| SVGs (placeholder) | SVG 1.1 | sRGB | — | Minimised |

---

## 10. Design Checklist

Before finalising any asset:

- [ ] Dimensions match specification exactly
- [ ] Colour palette uses approved tokens
- [ ] Typography uses Inter (or fallback stack)
- [ ] Layout follows grid system
- [ ] Shadow/elevation matches token values
- [ ] Device frames use approved templates
- [ ] Gradient directions match brand guidelines
- [ ] File format and compression meets spec
- [ ] All text is legible at target display size
- [ ] Contrast ratios meet WCAG AA minimum
- [ ] No placeholder text or sample data in final assets
- [ ] File naming follows convention

---

*This design system should be used alongside brand_guidelines.md for all marketing asset creation.*
