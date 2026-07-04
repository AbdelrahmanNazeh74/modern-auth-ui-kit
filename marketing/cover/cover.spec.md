# Cover Image Specification

## File
`cover.png` (replace the SVG placeholder)

## Dimensions
- **Width:** 1920px
- **Height:** 1080px
- **Aspect Ratio:** 16:9
- **Orientation:** Landscape

## Format
- **Format:** PNG (lossless, RGB)
- **Color Space:** sRGB with Display P3 fallback
- **Max File Size:** 5 MB
- **Density:** 72 DPI (web-optimized)

## Composition

### Layout Grid
- Left content area: 0–960px (50%)
- Right mockup area: 960–1920px (50%)
- Vertical centerline: y=540
- Content padding: 100px from left edge
- Safety margin (text): 80px inner on all sides

### Z-Order (bottom to top)
1. Background gradient + grid pattern
2. Ambient glow ellipses
3. Decorative ring elements
4. Floating UI card (bottom-right, 15% opacity)
5. Phone mockups (dark mode behind, light mode front)
6. Flutter logo + "BUILT WITH FLUTTER" badge
7. Eyebrow tag + main title + subtitle + tagline
8. Feature badges (Material 3, Responsive, Dark Mode)
9. Feature bullet list
10. CTA button
11. Bottom decorative bar + URL text

## Background
- **Gradient:** Deep navy (#0B0B1E) → Midnight indigo (#1A1A4E) → Vivid indigo (#4F46E5)
- **Grid overlay:** 60×60px, white lines at 3% opacity
- **Ambient glow:** Two soft ellipses behind mockups (indigo, 8–10% opacity)
- **Decorative rings:** Subtle circle outlines at 2–4% opacity for depth

## Content

### Headline
- **Eyebrow:** "PREMIUM FLUTTER PACKAGE" — 13px, semi-bold, letter-spaced 1px, #A5B4FC
- **Title:** "Modern Auth UI Kit" — 76px, extra-bold (800), letter-spaced -1px, #FFFFFF
- **Subtitle:** "Flutter Authentication Screens & Widgets" — 28px, regular, #C7D2FE
- **Tagline:** "Production-ready drop-in auth flows for mobile, tablet, desktop, and web" — 18px, regular, #A5B4FC

### Feature Badges (pill-shaped, 140×36px each)
- Material 3 — Teal gradient (#14B8A6 → #0D9488)
- Responsive — Purple gradient (#8B5CF6 → #7C3AED)
- Dark Mode — Amber gradient (#F59E0B → #D97706)

### Feature Bullet List
- 8 Complete Screens
- 20+ Reusable Widgets
- Social Login SVGs Included
- Localization Ready (EN + ES)

### Call to Action
- "GET STARTED" — 240×56px pill button, indigo gradient (#818CF8 → #6366F1)
- White text, 16px, bold, letter-spaced 1px
- Drop shadow (y=4, blur=8, 25% black)

### Device Mockups (right side)

#### Light Mode Phone
- Body: 280×580px, rounded 32px, #1E293B (dark frame)
- Screen: 264×500px, rounded 24px, white gradient
- Notch: 80×20px pill, centered top
- Simulated login UI with email field, password field, "Sign In" button, social login divider, Google/Apple/GitHub icon circles, "Sign Up" link
- Drop shadow (y=8, blur=16, 30% black)

#### Dark Mode Phone
- Same dimensions, offset position (x=-120, y=+80 relative to light phone)
- Screen: Dark gradient (#1E293B → #0F172A)
- Same simulated UI with dark theme styling
- Indigo button with dark text instead of white

## Colour Palette (Cover-Specific)
| Element | Colour |
|---------|--------|
| BG start | `#0B0B1E` |
| BG mid | `#1A1A4E` |
| BG end | `#4F46E5` |
| Title text | `#FFFFFF` |
| Subtitle text | `#C7D2FE` |
| Tagline text | `#A5B4FC` |
| CTA gradient start | `#818CF8` |
| CTA gradient end | `#6366F1` |
| Badge M3 | `#14B8A6` |
| Badge responsive | `#8B5CF6` |
| Badge dark mode | `#F59E0B` |
| Phone frame | `#1E293B` |
| Phone screen light | `#FFFFFF` → `#F8FAFC` |
| Phone screen dark | `#1E293B` → `#0F172A` |

## Typography
- **Family:** Inter (primary), 'Segoe UI' (fallback), Arial (fallback), sans-serif (generic)
- **Title:** 76px / 1.1 / 800 (ExtraBold), tracking -1px
- **Subtitle:** 28px / 1.3 / 400 (Regular)
- **Tagline:** 18px / 1.4 / 400 (Regular)
- **Badges:** 13px / 1 / 700 (Bold)
- **CTA:** 16px / 1 / 700 (Bold), tracking +1px
- **Feature bullets:** 16px / 1.5 / 400 (Regular)
- **Eyebrow:** 13px / 1 / 600 (SemiBold), tracking +3px
- **Footer URL:** 12px / 1 / 400 (Regular)

## Usage
- Gumroad/CodeCanyon main listing image
- GitHub repository social preview fallback
- Product Hunt / launch announcements
- Landing page hero section
- Featured image on marketplace search results

## Designer Notes
- The indigo gradient communicates trust, security, and modernity — essential for an authentication product
- Dark theme base makes badges and CTA pop against the background
- Side-by-side phone mockups immediately convey cross-platform and dark/light mode support
- Flutter logo top-left establishes the framework association at a glance
- Keep the UI inside phone screens as blur/shape suggestions — do not render real code fonts at this scale
- Final render should use high-quality anti-aliasing; PNG export at 72 DPI is sufficient for web

## Tools
- [Figma](https://figma.com) — Design from scratch (recommended)
- [Canva](https://canva.com) — Template-based design
- [Pixelmator Pro](https://pixelmator.com) — Image compositing
- [Sketch](https://sketch.com) — Vector design
- **Mockup generator:** [Shots.so](https://shots.so) or [CleanShot](https://cleanshot.com) for device frames
