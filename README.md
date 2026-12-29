<p align="center">
  <img src="https://gavinschneestudio.org/images/video2live/logo.png" alt="Video2LivePhoto app icon" width="96" height="96">
</p>

<h1 align="center">Video2LivePhoto</h1>

<p align="center">
  <strong>Convert MOV, MP4, and M4V videos into real Apple Live Photos on Mac — 100% offline, zero network permissions.</strong>
</p>

<p align="center">
  <a href="README.md"><strong>English</strong></a> ·
  <a href="README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <a href="https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12"><strong>Buy on the Mac App Store (US$0.99 once)</strong></a> ·
  <a href="https://gavinschneestudio.org/products/video2live.html"><strong>Product Website</strong></a> ·
  <a href="https://gavinschneestudio.org/privacy.html#video2livephoto">Privacy Policy</a> ·
  <a href="https://gavinschneestudio.org/contact.html">Support</a> ·
  <a href="https://github.com/GavinHarbus/Video2Live/issues">Report an Issue</a>
</p>

<p align="center">
  <a href="https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12"><img src="https://img.shields.io/badge/Mac_App_Store-US%240.99_once-493696?style=for-the-badge&logo=apple" alt="Mac App Store US$0.99 one-time purchase"></a>
  <img src="https://img.shields.io/badge/macOS-14.0%2B-black?style=for-the-badge&logo=apple" alt="macOS 14.0 or later">
  <img src="https://img.shields.io/badge/Languages-7_Built--in-20694f?style=for-the-badge" alt="7 built-in languages">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="MIT License"></a>
  <a href="https://github.com/GavinHarbus/Video2Live/stargazers"><img src="https://img.shields.io/github/stars/GavinHarbus/Video2Live?style=for-the-badge&logo=github" alt="GitHub Stars"></a>
</p>

<p align="center">
  <code>macOS 14.0+ (Sonoma &amp; later)</code> ·
  <code>Native Swift &amp; SwiftUI</code> ·
  <code>Zero Third-Party Dependencies</code> ·
  <code>Apple Silicon &amp; Intel</code> ·
  <code>7 Languages</code> ·
  <code>MIT License</code>
</p>

<p align="center">
  <img src="https://gavinschneestudio.org/images/video2live/workspace-hero.png" alt="Video2LivePhoto on macOS showing live video preview, aspect ratio framing buttons (Original, 9:16, 3:4, 1:1), sound toggle, 20-frame thumbnail timeline for clip and cover selection, and the Convert to Live Photo button" width="100%">
</p>

---

## Demo

https://github.com/user-attachments/assets/b5496849-04d7-4657-bd52-f016626d8bed

> Drop a video → pick a 3-second clip and exact cover frame → crop & toggle sound → click **Convert to Live Photo** → saved straight into Apple Photos (or exported as a validated HEIC + MOV pair).

---

## Why Video2LivePhoto?

Turning a regular video clip into a real Apple Live Photo for an iPhone Lock Screen wallpaper, family archive, or social post shouldn't mean uploading private footage to sketchy online converters, losing audio, or fighting fragile Shortcuts scripts.

**Video2LivePhoto** is a lightweight, native macOS app built purely with **Swift, SwiftUI, AVFoundation, ImageIO, CoreMedia, and Photos** — with **zero third-party dependencies** and **zero network permissions**.

- **Support development on the [Mac App Store](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12)** (**US$0.99 one-time purchase**, no subscriptions, no in-app purchases) for an Apple-signed, notarized build with automatic updates.
- **Or audit & build from source** anytime right here under the [MIT license](LICENSE).

| Capability | Video2LivePhoto | Online Converters | Shortcuts / CLI Scripts |
| --- | --- | --- | --- |
| **100% offline, zero cloud upload** | **Yes (OS-enforced sandbox)** | No (uploads private video) | Yes |
| **Interactive 3s clip & custom cover picker** | **Yes (20-frame timeline + live preview)** | Basic or fixed | Manual timestamps |
| **Visual framing (Original / 9:16 / 4:3·3:4 / 1:1)** | **Yes (drag preview to crop)** | Often watermarked | Manual filter flags |
| **Audio control** | **Keep AAC audio or mute** | Often stripped | Script-dependent |
| **Post-export metadata validation** | **Yes (`LivePhotoValidator`)** | No | No |
| **Output targets** | **Apple Photos (Add-Only) + HEIC/MOV folder** | Manual download | Extra setup |
| **Pricing & auditability** | **US$0.99 once · MIT open source** | Ads / limits / subscriptions | Free, high setup effort |

---

## Key Features

| Feature | How Video2LivePhoto Does It |
| --- | --- |
| **Clip & Custom Cover Timeline** | Scrub a 20-frame thumbnail strip to select any clip up to **3.0 seconds** and pinpoint any exact **cover frame** inside the clip, with live in-app preview before saving. |
| **Aspect Ratio Framing & Drag-to-Crop** | Keep **Original** proportions or crop to **9:16** (iPhone wallpapers & vertical feeds), direction-aware **4:3 / 3:4**, or **1:1**. Drag directly on the preview to position, double-click to recenter, or nudge with arrow keys. |
| **Audio Preserved or Muted** | Keeps original audio encoded to **AAC** (96 kbps mono / 160 kbps stereo) by default, or toggles **Muted** for silent Live Photos. Preview and final MOV always stay in sync. |
| **Direct Photos Import or Paired Export** | Save straight to **Apple Photos** with Add-Only permission (cannot read your library), or choose **Export Pair to Folder…** from the overflow menu for collision-safe matching **HEIC + MOV** files. |
| **Automatic Output Validation** | `LivePhotoValidator` reads both generated files back before saving to verify non-empty files, matching Apple UUID identifiers, H.264 video track, clip duration, and timed `still-image-time` metadata. |
| **Broad macOS Format Support** | Accepts videos that macOS `AVFoundation` can decode — including **MOV, MP4, and M4V** with H.264, HEVC (H.265), or ProRes — and writes a Photos-compatible HEIC + H.264/AAC MOV pair. |
| **7 Native UI Languages** | Localized for **English, Simplified Chinese, Traditional Chinese, Japanese, Korean, German, and French** with full VoiceOver accessibility support. |
| **Native & Lightweight** | Pure Swift + SwiftUI for **Apple Silicon and Intel** Macs running **macOS 14.0 (Sonoma) or later** — no Electron, no bundled Chromium, zero third-party packages. |

---

## Install

### Recommended: Mac App Store (Current v1.2)

[**Buy Video2LivePhoto on the Mac App Store**](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12) — **US$0.99, one-time purchase.**

- All features included — no subscription, no in-app purchases, no account.
- Signed and notarized by Apple with automatic updates.
- Prices vary by region; see your local App Store ([China Storefront / 中国区 App Store](https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12)).

> **Requirements:** macOS 14.0 (Sonoma) or later · Apple Silicon & Intel Macs supported.

### Build from Source (MIT, Free)

No App Store purchase is required to audit or build the latest source yourself:

```bash
git clone https://github.com/GavinHarbus/Video2Live.git
cd Video2Live
open Video2Live.xcodeproj
```

1. In Xcode, select the **Video2Live** target → **Signing & Capabilities** → choose your own Apple development **Team** (required for Photos library access).
2. Press **`⌘R`** to build and run, or run the full unit & media-pipeline test suite from Terminal:

```bash
xcodebuild -project Video2Live.xcodeproj -scheme Video2Live -destination 'platform=macOS' test
```

To package your own drag-to-Applications DMG:

```bash
./scripts/build-dmg.sh
```

### Earlier Release: v1.0.0 GitHub DMG

The archived [**v1.0.0 DMG release**](https://github.com/GavinHarbus/Video2Live/releases/tag/v1.0.0) remains downloadable at no charge. It is an earlier initial build without newer framing, validation, and 7-language localization updates — use the [Mac App Store](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12) or build `main` from source for **v1.2**.

---

## Verifiable OS-Level Offline Privacy

Video2LivePhoto has no backend, no analytics SDK, no telemetry, and no crash reporter. Its macOS App Sandbox declares **no network entitlement whatsoever** — the operating system kernel prevents outbound network connections. You can audit [`Video2Live/Video2Live.entitlements`](Video2Live/Video2Live.entitlements) directly:

```xml
<dict>
	<key>com.apple.security.app-sandbox</key>
	<true/>
	<key>com.apple.security.files.user-selected.read-write</key>
	<true/>
	<key>com.apple.security.personal-information.photos-library</key>
	<true/>
</dict>
```

- **Photos Library (Add Only)**: Paired with `NSPhotoLibraryAddUsageDescription` — saves generated Live Photos without reading your existing Photos library.
- **User-Selected File Access**: Reads only the video you explicitly drop or pick, and writes paired HEIC + MOV files only to an export folder you explicitly select.
- Read the full [Video2LivePhoto Privacy Policy](https://gavinschneestudio.org/privacy.html#video2livephoto).

---

## Usage & Keyboard Shortcuts

1. **Load a video** — drag and drop a MOV, MP4, or M4V video onto the window, or press **`⌘O`** / click **Choose File**.
2. **Frame & audio** — choose **Original**, **9:16**, **4:3 / 3:4**, or **1:1**, drag the preview to reposition the crop (double-click to recenter, arrow keys to nudge), and toggle **Sound** / **Muted**.
3. **Select clip & cover frame** — use the **Clip** tab *(for videos longer than 3 seconds)* to choose up to 3 seconds, and the **Cover** tab to scrub to any exact cover frame. Click the Live Photo button (or press and hold the preview in Original framing) to preview.
4. **Convert** — click **Convert to Live Photo** to import straight into Apple Photos, or click the **`⋯`** overflow menu → **Export Pair to Folder…** to save matching `.heic` + `.mov` files to Finder.

| Shortcut | Action |
| --- | --- |
| `⌘O` | Open video file |
| `Esc` | Cancel current analysis or conversion |
| `⌘0` | Bring back main Video2LivePhoto window |
| `←` `→` `↑` `↓` | Nudge crop position along active crop axis |
| Double-click preview | Recenter crop position |

---

## How Apple Live Photo Metadata Works

A genuine Apple Live Photo is a paired **HEIC still image** + **H.264/AAC QuickTime MOV** linked by matching metadata:

| Step | Implementation |
| --- | --- |
| **Analyze** | `VideoAnalyzer` reads duration, orientation-corrected natural size (`preferredTransform`), and audio tracks via `AVURLAsset` |
| **Compose** | `VideoCompositionBuilder` & `VideoFraming` apply identical aspect ratio crop geometry to preview, cover frame, and video export |
| **Extract Cover & Write HEIC** | `HEICWriter` captures the exact user-selected cover frame via `AVAssetImageGenerator` (zero tolerance) and embeds the shared UUID in `kCGImagePropertyMakerAppleDictionary` (key `"17"`) |
| **Write MOV** | `MOVWriter` encodes H.264 High Profile video + optional AAC audio with `com.apple.quicktime.content.identifier` and a boxed timed metadata track (`com.apple.quicktime.still-image-time`) aligned to the cover frame |
| **Validate** | `LivePhotoValidator` reads both files back to verify matching UUIDs, H.264 codec, duration tolerance (`≤ 0.1s`), and `still-image-time` accuracy (`≤ 1/15s`) |
| **Save** | `PhotosImporter` imports via `PHAssetCreationRequest`, or `LivePhotoExporter` writes collision-safe HEIC + MOV files to Finder |

---

## Project Structure

```text
Video2Live/
├── Video2LiveApp.swift               # App entry point, commands & About window
├── Video2Live.entitlements           # Zero-network App Sandbox entitlements
├── Localizable.xcstrings             # 7-language String Catalog (en, zh-Hans, zh-Hant, ja, ko, de, fr)
├── Models/
│   ├── ConversionState.swift         # Conversion workflow state machine
│   ├── VideoProject.swift            # Observable project & timeline state
│   └── VideoFraming.swift            # Shared crop geometry and output sizing
├── Views/
│   ├── ContentView.swift             # Root editor, preview & crop gestures
│   ├── DropZoneView.swift            # Drag-and-drop + file picker
│   ├── VideoPreviewView.swift        # AVPlayerView wrapper
│   ├── TimelineScrubberView.swift    # 20-frame thumbnail strip (Clip & Cover modes)
│   ├── FramingControlsView.swift     # Aspect ratio, recenter & audio controls
│   ├── ConvertButton.swift           # Convert CTA, progress & folder export menu
│   └── AboutView.swift               # App info, privacy highlights & website links
├── Services/
│   ├── VideoAnalyzer.swift           # AVFoundation asset inspection
│   ├── VideoCompositionBuilder.swift # Shared preview & export video composition
│   ├── HEICWriter.swift              # Exact keyframe extraction + MakerApple HEIC writer
│   ├── MOVWriter.swift               # H.264/AAC encoding + QuickTime Live Photo metadata
│   ├── LivePhotoValidator.swift      # Post-generation HEIC + MOV verification
│   ├── LivePhotoGenerator.swift      # Async pipeline orchestrator
│   ├── LivePhotoExporter.swift       # Collision-safe HEIC + MOV folder exporter
│   └── PhotosImporter.swift          # Add-Only PhotoKit import
└── Utilities/
    ├── MetadataConstants.swift       # Apple Live Photo metadata key constants
    └── Errors.swift                  # Localized error types
Video2LiveTests/                      # Unit, localization & media-pipeline tests
```

---

## FAQ & Troubleshooting

- **Does Video2LivePhoto work offline?** Yes — 100% offline with zero network permissions declared in the macOS App Sandbox.
- **Which video formats are supported?** Any video format macOS `AVFoundation` can decode (such as MOV, MP4, and M4V with H.264, HEVC, or ProRes). For unsupported containers like MKV or WebM, remux or transcode to H.264/HEVC MP4 or MOV first.
- **"Photos library access was denied"** → Open **System Settings → Privacy & Security → Photos** and enable Video2LivePhoto — or click **Export Instead** to save the paired HEIC + MOV files to Finder without Photos access.
- **App is "damaged" / unsigned warning (older GitHub DMG)** → Right-click `Video2Live.app` → **Open** → confirm, or run `xattr -cr /Applications/Video2Live.app`. Or get the Apple-signed build on the [Mac App Store](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12).

Still stuck? [Open a GitHub issue](https://github.com/GavinHarbus/Video2Live/issues) or reach out via [Gavin Schnee Studio Support](https://gavinschneestudio.org/contact.html).

---

## More Native Apps from Gavin Schnee Studio

If Video2LivePhoto saved you time, please consider **starring this repo** or supporting ongoing indie macOS development on the [**Mac App Store**](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12).

Explore more privacy-first tools at [**gavinschneestudio.org**](https://gavinschneestudio.org):

- [**BlurReel**](https://gavinschneestudio.org/products/blurreel.html) ([GitHub](https://github.com/GavinHarbus/BlurReel)) — Offline macOS 4K 10-bit HDR automatic face & object blur tracking with zero network permissions.
- [**FrameKit**](https://gavinschneestudio.org/products/framekit.html) — Free Mac tool to resize windows and capture exact-pixel PNG screenshots.
- [**NyxAstra**](https://gavinschneestudio.org/products/nyxastra.html) — Local-first GPT-Image studio with reusable prompt templates.

---

## License

[MIT](LICENSE) © 2026 [Gavin Schnee Studio](https://gavinschneestudio.org)
