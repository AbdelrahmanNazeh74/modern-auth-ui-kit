# Screenshots — Master Index

This folder contains specification files for all product screenshots. Each file describes the exact screen, camera position, device frame, spacing, background, title, and subtitle for one screenshot.

## Screenshot Inventory

| #  | File | Screen | Theme | Device | Dimensions |
|----|------|--------|-------|--------|------------|
| 01 | `01_login_light.md` | Login | Light | Phone | 360×780 |
| 02 | `02_login_dark.md` | Login | Dark | Phone | 360×780 |
| 03 | `03_register.md` | Register | Light | Phone | 360×780 |
| 04 | `04_forgot_password.md` | Forgot Password | Light | Phone | 360×780 |
| 05 | `05_otp.md` | OTP Verification | Light | Phone | 360×780 |
| 06 | `06_phone_auth.md` | Phone Auth | Light | Phone | 360×780 |
| 07 | `07_email_verification.md` | Email Verification | Light | Phone | 360×780 |
| 08 | `08_components.md` | Widget Showcase | Light | Composite | 1080×1920 |
| 09 | `09_tablet.md` | Login (Responsive) | Light | Tablet | 1024×1366 |
| 10 | `10_desktop.md` | Login (Web/Desktop) | Light | Desktop | 1920×1080 |

## Common Specifications

### Format
- **Format:** PNG (lossless, RGB)
- **Color Space:** sRGB
- **Max File Size:** See per-file specification (500 KB – 1.5 MB)
- **Density:** 72 DPI

### Device Frame Tools
- [CleanShot](https://cleanshot.com) — macOS screen capture with device frames
- [Shots.so](https://shots.so) — Free device mockups (iPhone, iPad, browser)
- [Screenshot.rocks](https://screenshot.rocks) — Browser mockups
- [Mockup.photos](https://mockup.photos) — Real device photos with screen overlay

### Generation Workflow
1. Run the app on the appropriate simulator/device
2. Navigate to the target screen
3. Pre-fill all form fields with sample data
4. Capture screenshot using simulator tools (`Cmd+S` on iOS, screenshot button on Android)
5. Apply device frame overlay (if using frame)
6. Optimize with `pngquant` or similar
7. Name the file exactly as specified
8. Replace the placeholder in the marketplace listing

### Quality Checklist (Applies to All)
- [ ] No debug banners or overflow errors
- [ ] No simulator chrome (home indicator, etc.) visible inside frame
- [ ] All form fields are populated (not empty)
- [ ] Text is readable at native resolution
- [ ] Colour profile is sRGB (no colour shift)
- [ ] File size is under the specified limit
- [ ] Device frame matches the platform (iPhone/iPad/Android/Desktop)
- [ ] Screenshot tells a clear story at a glance
