# FizOS

**FizOS** is a fast, unbreakable KDE Plasma Linux distribution built on **Fedora Kinoite (Universal Blue)** and **BlueBuild** — designed for creators, freelancers, developers, and Windows switchers.

## What's Included
- **Desktop:** KDE Plasma (Wayland, familiar taskbar & Start menu layout)
- **Bengali Ready:** Noto Sans Bengali, Lohit Bengali fonts & `ibus-m17n` input support out of the box
- **Pre-installed Apps (Flatpak):** Brave Browser, VS Code, VLC, LibreOffice, Obsidian, OBS Studio
- **Developer & Power Tools:** `git`, `neovim`, `btop`, `fastfetch`, `starship`, `distrobox`
- **Atomic & Unbreakable:** Read-only OS core with automatic updates and instant rollback

## Installation (Rebase from Fedora Kinoite / Aurora)
1. Switch to the unsigned image first to install signing keys:
   ```bash
   bootc switch ghcr.io/<your-github-username>/fizos:latest
   systemctl reboot
   ```
2. Switch to the signed image:
   ```bash
   bootc switch --enforce-container-sigpolicy ghcr.io/<your-github-username>/fizos:latest
   systemctl reboot
   ```

## Generating an Offline ISO
Using the [BlueBuild CLI](https://blue-build.org/how-to/generate-iso/):
```bash
bluebuild generate-iso --iso-name fizos.iso recipe recipes/recipe.yml
```

## First-Time GitHub Setup
1. Generate signing keys with `bluebuild generate-signing-key` (or `cosign generate-key-pair`).
2. Add the private key as a GitHub repository secret named **`SIGNING_SECRET`** and commit `cosign.pub` in the repo root.
3. Enable **Read and write permissions** under `Settings → Actions → General → Workflow permissions`.
4. Push to `main` — GitHub Actions will automatically build and publish `ghcr.io/<your-github-username>/fizos:latest`.

