# FeatherOS

**FeatherOS** is a clean, user-friendly operating system built on **Debian Linux (Bookworm)** with a macOS-inspired frosted-glass translucent UI, built-in Wi-Fi and Ethernet support, Firefox ESR, VMware guest integration (`open-vm-tools-desktop`), and a custom first-boot User Setup Screen.

## Building the Bootable VMware ISO on GitHub

This repository includes a GitHub Actions workflow (`.github/workflows/build-iso.yml`) that automatically builds `FeatherOS-1.0-amd64.iso` using Debian `live-build`.

1. Go to the **Actions** tab in this GitHub repository.
2. Run **Build FeatherOS ISO** (or push any commit to `main`).
3. Once complete, download `FeatherOS-1.0-amd64.iso` from the workflow **Artifacts** (or **Releases**).
4. In VMware Workstation / Player / Fusion, create a new VM (**Debian 12.x 64-bit**), attach `FeatherOS-1.0-amd64.iso` to the CD/DVD drive, and boot.

## Building Locally (Linux with Docker)

```bash
chmod +x build.sh
sudo ./build.sh
```
