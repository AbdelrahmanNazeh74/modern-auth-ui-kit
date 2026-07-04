# Screenshot 09 — Tablet (Responsive Layout)

## File
`09_tablet.png`

## Dimensions
- **Width:** 1024px
- **Height:** 1366px
- **Aspect Ratio:** 3:4
- **Orientation:** Portrait (tablet)

## Screen
Login screen (`login_screen.dart`) in light theme on tablet form factor

## Camera Position
- **Framing:** Full-screen capture
- **Viewport:** iPad Pro 11" / iPad Air viewport (1024×1366 logical pixels)
- **Zoom:** 1×
- **Simulator:** iPad Pro 11-inch or similar tablet simulator

## Device Frame
- **Overlay:** iPad Pro 11" frame (silver or space gray)
- **Frame style:** CleanShot "iPad Pro" or Shots.so tablet template
- **Show the full device** including bezels for recognisability

## Spacing
- AuthCard max-width constrained (~440px), centred on screen
- Vertical centering: AuthCard vertically centred with generous top/bottom margins
- Inner card padding: 32px (more spacious than mobile)
- Between form fields: 20px

## Background
- **Type:** Soft gradient from white (`#FFFFFF`) to gray-50 (`#F9FAFB`)
- **Pattern:** Subtle dot grid or mesh gradient

## Title
- "Welcome Back" — 28px, bold, #0F172A (slightly larger for tablet)
- Subtitle: "Sign in to your account" — 16px, regular, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Run app on iPad Pro 11" simulator
3. Navigate to login screen
4. Pre-fill email and password fields
5. Enable social buttons
6. Verify the responsive layout is active (card centred with max-width)

## Visual Checklist
- [ ] Login card is centred on screen (not stretched full-width)
- [ ] Card width is constrained (~440px) with empty space on sides
- [ ] Background gradient or colour fills the full viewport
- [ ] All form elements are larger and more spacious
- [ ] Social buttons are in a horizontal row (not stacked)
- [ ] Status bar shows iPad-style layout
- [ ] No elements are clipped or overflow
- [ ] Keyboard is NOT shown (clean state)

## Post-Processing
- Crop to device frame inner display
- Optimise with `pngquant --quality=80-95`
- Max file size: 1 MB

## Notes for Designer
- The responsive max-width layout is a key feature — show the empty space around the card
- Tablet screenshots prove the product works beyond mobile
- If possible, also capture the split-view or landscape variant showing even wider spacing
