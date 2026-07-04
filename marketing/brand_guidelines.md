# Brand Guidelines — Modern Auth UI Kit

> Version 1.0 — Commercial Design Brief

---

## 1. Brand Overview

### 1.1 Brand Identity
| Attribute | Value |
|-----------|-------|
| **Product Name** | Modern Auth UI Kit |
| **Tagline** | Premium Flutter Authentication Screens & Widgets |
| **Framework** | Flutter (Dart) |
| **Design Language** | Material 3 (Material Design 3) |
| **Target Audience** | Flutter developers, indie devs, enterprise teams |
| **Brand Personality** | Modern, Trustworthy, Developer-friendly, Premium |

### 1.2 Brand Voice
| Dimension | Position |
|-----------|----------|
| **Tone** | Professional but approachable |
| **Vocabulary** | Technical but accessible |
| **Formality** | Semi-formal (developer docs) |
| **Emotion** | Confident, helpful, reliable |

### 1.3 Brand Pillars
1. **Quality** — Every pixel matters. 38/38 tests pass. Zero analysis issues.
2. **Simplicity** — Drop-in screens. Zero UI boilerplate. Backend-agnostic.
3. **Completeness** — 8 screens, 20+ widgets, 5 social providers, 2 languages.
4. **Modernity** — Material 3, dynamic colour, light/dark, responsive layout.

---

## 2. Logo & Wordmark

### 2.1 Product Logo
- **Primary:** Flutter logo (official Dart/Flutter mark) + "Modern Auth UI Kit" wordmark
- **Minimum size:** 32px height (digital), 12mm (print)
- **Clear space:** Equal to the height of the "M" in "Modern"
- **Do not:** Stretch, rotate, apply effects, or place on busy backgrounds

### 2.2 Wordmark Typography
- **Font:** Inter ExtraBold (800)
- **Size hierarchy:** "Modern Auth" (line 1) + "UI Kit" (line 2) for vertical lockups
- **Single line:** "Modern Auth UI Kit" with ±25 tracking on "UI Kit"
- **Color:** White on dark backgrounds; #0F172A on light backgrounds

### 2.3 Favicon / App Icon
- **Base:** Indigo rounded square (#4F46E5)
- **Symbol:** Stylized "M" or shield-with-key motif (handled in Flutter code)
- **Sizes:** 48×48, 72×72, 96×96, 144×144, 192×192, 512×512

---

## 3. Colour Palette

### 3.1 Primary Brand Colours

| Name | Hex | Tailwind | Usage |
|------|-----|----------|-------|
| Brand Indigo | `#4F46E5` | Indigo-600 | Primary buttons, links, active states |
| Brand Indigo Light | `#818CF8` | Indigo-400 | Hover states, secondary elements |
| Brand Indigo Dark | `#3730A3` | Indigo-800 | Pressed states, dark mode accent |
| Brand Navy | `#0B0B1E` | Custom | Background gradient base, dark themes |
| Brand Midnight | `#1A1A4E` | Custom | Background gradient mid-point |

### 3.2 Marketing Palette

| Name | Hex | Usage |
|------|-----|-------|
| Cover BG Start | `#0B0B1E` | Cover/thumbnail/banner background base |
| Cover BG Mid | `#1A1A4E` | Mid-point gradient |
| Cover BG End | `#4F46E5` | Gradient terminus |
| CTA Gradient Start | `#818CF8` | Call-to-action button |
| CTA Gradient End | `#6366F1` | Call-to-action button |
| Surface Light | `#FFFFFF` | Light mode card/screen background |
| Surface Dark | `#1E293B` | Dark mode card background |
| Text Primary Light | `#0F172A` | Light mode headings |
| Text Secondary Light | `#64748B` | Light mode body |
| Text Primary Dark | `#F8FAFC` | Dark mode headings |
| Text Secondary Dark | `#94A3B8` | Dark mode body |

### 3.3 Badge Colours (Marketing Assets)

| Name | Hex | Used For |
|------|-----|----------|
| Teal | `#14B8A6` | Material 3 badge |
| Purple | `#8B5CF6` | Responsive badge |
| Amber | `#F59E0B` | Dark Mode badge |
| Pink | `#EC4899` | "8 Screens" badge |
| Green | `#10B981` | "20+ Widgets" badge |

### 3.4 Social Brand Colours

| Provider | Hex (Background) | Hex (Foreground) |
|----------|------------------|-------------------|
| Google | `#FFFFFF` | `#EA4335` (icon) |
| Apple | `#000000` | `#FFFFFF` (icon) |
| GitHub | `#24292E` | `#FFFFFF` (icon) |
| Facebook | `#1877F2` | `#FFFFFF` (icon) |
| Microsoft | `#00A4EF` | `#FFFFFF` (icon) |

### 3.5 Accessibility Compliance
- All text/background combinations must meet WCAG 2.1 AA contrast ratio (≥4.5:1 for normal text, ≥3:1 for large text)
- Brand indigo (#4F46E5) on white (#FFFFFF): 7.2:1 — AAA compliant
- White text on brand indigo (#4F46E5): 7.2:1 — AAA compliant
- #64748B on #FFFFFF: 6.1:1 — AA compliant
- #94A3B8 on #1E293B: 5.8:1 — AA compliant

### 3.6 Gradient Usage

#### Marketing Gradients
- **Cover/thumbnail/banner:** `#0B0B1E` → `#1A1A4E` → `#4F46E5` (top-left to bottom-right)
- **CTA Button:** `#818CF8` → `#6366F1` (left to right)
- **Badges:** Single-hue gradients for each badge colour (top-left to bottom-right)

#### Application Gradients (within Flutter app)
- **AuthScaffold gradient (optional):** Indigo-600 to Indigo-400
- **Card backgrounds:** Solid — do not use gradients on cards
- **Button:** Solid (Material 3 uses tonal fills, not gradients)

### 3.7 Do Not
- Use gradients on text
- Use more than 2 gradient stops in marketing backgrounds
- Place gradients over photographs
- Use rainbow or multi-colour gradients

---

## 4. Typography

### 4.1 Primary Font: Inter

| Weight | CSS / Flutter | Usage |
|--------|---------------|-------|
| ExtraBold (800) | `FontWeight.w800` | Marketing headlines, cover titles |
| Bold (700) | `FontWeight.w700` | Badges, CTAs, section headers, button text |
| SemiBold (600) | `FontWeight.w600` | Eyebrow text, navigation |
| Regular (400) | `FontWeight.w400` | Body text, subtitles, descriptions |
| Light (300) | `FontWeight.w300` | Decorative text (rare) |

### 4.2 Fallback Stack
```
Inter, 'Segoe UI', Arial, sans-serif
```

### 4.3 Marketing Typography Scale

| Level | Size | Weight | Tracking | Line Height | Usage |
|-------|------|--------|----------|-------------|-------|
| Display | 72–76px | 800 (ExtraBold) | -1px | 1.1 | Cover/thumbnail title |
| H1 | 48–56px | 800 (ExtraBold) | -0.5px | 1.2 | Banner title, social preview |
| H2 | 32–40px | 700 (Bold) | 0 | 1.3 | Section headers |
| H3 | 22–28px | 600 (SemiBold) | 0 | 1.3 | Subsection headers |
| Body Large | 18–22px | 400 (Regular) | 0 | 1.4 | Taglines, subtitles |
| Body | 14–16px | 400 (Regular) | 0 | 1.5 | Descriptions, feature bullets |
| Small | 11–13px | 400 (Regular) | 0 | 1.4 | Captions, footnotes, labels |
| Eyebrow | 13–16px | 700 (Bold) | +3–4px | 1.0 | Section eyebrow labels |
| Badge | 11–13px | 700 (Bold) | +1px | 1.0 | Feature pill badges |
| CTA | 14–16px | 700 (Bold) | +1px | 1.0 | Call-to-action buttons |

### 4.4 Application Typography Scale (Flutter App)
| Level | Size | Weight | Usage |
|-------|------|--------|-------|
| Headline Large | 32px | 400 | Screen titles |
| Headline Medium | 28px | 400 | Section headers |
| Title Large | 22px | 400 | Card titles |
| Title Medium | 16px | 500 | Button text |
| Body Large | 16px | 400 | Input text |
| Body Medium | 14px | 400 | Body text |
| Label Large | 14px | 500 | Input labels |
| Label Small | 11px | 500 | Captions, helper text |

### 4.5 Do Not
- Use more than 2 font weights in a single composition
- Set body text below 11px
- Use all-caps for body text (reserve for eyebrows and badges)
- Stretch or condense type
- Use script or decorative fonts

---

## 5. Iconography

### 5.1 Social Icons
- **Source:** Official brand SVGs from SimpleIcons (CC0)
- **Size in marketing:** 20×20px within social buttons, 40×40px for standalone display
- **Style:** Monochrome brand colours (see Social Brand Colours section)
- **Quantity:** 5 (Google, Apple, GitHub, Facebook, Microsoft)
- **Usage:** Social login buttons only — never use as decorative elements

### 5.2 App Icons (Lucide Icons)
- **Source:** `lucide_icons_flutter` package
- **Style:** Stroke-based, 2px stroke width, round caps
- **Size:** 20–24px in forms, 48px for feature icons
- **Color:** Inherits from text color or theme
- **Usage:** Input leading icons, feature illustrations, navigation

### 5.3 Marketing Icon Style
- **Style:** Minimal, line-art or filled (consistent within each asset)
- **Stroke width:** 2px for line art
- **Corner radius:** Round caps and joins
- **Size:** Icons should be proportional to adjacent text (1.2× the font size)
- **Color:** White or indigo on marketing backgrounds

### 5.4 Do Not
- Use emoji as icons
- Mix filled and outlined styles in the same composition
- Recolour social brand icons (use their official brand colours)
- Stretch or distort icons
- Use low-resolution (< 64px) raster icons

---

## 6. Imagery & Photography

### 6.1 Marketing Image Style
- **Backgrounds:** Gradient fields (indigo/navy family), never photographs
- **Device mockups:** Clean device frames on gradient backgrounds
- **Screen content:** Simulated UI (not real user data) with sample data
- **Pattern:** Subtle grid overlay (3% opacity) for marketing backgrounds
- **Depth:** Soft shadows on device frames and CTAs

### 6.2 Prohibited Imagery
- Stock photography of people
- Abstract blobs or liquid shapes
- Photographs of nature, cities, or office spaces
- Grainy textures or noise overlays
- 3D renders of devices (use clean vector frames instead)

### 6.3 Device Frame Standards
| Device | Frame Style | Reference |
|--------|-------------|-----------|
| iPhone 15 Pro | Silver bezel, notch | CleanShot "iPhone 15 Pro" |
| Pixel 8 Pro | Dark bezel, punch-hole | Shots.so "Pixel 8 Pro" |
| iPad Pro 11" | Silver bezel | CleanShot "iPad Pro" |
| Desktop | Chrome or macOS window | CleanShot "Browser" or "Window" |

---

## 7. Spacing & Layout

### 7.1 Marketing Grid
- **Columns:** 12-column grid with 20px gutters
- **Margins:** 80px (desktop), 40px (tablet), 20px (mobile)
- **Row height:** 8px base unit (all spacing in multiples of 8px)

### 7.2 Application Spacing (Design Tokens)
| Token | Value | Usage |
|-------|-------|-------|
| `spacing.xs` | 4px | Icon-to-text gaps |
| `spacing.sm` | 8px | Tight element groups |
| `spacing.md` | 16px | Between form fields |
| `spacing.lg` | 24px | Card padding |
| `spacing.xl` | 32px | Section spacing |
| `spacing.xxl` | 48px | Large section spacing |

### 7.3 Safety Margins
- Marketing assets: 80px minimum from any edge
- Content text: 100px from left edge on cover images
- Device mockups: 40px from edge of asset boundary
- CTA buttons: 24px from nearest text element

---

## 8. Tone of Voice

### 8.1 Guidelines
- Use active voice: "Get started" not "Getting started is available"
- Address the developer directly: "your app", "your users"
- Be specific: "8 screens" not "many screens", "20+ widgets" not "lots of widgets"
- Avoid hype: "Production-ready" not "revolutionary"
- Use technical language but explain when necessary

### 8.2 Phrases to Use
- "Drop-in authentication"
- "Production-ready"
- "Material 3 design"
- "Backend-agnostic"
- "Zero UI boilerplate"
- "Cross-platform"

### 8.3 Phrases to Avoid
- "Game-changing" — overused
- "Disruptive" — not applicable to a UI kit
- "Best-in-class" — subjective
- "Lightning-fast" — every product claims this
- "Robust" — vague

---

## 9. Brand Asset Checklist

Before publishing any marketing asset, verify:

- [ ] Colour palette follows brand guidelines
- [ ] Typography uses Inter (or fallback stack)
- [ ] Flutter logo is present on hero assets
- [ ] Device frames use approved styles
- [ ] Social icons use official brand colours
- [ ] No stock photography or inappropriate imagery
- [ ] Gradients follow the approved palette
- [ ] Text meets WCAG 2.1 AA contrast
- [ ] Product name is "Modern Auth UI Kit" (exact casing)
- [ ] Taglines match approved messaging

---

## 10. Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-07-04 | Marketing Team | Initial brand guidelines |

---

*These guidelines are a living document. Update as the product evolves.*
