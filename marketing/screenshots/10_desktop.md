# Screenshot 10 — Desktop (Web)

## File
`10_desktop.png`

## Dimensions
- **Width:** 1920px
- **Height:** 1080px
- **Aspect Ratio:** 16:9
- **Orientation:** Landscape (desktop)

## Screen
Login screen (`login_screen.dart`) in light theme running as web/desktop

## Camera Position
- **Framing:** Full browser window or desktop window capture
- **Viewport:** 1920×1080 (Full HD)
- **Zoom:** 1×
- **Platform:** Chrome / Edge browser at 1920×1080 window size, or macOS/Windows desktop build

## Device Frame
- **Option A:** Browser frame (Chrome/Edge with tab bar, URL bar showing localhost)
- **Option B:** Desktop window frame (macOS or Windows window chrome)
- **Style:** CleanShot "browser" or "window" frame template
- **Show the full desktop context** for maximum impact

## Spacing
- AuthCard max-width constrained (~440px), centred on screen
- Card is vertically and horizontally centred
- Inner card padding: 40px (most spacious variant)
- Between form fields: 24px
- Generous white space around the card demonstrates the responsive design

## Background
- **Type:** Themed gradient or solid colour filling the full desktop viewport
- **Idea:** Use the indigo gradient (`#0B0B1E → #1A1A4E → #4F46E5`) as the full-screen background with the login card floating on top — dramatic and premium
- **Alternative:** Clean white with subtle pattern

## Title
- "Welcome Back" — 28px, bold, #0F172A (or #FFFFFF if on dark gradient bg)
- Subtitle: "Sign in to your account" — 16px, regular, #64748B (or #C7D2FE if on dark bg)

## Prerequisites (before capture)
1. Run `flutter run -d chrome` or `flutter run -d windows` / `-d macos`
2. Resize browser/window to 1920×1080
3. Navigate to login screen
4. Pre-fill email and password fields
5. Enable social buttons
6. Verify responsive layout is active

## Visual Checklist
- [ ] Login card is centred with max-width constraint
- [ ] Full-screen background is visible
- [ ] All form fields are readable and properly scaled
- [ ] Social buttons may be split into a two-column layout (wider screen)
- [ ] Cursor is NOT visible (clean capture)
- [ ] No scrollbars visible
- [ ] Window chrome/browser chrome is styled appropriately

## Post-Processing
- If using browser frame, ensure the URL bar shows a clean localhost URL
- Consider adding a subtle background illustration to fill the desktop space
- Optimise with `pngquant --quality=80-95`
- Max file size: 1.5 MB

## Notes for Designer
- Desktop/web support is a major differentiator — this screenshot proves cross-platform capability
- The dramatic full-screen gradient background with a floating centred card creates a premium, modern SaaS feel
- Consider adding subtle decorative elements to the background (floating shapes, grid) to fill empty space
- This is often the last screenshot in the gallery — make it impressive
