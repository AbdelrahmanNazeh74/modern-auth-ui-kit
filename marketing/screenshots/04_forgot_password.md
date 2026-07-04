# Screenshot 04 — Forgot Password

## File
`04_forgot_password.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Forgot Password screen (`forgot_password_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame

## Spacing
- Card padding: 24px
- Field to button: 20px
- Content vertically centered (shorter screen — only email field)

## Background
- Solid white (`#FFFFFF`)

## Title
- "Forgot Password" — 24px, bold, #0F172A
- Subtitle: "Enter your email to receive a reset link" — 14px, regular, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to forgot password screen
3. Pre-fill email field with "user@example.com"

## Visual Checklist
- [ ] Email field shows "user@example.com"
- [ ] "Send Reset Link" button is enabled
- [ ] Back navigation arrow is visible (top-left)
- [ ] AuthCard is vertically centred (non-scrolling layout)
- [ ] "Remember your password? Sign In" footer visible
- [ ] Mail/envelope icon visible in email field

## Post-Processing
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- This is one of the simpler screens — emphasise the clean, minimal design
- The single-field form communicates ease of use
- Place next to OTP or Reset Password screens to show the complete recovery flow
