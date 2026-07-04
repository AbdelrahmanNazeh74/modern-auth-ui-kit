# Screenshot 03 — Register

## File
`03_register.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Register screen (`register_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame (silver)
- **Frame style:** CleanShot "modern" or Shots.so "iPhone 15 Pro" template

## Spacing
- Card padding: 24px
- Between form fields: 14px (3 fields: name, email, password)
- Between password field and button: 24px
- Bottom footer: 20px

## Background
- Solid white (`#FFFFFF`)

## Title
- "Create Account" — 24px, bold, #0F172A
- Subtitle: "Sign up to get started" — 14px, regular, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to register screen
3. Pre-fill name field with "Jane Doe"
4. Pre-fill email field with "jane@example.com"
5. Pre-fill password field with "••••••••"
6. Password strength indicator should show medium-to-strong
7. Enable social buttons (Google + GitHub)

## Visual Checklist
- [ ] Name field shows "Jane Doe"
- [ ] Email field shows "jane@example.com"
- [ ] Password field shows masked input with strength indicator
- [ ] Password strength bar is visible and shows ≥2 segments filled
- [ ] "Create Account" button is enabled
- [ ] Social login section is visible
- [ ] "Already have an account? Sign In" footer is visible
- [ ] Form is scrolled to show all fields (or capture at rest position)
- [ ] No overflow or clipping

## Post-Processing
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- The register screen has more fields than login — ensure all content is visible
- The password strength indicator is a highlight feature worth emphasising
- Consider showing the strength bar at 3/5 bars filled for "strong" visual
