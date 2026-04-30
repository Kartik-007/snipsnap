# snipsnap

A macOS menu-bar screen recorder that keeps your content **readable after it lands on a phone**.

## The problem

Recording your 34" ultrawide or MacBook screen with QuickTime and dropping it into an Instagram Reel / TikTok / YouTube Short looks terrible — the content gets compressed to 1080 wide and the text becomes too small to read.

Existing tools (Screen Studio, Tella, Loom) either polish the recording *after* capture or let you reframe post-hoc. None tell you **what region of your screen to capture in the first place** so the final pixels are native and crisp.

snipsnap draws a live on-screen guide sized for phone readability, then records exactly that region.

## v1 scope

**In:**
- Menu-bar app (SwiftUI `MenuBarExtra`, macOS 14+)
- Layout presets:
  - `Full 9:16` → 1080×1920 output
  - `Top half 9:8` → 1080×960 output (for half-and-half reels)
  - `PiP bubble` → 540×960 output (small overlay clip)
- Transparent, draggable, resizable overlay window on screen
- Aspect-ratio-locked to the chosen preset
- **Free-drag + window-snap**: hold a modifier key to snap the overlay to the window under the cursor
- Live HUD: "Body text of NNpx on screen → renders at MMpx in output" with color-coded readability
- "Snap to readable max" button: resizes overlay to largest readable region given current native text size
- Record via `ScreenCaptureKit.SCStreamConfiguration.sourceRect` at native resolution
- Audio: system audio always on; microphone optional
- Output: `.mp4` at target resolution to `~/Desktop/snipsnap-[timestamp].mp4`
- Countdown before recording starts (3-2-1)

**Out (parked for v0.2+):**
- Facecam compositing (user will composite in CapCut / Descript / etc.)
- Cursor smoothing, click rings, auto-zoom on clicks (Screen Studio territory)
- Trim / multi-clip / audio editing
- Export directly to social platforms

## Readability math

Target minimum body text size in output: **28px at 1080 output width** ([TryMyPost 2026](https://www.trymypost.com/blog/instagram-reels-safe-zones-text-placement-2026)).

Given a source region of width `W` captured from your screen, the scaling factor applied when rendering into 1080-wide output is `s = 1080 / W`. Source text of height `h` renders as `h × s` in the output.

**Readability constraint:** `h × (1080 / W) ≥ 28` → **`W ≤ 38.57 × h`**

So if native text on your screen is 20px tall, the widest capture region that keeps body text readable is ~770px. The tool uses this rule to size the overlay.

## Stack

- Swift 6 + SwiftUI + AppKit interop where needed (`NSWindow` for overlay)
- `ScreenCaptureKit` — region capture, `SCContentFilter` + `sourceRect`
- `AVFoundation` — `AVAssetWriter` for `.mp4` output
- Project scaffolding: `xcodegen` from `project.yml`

## Build

```bash
xcodegen            # regenerate snipsnap.xcodeproj from project.yml
open snipsnap.xcodeproj
# or:
xcodebuild -project snipsnap.xcodeproj -scheme snipsnap -configuration Debug
```
