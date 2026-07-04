# Demo Video — Storyboard (60 Seconds)

## File
`demo.mp4`

## Dimensions
- **Width:** 1920px
- **Height:** 1080px
- **Aspect Ratio:** 16:9
- **Frame Rate:** 30 FPS
- **Duration:** 60 seconds (+2s buffer = 62s total)
- **Format:** H.264 MP4, AAC audio 128 kbps
- **Max File Size:** 50 MB
- **Bitrate:** ~6.5 Mbps (target)

---

## Scene 1 — Hero / Title Card

| Property | Value |
|----------|-------|
| **Time** | 0:00 – 0:05 |
| **Duration** | 5 seconds |

### Visual
- Dark gradient background (indigo/dark navy) with animated grid/particles
- Flutter logo slides in from top (0–0.5s)
- Title "Modern Auth UI Kit" types in or fades in with scale (0.5–2s)
- Subtitle "Flutter Authentication Screens & Widgets" fades in below (2–3s)
- Badges row appears one by one: Material 3 · Dark Mode · Responsive (3–4.5s)
- Subtle zoom/pulse on background (continuous)

### Audio
- **Music:** Royalty-free modern electronic/ambient intro swell, fade in (0–2s)
- **Voiceover (optional):** "Meet Modern Auth UI Kit — the most complete authentication UI library for Flutter."

### Transitions
- Fade out to black (4.5–5s) → crossfade to Scene 2

---

## Scene 2 — Login Screen

| Property | Value |
|----------|-------|
| **Time** | 0:05 – 0:10 |
| **Duration** | 5 seconds |

### Visual
- iPhone 15 Pro device frame centered, light mode
- Login card slides up into view (0.5s)
- Fields auto-populate with animation:
  - Email: "user@example.com" typed (0–1.5s)
  - Password: "••••••••" typed (1.5–3s)
  - Checkbox toggles ON (3–3.5s)
- "Sign In" button highlight/glow (3.5–4.5s)
- Camera slowly zooms in slightly (continuous)

### Audio
- Subtle UI click/type sounds
- **VO:** "A complete login screen with email, password, remember me, and social login — all themed with Material 3."

### Transitions
- Swipe right (0.3s) → Scene 3

---

## Scene 3 — Register Screen

| Property | Value |
|----------|-------|
| **Time** | 0:10 – 0:15 |
| **Duration** | 5 seconds |

### Visual
- Same device frame, light mode
- Register screen slides in from right
- Fields populate:
  - Name: "Jane Doe" (0–1s)
  - Email: "jane@example.com" (1–2s)
  - Password typing with strength bar filling step by step (2–4s)
  - Strength bar reaches 4/5 — strong indicator glows green
- "Create Account" button pulses

### Audio
- UI sounds continue
- **VO:** "Registration with real-time password strength feedback — your users will thank you."

### Transitions
- Slide up (0.3s) → Scene 4

---

## Scene 4 — OTP Verification

| Property | Value |
|----------|-------|
| **Time** | 0:15 – 0:20 |
| **Duration** | 5 seconds |

### Visual
- Same device frame, light mode
- OTP screen slides in
- Phone number shown: "+1 (555) 123-4567"
- 4 OTP digits auto-fill sequentially with bounce animation (0–2.5s):
  - Digit 1 → Digit 2 → Digit 3 → Digit 4
- Each digit auto-advances to the next field
- "Verify" button glows and activates
- Brief success flash/checkmark overlay (4–4.5s)

### Audio
- Digit entry sounds (4 quick beeps)
- Success chime at verification
- **VO:** "OTP verification with paste detection and auto-advance — no manual tabbing required."

### Transitions
- Crossfade (0.3s) → Scene 5

---

## Scene 5 — Phone Authentication

| Property | Value |
|----------|-------|
| **Time** | 0:20 – 0:25 |
| **Duration** | 5 seconds |

### Visual
- Same device frame, light mode
- Phone Auth screen fades in
- Country code picker expands showing scrollable flag list (0–1.5s)
- Smooth scroll through countries (1.5–2.5s)
- Select "United States (+1)" (2.5–3s)
- Phone field types: "(555) 123-4567" (3–4.5s)
- "Send Code" button pulses

### Audio
- Scrolling sound effect
- **VO:** "Phone authentication with a searchable country code picker — works for any region."

### Transitions
- Phone rotates/flip transition (0.5s) → Scene 6

---

## Scene 6 — Dark Mode Transition

| Property | Value |
|----------|-------|
| **Time** | 0:25 – 0:30 |
| **Duration** | 5 seconds |

### Visual
- The phone does a 3D rotation effect
- During the rotation, theme morphs from light to dark (0–2s)
- Dark mode login screen settles into view (2–3s)
- Phone is now in dark mode with OLED background
- Subtle glow effects around the card (3–5s)
- Camera slowly pulls back to show more context

### Audio
- Whoosh sound effect during rotation
- Ambient pad shift to darker tone
- **VO:** "Full dark mode support with a single toggle — beautifully themed for OLED displays."

### Transitions
- Zoom out + fade (0.5s) → Scene 7

---

## Scene 7 — Social Login Showcase

| Property | Value |
|----------|-------|
| **Time** | 0:30 – 0:35 |
| **Duration** | 5 seconds |

### Visual
- Two phones side by side (light + dark mode)
- Login screen on both, showing social buttons
- Social icons pulse/glow one by one: Google → Apple → GitHub → Facebook → Microsoft (0–3s)
- Callout text appears: "5 Social Providers — Official SVGs Included" (3–4.5s)

### Audio
- Icon appearance sounds
- **VO:** "Five social login providers with official brand SVGs — Google, Apple, GitHub, Facebook, and Microsoft."

### Transitions
- Push left (0.3s) → Scene 8

---

## Scene 8 — Email Verification / Forgot Password

| Property | Value |
|----------|-------|
| **Time** | 0:35 – 0:38 |
| **Duration** | 3 seconds |

### Visual
- Split screen: two phones showing Forgot Password (left) and Email Verification (right)
- Forgot Password: email field pre-filled, "Send Reset Link" button
- Email Verification: mail icon, "Check Your Email" screen
- Both gently animate

### Audio
- **VO:** "Forgot password and email verification flows included — complete the auth cycle."

### Transitions
- Swipe up (0.3s) → Scene 9

---

## Scene 9 — Components Grid

| Property | Value |
|----------|-------|
| **Time** | 0:38 – 0:43 |
| **Duration** | 5 seconds |

### Visual
- Full-screen widget showcase (not a phone frame)
- Grid of widgets animating in:
  - Row 1: PrimaryButton, LoadingButton, SocialButton, DarkModeToggle (0–1.5s)
  - Row 2: AppTextField, AppPasswordField, OtpField, PasswordStrength (1.5–3s)
  - Row 3: AppToast, ConfirmationDialog, LoadingOverlay, AuthCard (3–4.5s)
- Each widget highlights briefly as it appears
- Title at top: "20+ Reusable Widgets"

### Audio
- Grid/card appear sounds
- **VO:** "Over 20 reusable widgets — buttons, inputs, feedback components, and more — all themed consistently."

### Transitions
- Zoom in (0.3s) → Scene 10

---

## Scene 10 — Responsive: Tablet + Desktop

| Property | Value |
|----------|-------|
| **Time** | 0:43 – 0:50 |
| **Duration** | 7 seconds |

### Visual
- Phone → Tablet → Desktop transition sequence

#### Tablet (0–3s)
- iPad Pro frame appears
- Login card centred on tablet (max-width constrained)
- Show the empty space around the card
- Callout: "Responsive Layout — Constrained Max-Width"

#### Desktop (3–7s)
- iPad morphs/expands into a full desktop browser window (1920×1080)
- Same login card, centred, floating on a gradient background
- Desktop chrome visible (browser frame)
- Feature badges float around the screen
- Split screen with editor/IDE on one side (conveys "developer tool")

### Audio
- Cinematic build-up
- **VO:** "Responsive by design — the same gorgeous auth screens work on phones, tablets, desktops, and web browsers."

### Transitions
- Crossfade (0.5s) → Scene 11

---

## Scene 11 — Onboarding (Bonus Feature)

| Property | Value |
|----------|-------|
| **Time** | 0:50 – 0:54 |
| **Duration** | 4 seconds |

### Visual
- Phone frame, light mode
- Onboarding screen with 3-step carousel
- User swipes through 3 pages: "Welcome" → "Features" → "Get Started" (0–3s)
- Page indicators animate
- "Get Started" button appears on final slide (3–4s)

### Audio
- Swipe sounds
- **VO:** "A three-step onboarding carousel — perfect for first-run experiences."

### Transitions
- Fade to dark (0.5s) → Scene 12

---

## Scene 12 — Outro / Call to Action

| Property | Value |
|----------|-------|
| **Time** | 0:54 – 1:02 |
| **Duration** | 8 seconds |

### Visual
- Dark gradient background (matches intro)
- Flutter logo fades in (0–1s)
- "Modern Auth UI Kit" title fades in (1–2s)
- Feature summary appears line by line:
  - "8 Screens" (2–3s)
  - "20+ Widgets" (3–4s)
  - "Material 3 · Dark Mode · Responsive" (4–5s)
  - "5 Social Providers · EN + ES" (5–6s)
- CTA button slides up: "Get Started" (6–7s)
- URL: "gumroad.com / codecanyon.net" (7–7.5s)
- Fade to black (7.5–8s)

### Audio
- Music swells and resolves
- **VO:** "Modern Auth UI Kit — available now on Gumroad and CodeCanyon. Get started today."

---

## Production Notes

### Equipment & Software
| Item | Recommendation |
|------|----------------|
| **Editing** | Adobe Premiere Pro, Final Cut Pro, or DaVinci Resolve |
| **Animation** | Adobe After Effects (for transitions and device morphing) |
| **Screen recording** | CleanShot or OBS Studio (lossless) |
| **Device frames** | Shots.so or CleanShot device frame overlays |
| **Music** | Artlist, Epidemic Sound, or Uppbeat (royalty-free) |
| **Sound effects** | UI sounds from Mixkit or ZapSplat |
| **Voiceover** | Professional VO artist (baritone, warm, tech tone) or AI voice |

### Audio Mix Levels
| Element | Level |
|---------|-------|
| Background music | −18 dB (duck to −24 dB during VO) |
| Voiceover | −6 dB (peak) |
| Sound effects | −12 dB |
| Total mix peak | −3 dB |

### Logo & Watermark
- Add small "Modern Auth UI Kit" watermark in bottom-right corner throughout video
- Flutter logo in top-right corner during phone scenes

### Captions
- Add English captions (white text with black outline, 24px)
- Positioned in lower third, avoiding the watermark area

### Export Settings
| Parameter | Value |
|-----------|-------|
| **Codec** | H.264 |
| **Resolution** | 1920×1080 |
| **Frame rate** | 29.97 FPS |
| **Bitrate** | 6.5 Mbps VBR (2-pass) |
| **Audio** | AAC 48kHz, 128 kbps |
| **Pixel aspect** | Square (1.0) |
| **Profile** | High |
| **Level** | 4.1 |
| **Keyframe interval** | 2 seconds (60 frames) |
