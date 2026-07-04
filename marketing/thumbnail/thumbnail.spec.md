# Thumbnail Image Specification

## File
`thumbnail.png` (replace the SVG placeholder)

## Dimensions
- **Width:** 1200px
- **Height:** 900px
- **Aspect Ratio:** 4:3
- **Orientation:** Portrait (tall)

## Format
- **Format:** PNG (lossless, RGB)
- **Color Space:** sRGB
- **Max File Size:** 2 MB
- **Density:** 72 DPI

## Composition

### Layout Grid
- Title block: vertically centered (y=280 to y=520)
- Badges row: y=560
- Phone icon: y=635
- CTA button: y=740
- All content horizontally centered on x=600
- Top accent line: full width, 6px height

### Z-Order (bottom to top)
1. Background gradient + grid pattern
2. Top accent line (#818CF8 → #6366F1)
3. Flutter badge (top-right corner)
4. Eyebrow text
5. Title text (2 lines)
6. Subtitle text
7. Feature badges (3 pills)
8. Phone icon with screen dots
9. CTA button with shadow
10. Placeholder guide text

## Background
- **Gradient:** Deep navy (#0B0B1E) → Midnight indigo (#1A1A4E) → Vivid indigo (#4F46E5)
- **Grid overlay:** 40×40px, white lines at 3% opacity
- **Top accent line:** 6px full-width bar at top edge

## Content

### Headline
- **Eyebrow:** "AUTHENTICATION UI KIT" — 16px, bold (700), tracking +4px, #818CF8
- **Title line 1:** "Modern Auth" — 72px, extra-bold (800), tracking -1px, #FFFFFF
- **Title line 2:** "UI Kit" — 72px, extra-bold (800), tracking -1px, #FFFFFF
- **Subtitle:** "Premium Flutter Auth Screens & Widgets" — 22px, regular (400), #A5B4FC

### Feature Badges (pill-shaped, 120×32px each, y=560)
- Material 3 — #14B8A6, 12px bold white text
- Responsive — #8B5CF6, 12px bold white text
- Dark Mode — #F59E0B, 12px bold white text
- Badge spacing: 15px gap between pills
- Total width of badge row: 390px, centered on x=600

### Phone Icon (y=635)
- Body: 48×80px, rounded 10px, white at 10% opacity
- Screen: 36×56px, rounded 6px, white at 5% opacity
- Notch: small circle at top center
- Screen content: 3 thin horizontal bars (indigo + white)

### Call to Action
- "LEARN MORE" — 240×48px pill button, indigo gradient (#818CF8 → #6366F1)
- White text, 15px, bold, tracking +1px
- Drop shadow (y=6, blur=12, 40% black)

## Colour Palette (Thumbnail-Specific)
| Element | Colour |
|---------|--------|
| BG start | `#0B0B1E` |
| BG mid | `#1A1A4E` |
| BG end | `#4F46E5` |
| Eyebrow | `#818CF8` |
| Title | `#FFFFFF` |
| Subtitle | `#A5B4FC` |
| Accent line | `#818CF8` → `#6366F1` |
| Badge M3 | `#14B8A6` |
| Badge responsive | `#8B5CF6` |
| Badge dark mode | `#F59E0B` |
| CTA | `#818CF8` → `#6366F1` |
| Flutter badge | `#54C5F8` + `#FFFFFF` 10% |

## Typography
- **Family:** Inter, 'Segoe UI', Arial, sans-serif
- **Eyebrow:** 16px / 1 / 700, tracking +4px, uppercase
- **Title:** 72px / 1.1 / 800, tracking -1px
- **Subtitle:** 22px / 1.3 / 400
- **Badges:** 12px / 1 / 700
- **CTA:** 15px / 1 / 700, tracking +1px
- **Flutter badge:** 12px / 1 / 600

## Usage
- YouTube/Gumroad video thumbnail
- Search result preview image
- Social media link preview fallback
- Blog post featured image
- Gumroad search card

## Designer Notes
- 4:3 portrait format works best for mobile-first platforms (YouTube shorts, Instagram, Gumroad cards)
- Large bold title ensures readability even at small sizes (e.g., mobile search results)
- High contrast between dark background and bright badges/CTA
- Minimal visual clutter — only essential information
- The phone icon is a subtle reference to mobile auth without competing with the title
- Keep the composition tight; this image is often viewed at 200×150px in search results

## Tools
- [Figma](https://figma.com) — Recommended for vector layout
- [Canva](https://canva.com) — Quick templates
- [Photoshop](https://adobe.com/photoshop) — Raster compositing
