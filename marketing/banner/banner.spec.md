# Banner Image Specification

## File
`banner.png` (replace the SVG placeholder)

## Dimensions
- **Width:** 1600px
- **Height:** 600px
- **Aspect Ratio:** 8:3
- **Orientation:** Wide landscape

## Format
- **Format:** PNG (lossless, RGB)
- **Color Space:** sRGB
- **Max File Size:** 3 MB
- **Density:** 72 DPI

## Composition

### Layout Grid
- Left content block: x=60 to x=600 (540px wide)
- Right device mockups: x=800 to x=1550 (750px wide)
- Vertical centerline: y=300
- Accent line top: full width, 4px height

### Z-Order (bottom to top)
1. Background gradient + grid pattern
2. Decorative circles (right side, 4–6% opacity)
3. Top accent line
4. Flutter logo (left, y-centered)
5. Title + subtitle + tagline
6. Feature badges row (5 pills)
7. CTA button
8. Device mockup row (3 devices)
9. Placeholder guide text

## Background
- **Gradient:** Deep navy (#0B0B1E) → Midnight indigo (#1A1A4E) → Vivid indigo (#4F46E5), horizontal left-to-right
- **Grid overlay:** 50×50px, white lines at 3% opacity
- **Decorative circles:** x=1400, y=300, r=200 + r=140, indigo at 4–6% opacity
- **Top accent:** 4px full-width gradient bar (#818CF8 → #6366F1)

## Content

### Headline Block
- **Flutter logo:** 48×48px rounded square, left of title, vertically centered
- **Title:** "Modern Auth UI Kit" — 52px, extra-bold (800), tracking -0.5px, #FFFFFF
- **Subtitle:** "Premium Flutter Authentication Screens & Widgets" — 20px, regular (400), #A5B4FC

### Feature Badges (pill-shaped, 110×30px each, y=370)
- Material 3 — #14B8A6
- Responsive — #8B5CF6
- Dark Mode — #F59E0B
- 8 Screens — #EC4899
- 20+ Widgets — #10B981
- Badge spacing: 15px gap between pills
- Total row width: 610px, starting at x=140

### Call to Action
- "GET STARTED" — 200×44px pill button, indigo gradient (#818CF8 → #6366F1)
- White text, 14px, bold, tracking +1px
- Drop shadow (y=4, blur=8, 30% black)
- Position: x=140, y=440

### Device Mockups (right side, y=80–420)

#### Phone 1 — Light Mode Login (x=920)
- Body: 160×340px, rounded 20px, #1E293B
- Screen: 150×292px, rounded 14px, white
- Notch: 40×12px pill, centered
- Simulated login screen with input fields and "Sign In" button

#### Phone 2 — Dark Mode Register (x=1100, y-offset +20)
- Body: 160×340px, rounded 20px, #0F172A
- Screen: 150×292px, rounded 14px, #1E293B
- Notch: dark variant
- Simulated register screen with fields and "Create" button

#### Tablet — OTP Screen (x=1280, y-offset +80)
- Body: 220×260px, rounded 12px, #1E293B
- Screen: 208×224px, rounded 8px, white
- Horizontal tablet form factor
- Simulated OTP 4-digit input + "Verify" button

## Colour Palette (Banner-Specific)
| Element | Colour |
|---------|--------|
| BG start | `#0B0B1E` |
| BG mid | `#1A1A4E` |
| BG end | `#4F46E5` |
| Title | `#FFFFFF` |
| Subtitle | `#A5B4FC` |
| Accent line | `#818CF8` → `#6366F1` |
| CTA | `#818CF8` → `#6366F1` |
| Badge 8 screens | `#EC4899` |
| Badge 20+ widgets | `#10B981` |

## Typography
- **Family:** Inter, 'Segoe UI', Arial, sans-serif
- **Title:** 52px / 1.2 / 800, tracking -0.5px
- **Subtitle:** 20px / 1.4 / 400
- **Badges:** 11px / 1 / 700
- **CTA:** 14px / 1 / 700, tracking +1px

## Usage
- README.md banner image at the top
- Gumroad/CodeCanyon header section
- Social media posts (Twitter/X, LinkedIn)
- Blog post header image
- Documentation site hero

## Designer Notes
- Wide 8:3 aspect ratio fits README banners and marketplace headers perfectly
- Three device mockups show the product's breadth (light mode, dark mode, tablet) at a glance
- Five feature badges in a row read as a quick spec sheet
- Flutter logo anchors the brand association immediately on the left
- Keep mockup UI simple — the viewer should recognise auth screens without reading tiny text
- Final PNG should be optimised with pngquant or similar for web delivery

## Tools
- [Figma](https://figma.com) — Vector layout with auto-layout for badges
- [Canva](https://canva.com) — Banner templates
- [Shots.so](https://shots.so) — Device frame generation
- [pngquant](https://pngquant.org) — PNG optimisation
