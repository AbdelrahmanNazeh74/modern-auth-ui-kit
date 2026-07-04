# Demo GIF — Storyboard (30 Seconds)

## File
`demo.gif`

## Dimensions
- **Width:** 720px
- **Height:** 1560px (portrait, single phone)
- **Alternative:** 720×360px (landscape, letterboxed)
- **Frame Rate:** 15 FPS
- **Max File Size:** 10 MB
- **Format:** GIF (dithering: Floyd-Steinberg, optimised)
- **Color Palette:** Adaptive (256 colours max)

---

## Scene 1 — Hero / Title Card

| Property | Value |
|----------|-------|
| **Time** | 0–3s |
| **Duration** | 3 seconds |
| **Animation** | Fade in from black (0–0.5s), gentle scale bounce on title (0.5–1.2s) |

### Visual
- Dark gradient background (indigo/dark navy)
- Flutter logo (small, top)
- **Title:** "Modern Auth UI Kit" — 36px, bold, white
- **Subtitle:** "Premium Flutter Auth Screens" — 18px, light, #A5B4FC
- **Tagline row:** Material 3 · Dark Mode · Responsive
- Subtle floating particle/shape animation in background

### Audio / Motion Cues
- No audio (GIF)
- Smooth 60fps-feel animation at 15fps rendering

### Notes
- This title card sets the brand before showing product
- Keep it on screen long enough to be readable (≥2s)

---

## Scene 2 — Login Screen Walkthrough

| Property | Value |
|----------|-------|
| **Time** | 3–6s |
| **Duration** | 3 seconds |
| **Animation** | Crossfade from title card (0.3s), fields fill in sequence |

### Visual
- Login screen in light mode
- **Animation sequence:**
  1. Card slides up from bottom (0.3s)
  2. Email field text types in: "user@example.com" (0.8s)
  3. Password field text types in: "••••••••" (0.8s)
  4. "Remember Me" checkbox toggles ON (0.4s)
  5. "Sign In" button pulses gently (1s)

### Device Frame
- iPhone 15 Pro frame (silver)
- 1:1 scale within GIF dimensions

### Notes
- Show smooth field population to demonstrate UX quality
- Button pulse hints at interactivity

---

## Scene 3 — Register Screen

| Property | Value |
|----------|-------|
| **Time** | 6–9s |
| **Duration** | 3 seconds |
| **Animation** | Swipe right from login (0.4s), password strength appears |

### Visual
- Register screen in light mode
- **Animation sequence:**
  1. Screen slides in from right (0.4s)
  2. Name field: "Jane Doe" types in (0.6s)
  3. Email field: "jane@example.com" types in (0.6s)
  4. Password field: "••••••••" types in (0.6s)
  5. Password strength bar fills to 4/5 segments (0.8s)
  6. "Create Account" button highlights briefly

### Notes
- The password strength animation is a key feature moment
- Ensure strength bar transitions smoothly (segment by segment)

---

## Scene 4 — OTP Verification

| Property | Value |
|----------|-------|
| **Time** | 9–12s |
| **Duration** | 3 seconds |
| **Animation** | Slide up from register, OTP digits auto-fill sequentially |

### Visual
- OTP screen in light mode
- **Animation sequence:**
  1. Screen slides up from bottom (0.3s)
  2. First 3 OTP digits fill in one by one with a brief delay (1.5s)
  3. Fourth digit animates in with a subtle bounce (0.5s)
  4. "Verify" button activates and pulses (0.5s)

### Notes
- The auto-advance between OTP fields is the key feature
- Show each digit moving to the next field for maximum impact
- Consider a brief glow effect on the active field

---

## Scene 5 — Phone Authentication

| Property | Value |
|----------|-------|
| **Time** | 12–15s |
| **Duration** | 3 seconds |
| **Animation** | Crossfade from OTP, country picker dropdown expands |

### Visual
- Phone Auth screen in light mode
- **Animation sequence:**
  1. Screen fades in (0.3s)
  2. Country code picker dropdown expands to show flag list (0.8s)
  3. Scroll through list briefly (0.6s)
  4. Select "United States (+1)" (0.4s)
  5. Phone field: "(555) 123-4567" types in (0.6s)
  6. "Send Code" button pulses (0.3s)

### Notes
- The country code picker with search is a differentiator
- Scrolling through the flag list adds visual interest
- Flag icons add colour variety to the GIF

---

## Scene 6 — Dark Mode Toggle

| Property | Value |
|----------|-------|
| **Time** | 15–18s |
| **Duration** | 3 seconds |
| **Animation** | Phone rotates/flips, theme transitions from light to dark |

### Visual
- Login screen transitioning from light to dark mode
- **Animation sequence:**
  1. Phone does a subtle 3D flip or spin (0.5s)
  2. During the flip, theme morphs from light to dark (1s)
  3. Dark mode login screen settles into view (0.5s)
  4. Screen content subtly glows in dark mode (1s)

### Notes
- This is the most visually impressive transition
- The 3D flip can be approximated with a crossfade + scale animation
- Emphasise the OLED-black background in the final frame

---

## Scene 7 — Tablet View

| Property | Value |
|----------|-------|
| **Time** | 18–22s |
| **Duration** | 4 seconds |
| **Animation** | Phone shrinks/transforms into tablet frame |

### Visual
- Login screen on iPad Pro (responsive layout)
- **Animation sequence:**
  1. Phone frame slides left, tablet frame slides in from right (0.5s)
  2. Tablet shows same login screen with centred card layout (0.5s)
  3. Card width is constrained (~440px) with empty space on sides (2s)
  4. Gentle arrow callout: "Responsive Layout" appears and fades (0.5s)

### Notes
- The responsive max-width layout is the star here
- Use a callout/tooltip to direct attention to the constrained card
- This scene is longer because it conveys a key selling point

---

## Scene 8 — Desktop / Closing

| Property | Value |
|----------|-------|
| **Time** | 22–26s |
| **Duration** | 4 seconds |
| **Animation** | Tablet frame expands into desktop browser window |

### Visual
- Login screen in full-HD browser window
- **Animation sequence:**
  1. Tablet morphs/expands into a desktop browser window (0.5s)
  2. Browser shows full 1920×1080 viewport with centred card (1s)
  3. Floating feature badges appear around the screen (1s)
  4. Badges: "8 Screens", "20+ Widgets", "Material 3", "EN + ES" (0.5s)

### Notes
- Desktop/web support is a major differentiator
- Feature badges around the screen add information without clutter
- The browser frame context makes it clear this is web/desktop

---

## Scene 9 — Outro / Call to Action

| Property | Value |
|----------|-------|
| **Time** | 26–30s |
| **Duration** | 4 seconds |
| **Animation** | Fade to dark, CTA slides up |

### Visual
- Dark gradient background (matching title card)
- **Animation sequence:**
  1. Screen fades to dark gradient (0.5s)
  2. Flutter logo fades in (0.3s)
  3. "Modern Auth UI Kit" title fades in (0.3s)
  4. CTA button slides up: "Get it on Gumroad / CodeCanyon" (0.5s)
  5. URL text appears: "modernauthui.dev" (0.4s)
  6. Brief pulse on CTA button (1s)
  7. Fade to black (0.5s)

### Notes
- End with a clear call to action
- Brand colours (indigo) should be prominent
- The final frame should hold on the CTA for ≥1s for readability

---

## Technical Specifications

### Rendering
| Parameter | Value |
|-----------|-------|
| **Tool** | After Effects + Gifski / CleanShot / Kap |
| **Dimensions** | 720×1560px (portrait) |
| **Frame rate** | 15 FPS |
| **Colours** | Adaptive 256 (Floyd-Steinberg dithering) |
| **Optimisation** | Gifsicle —O3 |
| **Max file size** | 10 MB |
| **Loop** | Yes (infinite) |

### Fallback
- If file size exceeds 10 MB, reduce dimension to 540×1170px
- Reduce frame rate to 12 FPS as secondary optimisation
- Remove Scene 7 (Tablet) if absolutely necessary — keep all others

### Tools
- [After Effects](https://adobe.com/aftereffects) — Full control, best results
- [CleanShot](https://cleanshot.com) — Quick screen recording with frames
- [Kap](https://getkap.co) — Free open-source screen recorder
- [Gifski](https://gif.ski) — High-quality GIF encoder
- [Gifsicle](https://www.lcdf.org/gifsicle/) — GIF optimisation
- [ScreenToGif](https://www.screentogif.com) — Windows GIF editor
