# Social Preview Image Specification

## File
`social-preview.png` (replace the SVG placeholder)

## Dimensions
- **Width:** 1200px
- **Height:** 630px
- **Aspect Ratio:** 1.91:1
- **Orientation:** Landscape

## Format
- **Format:** PNG (lossless, RGB)
- **Color Space:** sRGB
- **Max File Size:** 1 MB
- **Density:** 72 DPI

## Composition

### Layout Grid
- Full content centered horizontally (x=600)
- Top third: Flutter logo + title (y=100–275)
- Middle third: tagline badges + CTA (y=315–390)
- Bottom third: stats + footer (y=470–490)
- Accent border top: full width, 4px height
- Border frame: 20px inner offset, subtle 8% white stroke

### Z-Order (bottom to top)
1. Background gradient + grid pattern
2. Accent border top
3. Decorative circles (right and left)
4. Border frame
5. Flutter logo (centered top)
6. Title text
7. Subtitle text
8. Tagline badges row (4 pills)
9. CTA button with shadow
10. Bottom stats row
11. Placeholder guide text

## Background
- **Gradient:** Deep navy (#0B0B1E) → Midnight indigo (#1A1A4E) → Vivid indigo (#4F46E5)
- **Grid overlay:** 40×40px, white lines at 3% opacity
- **Top accent:** 4px full-width gradient bar (#818CF8 → #6366F1)
- **Decorative circles:** x=1050/y=150, r=120 + r=80 at 4–6% opacity; x=150/y=500, r=60 at 4% opacity

## Content

### Headline
- **Flutter logo:** 48×48px, centered at x=560, y=120 (top of content area)
- **Title:** "Modern Auth UI Kit" — 48px, extra-bold (800), tracking -0.5px, #FFFFFF
- **Subtitle:** "Flutter Authentication Screens & Widgets" — 22px, regular (400), #A5B4FC

### Tagline Badges (pill-shaped, 120×30px each, y=320)
- Material 3 — white text at 8% opacity bg
- Dark Mode — white text at 8% opacity bg
- Responsive — white text at 8% opacity bg
- 8 Screens — white text at 8% opacity bg
- Badge spacing: 15px gap
- All semi-transparent pills with #C7D2FE text

### Call to Action
- "DROP-IN AUTH UI" — 240×44px pill button, indigo gradient (#818CF8 → #6366F1)
- White text, 15px, bold, tracking +1px
- Drop shadow (y=4, blur=8, 30% black)

### Bottom Stats (y=490)
- "8 Screens" — 13px, #64748B
- Bullet separator
- "20+ Widgets" — 13px, #64748B
- Bullet separator
- "5 Social Providers" — 13px, #64748B

## Colour Palette (Social Preview)
| Element | Colour |
|---------|--------|
| BG start | `#0B0B1E` |
| BG mid | `#1A1A4E` |
| BG end | `#4F46E5` |
| Title | `#FFFFFF` |
| Subtitle | `#A5B4FC` |
| CTA | `#818CF8` → `#6366F1` |
| Border frame | `#FFFFFF` at 8% |
| Stats text | `#64748B` |
| Separator dots | `#475569` |

## Typography
- **Family:** Inter, 'Segoe UI', Arial, sans-serif
- **Title:** 48px / 1.2 / 800, tracking -0.5px
- **Subtitle:** 22px / 1.3 / 400
- **Badges:** 12px / 1 / 600
- **CTA:** 15px / 1 / 700, tracking +1px
- **Stats:** 13px / 1 / 400

## Platform Requirements

### GitHub (OG Image)
- Rendered at 1200×630px
- Central text must be readable when cropped to 600×315px (mobile share sheets)
- Title must be ≥36px to remain legible at small card sizes
- No critical information below y=500 (often cropped by Twitter/Facebook)

### Twitter/X (Large Card)
- Rendered at 1200×630px
- Safe zone: 800×440px (centered)
- CTA and title must fit within the safe zone

### Discord / Slack
- Rendered at 440×220px (small inline)
- Only title and subtitle are reliably visible
- Ensure title ≥36px for legibility

### Facebook / LinkedIn
- Rendered at 1200×630px (full width)
- Bottom CTA may be hidden behind share action overlay
- All critical text should be in the top 400px

## Usage
- GitHub repository social preview (OG image)
- Twitter/X link cards
- Discord/Slack link embeds
- Facebook/LinkedIn link previews
- Gumroad share cards

## Designer Notes
- Semi-transparent pill-shaped badges create a clean tag cloud without distracting from the title
- Bottom stats row provides quick value proposition for scanning users
- The 1.91:1 ratio matches all major social platforms
- Flutter logo reinforces the framework — essential for developer audiences
- Keep background clean; social previews are often viewed on crowded feeds
- Export with sRGB colour profile to avoid colour shift across platforms
- Optimal file size under 100 KB for fast social network CDN delivery

## Tools
- [Figma](https://figma.com) — Social preview template with safe-zone guides
- [Canva](https://canva.com) — Quick social media templates
- [Social Share Preview](https://socialsharepreview.com) — Test rendering
- [pngquant](https://pngquant.org) — Optimise to <100 KB
