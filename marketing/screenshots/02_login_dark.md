# Screenshot 02 — Login (Dark Mode)

## File
`02_login_dark.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Login screen (`login_screen.dart`) in dark theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame with dark bezel
- **Frame style:** CleanShot "modern dark" or Shots.so dark template
- **Frame opacity:** 100%, drop shadow at y=4, blur=12, 25% black

## Spacing
- Card padding: 24px from screen edges
- Between form fields: 16px
- Between button and social divider: 24px
- Bottom footer: 24px from bottom of card

## Background
- **Type:** Dark surface (`#1E293B`) or deep navy (`#0F172A`)
- **No gradient** — flat dark background for contrast

## Title
- "Welcome Back" — 24px, bold, #F8FAFC
- Subtitle: "Sign in to your account" — 14px, regular, #94A3B8

## Subtitle
- 16px below title
- Centered alignment
- Regular weight, #94A3B8

## Prerequisites (before capture)
1. Set theme to dark mode
2. Navigate to login screen
3. Pre-fill email field with "user@example.com"
4. Pre-fill password field with "••••••••"
5. Enable the "Remember Me" checkbox
6. Enable social buttons (Google + GitHub + Apple)
7. Toggle dark mode to ensure all components render correctly

## Visual Checklist
- [ ] Email field shows sample email with dark input styling
- [ ] Password field shows masked input
- [ ] "Remember Me" checkbox is checked (dark variant)
- [ ] "Sign In" button is filled indigo
- [ ] "or continue with" divider is visible (dark variant)
- [ ] Social icons are rendered (Google, Apple, GitHub)
- [ ] "Don't have an account? Sign Up" footer is visible
- [ ] AuthCard has proper dark surface color
- [ ] Status bar shows dark mode indicator
- [ ] No debug banners or overflow errors visible

## Post-Processing
- Ensure black levels are correct — dark mode should have true blacks in OLED-style areas
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- This screenshot will appear alongside the light mode version to demonstrate dark mode support
- Consider placing these side by side in the cover image or collage
- The contrast between light and dark variants is a key selling point
