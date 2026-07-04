# Screenshot 01 — Login (Light Mode)

## File
`01_login_light.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Login screen (`login_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame (silver or black)
- **Frame style:** CleanShot "modern" or Shots.so "iPhone 15 Pro" template
- **Frame opacity:** 100%, drop shadow at y=4, blur=12, 25% black

## Spacing
- Card padding: 24px from screen edges
- Between form fields: 16px
- Between button and social divider: 24px
- Bottom footer: 24px from bottom of card

## Background
- **Type:** Solid white (`#FFFFFF`) or subtle off-white (`#F8FAFC`)
- **Gradient (optional):** Subtle top-to-bottom white-to-gray-50 (`#F9FAFB`)
- **Pattern:** None (keep minimal)

## Title
- "Welcome Back" — 24px, bold, #0F172A
- Subtitle: "Sign in to your account" — 14px, regular, #64748B

## Subtitle
- 16px below title
- Centered alignment
- Regular weight, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to login screen
3. Pre-fill email field with "user@example.com"
4. Pre-fill password field with "••••••••"
5. Enable the "Remember Me" checkbox
6. Enable at least 2 social buttons (Google + GitHub)

## Visual Checklist
- [ ] Email field shows sample email
- [ ] Password field shows masked input
- [ ] "Remember Me" checkbox is checked
- [ ] "Sign In" button is filled indigo
- [ ] "or continue with" divider is visible
- [ ] Social icons are rendered (Google, Apple, GitHub)
- [ ] "Don't have an account? Sign Up" footer is visible
- [ ] AuthCard has proper rounded corners (24px)
- [ ] Status bar shows light mode indicator
- [ ] No debug banners or overflow errors visible

## Post-Processing
- Crop to device frame inner display only (or apply frame overlay)
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB
