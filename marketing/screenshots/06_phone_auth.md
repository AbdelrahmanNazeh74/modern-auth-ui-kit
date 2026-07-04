# Screenshot 06 — Phone Authentication

## File
`06_phone_auth.png`

## Dimensions
- **Width:** 360px
- **Height:** 780px
- **Aspect Ratio:** 6:13
- **Orientation:** Portrait (mobile)

## Screen
Phone Auth screen (`phone_auth_screen.dart`) in light theme

## Camera Position
- **Framing:** Full-screen capture, no cropping
- **Viewport:** Pixel 8 / iPhone 15 Pro viewport (360×780 logical pixels)
- **Zoom:** 1× (no zoom)

## Device Frame
- **Overlay:** iPhone 15 Pro / Pixel 8 Pro frame

## Spacing
- Card padding: 24px
- Country code picker to phone field: 8px
- Phone field to button: 24px

## Background
- Solid white (`#FFFFFF`)

## Title
- "Phone Authentication" — 24px, bold, #0F172A
- Subtitle: "Enter your phone number to receive a verification code" — 14px, regular, #64748B

## Prerequisites (before capture)
1. Set theme to light mode
2. Navigate to phone auth screen
3. Open country code picker and select "United States (+1)" — or show the picker dropdown open
4. Pre-fill phone number field with "(555) 123-4567"
5. If possible, show the country code picker dropdown expanded (demonstrates the feature)

## Visual Checklist
- [ ] Country code picker is visible (showing flag + code)
- [ ] Phone number field shows formatted number
- [ ] "Send Code" button is enabled
- [ ] Country code picker dropdown is either:
  - Closed and showing selected country, OR
  - Open and showing searchable list with flag icons
- [ ] Phone icon in the input field
- [ ] Footer with alternative sign-in option (if applicable)

## Post-Processing
- Optimise with `pngquant --quality=80-95`
- Max file size: 500 KB

## Notes for Designer
- The country code picker with search is a key feature — capture it expanded if possible
- This screen is unique compared to standard email auth — give it visual emphasis
- The flag icons add colour and visual interest to the screenshot
