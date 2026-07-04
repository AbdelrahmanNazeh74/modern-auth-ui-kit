# Screenshot 05 — OTP Verification

## File
`05_otp.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
OTP screen (`otp_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame

## Spacing
- Card padding: 24px
- OTP fields: 12px gap between each of the 4 digits
- Resend section: 20px below OTP fields
- Verify button: 24px below resend

## Background
- Solid white (`#FFFFFF`)

## Title
- "OTP Verification" — 24px, bold, #0F172A
- Subtitle: "Enter the code sent to +1 (555) 123-4567" — 14px, regular, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to OTP screen
3. Pre-fill OTP fields with sample code (e.g., "1 2 3 4") — or leave one empty for visual interest
4. Timer/resend counter should be in a visible state (e.g., "Resend in 30s" or "Resend")

## Visual Checklist
- [ ] 4 OTP input fields are visible (underlined or box style)
- [ ] At least 3 digits filled to show auto-advance behaviour
- [ ] Phone number is masked in subtitle: "+1 (555) 123-4567"
- [ ] Resend link or countdown timer is visible
- [ ] "Verify" button is enabled
- [ ] Back arrow visible
- [ ] Input fields have focus ring on active digit

## Post-Processing
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- The OTP screen is a standout feature — paste detection and auto-advance are key selling points
- Show the fields mid-fill to demonstrate the UX flow
- If possible, capture mid-animation of a digit auto-advancing
