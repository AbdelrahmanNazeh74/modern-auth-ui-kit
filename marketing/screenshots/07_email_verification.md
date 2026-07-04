# Screenshot 07 — Email Verification

## File
`07_email_verification.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Email Verification screen (`email_verification_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame

## Spacing
- Card padding: 24px
- Icon area: 48px above title
- Title to description: 12px
- Description to action: 24px

## Background
- Solid white (`#FFFFFF`)

## Title
- "Check Your Email" — 24px, bold, #0F172A
- Subtitle/Description: "We sent a verification link to user@example.com. Click the link to activate your account." — 14px, regular, #64748B (2–3 lines)

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to email verification screen
3. Display the email address as "user@example.com"
4. Ensure the mail/envelope icon is rendered

## Visual Checklist
- [ ] Mail/envelope icon is displayed (large, centred)
- [ ] "Check Your Email" title is visible
- [ ] Email address is shown: "user@example.com"
- [ ] Instruction text is complete (2–3 lines)
- [ ] "Resend Email" or "Open Email App" button is visible
- [ ] "Back to Login" link is visible

## Post-Processing
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- This is a post-registration screen — capture the feeling of completion and next steps
- The mail icon should be visually prominent (indigo or teal)
- This screen pairs well with the Register screenshot in a collage
