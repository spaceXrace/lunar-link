<p align="center">
  <img src="docs/assets/banner.jpg" alt="Lunar Link — Pointer Passthrough from webOS to Android" width="100%">
</p>

<h1 align="center">Lunar Link — Pointer Passthrough from webOS to Android</h1>

<p align="center">
  <strong>Use your LG Magic Remote natively as a mouse, scroll wheel, D-pad, and Home/Back controller on Android TV &amp; NVIDIA Shield</strong>
</p>

<p align="center">
  <a href="https://github.com/spaceXrace/lunar-link/releases/latest"><img src="https://img.shields.io/github/v/release/spaceXrace/lunar-link?style=flat-square&color=8ea4ff&label=release" alt="Latest Release"></a>
  <img src="https://img.shields.io/badge/target-ARMv7%20static%20binary%20(~4.4%20KB)-1f2430?style=flat-square" alt="Target: ARMv7 static binary">
  <img src="https://img.shields.io/badge/Android%20root-not%20required-34d399?style=flat-square" alt="No Android root required">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-34d399?style=flat-square" alt="MIT License"></a>
</p>

---

**Lunar Link** bridges the LG Magic Remote on your LG webOS TV to an Android TV or NVIDIA Shield over your local network. When you switch to your Shield's HDMI input, pointing, clicking, scrolling, D-pad navigation, Back, Home, and media keys work seamlessly inside Android TV — while volume and mute stay local on your TV.

### How It Works

Lunar Link consists of two lightweight halves:

- **Android receiver *(this repository)*:** A tiny freestanding static ARMv7 Linux binary (`lunar-link-armv7`, **~4.4 KB**) that listens on **UDP port `27183`** and opens `/dev/uhid` to create a real virtual Linux HID composite device (Mouse + Keyboard + Consumer Control) with a **600 ms safety watchdog** that releases any held button if the connection goes idle.
  - **Why a static binary instead of an APK?** Android's SELinux policy blocks normal sandboxed APKs from opening `/dev/uhid`. Running as a standalone binary via standard ADB shell (`/data/local/tmp/lunar-link -d`) requires **no root on Android**.
- **webOS sender *(integrated in [Lunar UI for webOS](https://github.com/spaceXrace/lunar-webos))*:** Captures the LG Magic Remote on the configured HDMI input, streams HID packets to Android, keeps TV volume/mute local, and syncs cursor visibility (**UDP port `27184`**) with **[Lunar Launcher](https://github.com/spaceXrace/lunar-android)**.

---

## The Lunar Ecosystem

<p align="center">
  <img src="docs/assets/lunar-ecosystem.jpg" alt="The Lunar Ecosystem" width="100%">
</p>

| Repository | Description |
|---|---|
| [Lunar UI for webOS](https://github.com/spaceXrace/lunar-webos) | Beautiful, Calm &amp; Fluid Interface for webOS. |
| [Lunar Launcher for Android](https://github.com/spaceXrace/lunar-android) | Beautiful, Calm &amp; Fluid Launcher for Android. |
| [Lunar Keyboard for Android](https://github.com/spaceXrace/lunar-keyboard) | Pointer-friendly, TV-optimized keyboard for Android. |
| **[Lunar Link](https://github.com/spaceXrace/lunar-link)** | **Pointer Passthrough from webOS to Android.** *(← you are here)* |

---

## Installation

### Recommended: Automatic Setup via Lunar UI for webOS

You don't need to install `lunar-link-armv7` manually. Open **[Lunar UI for webOS](https://github.com/spaceXrace/lunar-webos)** on your rooted LG TV and go to:

- **Settings → Lunar Link** *(or run the guided **Settings → Lunar Launcher** setup wizard)*

Lunar UI automatically downloads the latest `lunar-link-armv7` binary from this repository's [GitHub Releases](https://github.com/spaceXrace/lunar-link/releases/latest) and bootstraps it onto your Android TV / NVIDIA Shield over Wi-Fi ADB whenever needed.

### Manual / Advanced Usage

If you want to deploy or test the receiver directly over ADB:

1. Download `lunar-link-armv7` from [GitHub Releases](https://github.com/spaceXrace/lunar-link/releases/latest) (or build it from source below).
2. Push it to your Android TV / NVIDIA Shield and launch it as a background daemon:
   ```bash
   adb push lunar-link-armv7 /data/local/tmp/lunar-link
   adb shell chmod +x /data/local/tmp/lunar-link
   adb shell /data/local/tmp/lunar-link -d
   ```

The daemon listens on UDP port `27183` and automatically cleans up any stuck input after 600 ms of inactivity.

---

## Building from Source

Requires `clang` and `lld` with ARMv7 target support (`armv7a-linux-gnueabihf`):

```bash
./build.sh
```

This compiles [`src/lunar_uhid.c`](src/lunar_uhid.c) with `-nostdlib -static -Os` into `dist/lunar-link-armv7` and prints its file info and SHA-256 checksum.

---

## Credits &amp; Attribution

Part of the **Lunar** ecosystem alongside [Lunar UI for webOS](https://github.com/spaceXrace/lunar-webos), [Lunar Launcher for Android](https://github.com/spaceXrace/lunar-android), and [Lunar Keyboard for Android](https://github.com/spaceXrace/lunar-keyboard). Uses the Linux kernel `/dev/uhid` interface for virtual HID input.

---

## License

Released under the [MIT License](LICENSE).
