# Screenshot 08 — Components Showcase

## File
`08_components.png`

## Dimensions
- **Width:** 1080px
- **Height:** 1920px
- **Aspect Ratio:** 9:16
- **Orientation:** Portrait (vertical collage)

## Screen
Composite screenshot — NOT a single app screen. This is a collage of individual widget close-ups.

## Composition
A tiled grid showcasing the key widgets:

### Row 1: Buttons (y=0–200)
- PrimaryButton (filled indigo, enabled)
- PrimaryButton (disabled, gray)
- LoadingButton (with spinner)
- SocialButton (Google variant with SVG icon)

### Row 2: Inputs (y=220–420)
- AppTextField (with leading icon, sample text)
- AppTextField (with error state and error message)
- AppPasswordField (with visibility toggle visible)

### Row 3: Feedback (y=440–700)
- PasswordStrengthIndicator (at 4/5 bars)
- AppToast (success variant, green)
- LoadingOverlay (semi-transparent overlay with spinner)
- ConfirmationDialog (visible on dimmed background)

### Row 4: Auth Components (y=720–950)
- AuthCard with shadow
- AuthDivider ("or continue with")
- AuthFooter ("Already have an account?")
- DarkModeToggle (animated sun/moon)

## Camera Position
- **Not a single screen capture** — this is a design composite
- Each widget should be captured individually from the running app or rendered in a design tool
- Background for each tile: Alternating light gray (#F8FAFC) and white (#FFFFFF)

## Device Frame
- No device frame — full-width composite
- Slight rounded corners on each widget card (8px)

## Spacing
- Between rows: 20px
- Between columns: 16px
- Grid padding: 24px all sides
- 2-column layout for smaller widgets, full-width for larger components

## Title (top of composite)
- **Title:** "20+ Reusable Widgets" — 28px, bold, #0F172A
- **Subtitle:** "Buttons, Inputs, Feedback, Auth Components & More" — 16px, regular, #64748B

## Footer (bottom of composite)
- Centered text: "All widgets support Material 3 light & dark themes"
- 13px, regular, #94A3B8

## Visual Checklist
- [ ] All 12+ widgets are clearly visible and labelled
- [ ] Indigo colour scheme is consistent across all widgets
- [ ] Widgets are in their interactive state (not default/empty)
- [ ] Text is readable at 1080px width
- [ ] Background alternates between white and light gray for visual separation
- [ ] No overlapping elements
- [ ] Consistent rounded corners and shadows

## Post-Processing
- Add subtle dividers between rows (1px, #E2E8F0)
- Optimise with `pngquant --quality=80-95`
- Max file size: 1 MB

## Notes for Designer
- This is the most information-dense screenshot — it answers "what widgets does this kit include?"
- Prioritise the most visually impressive widgets (password strength, social buttons, dark mode toggle)
- Add small labels under each widget (e.g., "PrimaryButton", "OtpField")
- This screenshot is often the deciding factor for buyers — make it comprehensive
