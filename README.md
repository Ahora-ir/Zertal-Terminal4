
<p align="center">
  <img src="assets/aosow.jpg" width="220" alt="ZERTAL TERMINAL V4 - Lion and Sun">
</p>

<h1 align="center">⚡ ZERTAL TERMINAL V4</h1>

<p align="center">
  <strong>V4.0.3 GOLD EDITION</strong> · Custom Terminal Environment for Termux
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-4.0.3-yellow?style=flat-square" alt="Version 4.0.3">
  <img src="https://img.shields.io/badge/release-2026-yellow?style=flat-square" alt="Release 2026">
  <img src="https://img.shields.io/badge/platform-Termux-yellow?style=flat-square" alt="Termux">
  <img src="https://img.shields.io/badge/shell-Fish-yellow?style=flat-square" alt="Fish">
  <img src="https://img.shields.io/badge/installer-Bash-yellow?style=flat-square" alt="Bash">
  <img src="https://img.shields.io/badge/matrix-Red-red?style=flat-square" alt="Red Matrix">
  <img src="https://img.shields.io/badge/theme-Gold-yellow?style=flat-square" alt="Gold Theme">
</p>

<p align="center">
  <a href="https://github.com/Ahora-ir/Zertal-Terminal4">GitHub Repository</a>
  ·
  <a href="https://github.com/Ahora-ir/Zertal-Terminal4/issues">Report an Issue</a>
</p>

---

## About

**ZERTAL TERMINAL V4** is a customized terminal environment for Android, built for Termux and powered by Fish shell.

Version 4 introduces a gold-themed terminal identity, a red Matrix startup animation, a custom lion and sun logo, device information, battery and storage indicators, and a redesigned terminal prompt.

The interface combines gold, white, and gray elements on a dark terminal background.

![ZERTAL TERMINAL V4 Screenshot](assets/IMG_20261219_180210_652.jpg)

## Features

- Fish shell as the interactive shell.
- Red Matrix startup animation.
- Gold Edition terminal theme.
- Custom lion and sun logo rendered with Chafa.
- Side-by-side logo and system information panel.
- Device and Android system information.
- Battery and storage percentage indicators.
- Gold progress bars and visual separators.
- Custom ZERTAL terminal prompt.
- Live clock and current directory display.
- Bash installer for configuration files and automatic startup setup.
- Existing Bash configuration is backed up before modification.
- Installer does not install or download packages.

## Installation

> [!IMPORTANT]
> Run the following steps in order inside Termux. Install the required packages first. The installer copies the configuration files and configures automatic startup; it does not install packages.

---

```bash 
termux-setup-storage
```


### 01 · Install prerequisites

```bash
pkg update
pkg install git fish chafa coreutils gawk
```

### 02 · Clone the repository

```bash
git clone https://github.com/Ahora-ir/Zertal-Terminal4.git
```

### 03 · Enter the project directory

```bash
cd Zertal-Terminal4
```

### 04 · Run the installer

```bash
bash ZertalV4.sh
```

The installer checks the required project files, copies the Fish configuration and logo, validates the Fish source, backs up the existing `.bashrc`, and configures automatic startup.

Close and reopen Termux to start ZERTAL TERMINAL V4.

## Project structure

```text
Zertal-Terminal4/
├── assets/
│   ├── aosow.jpg
│   └── IMG_20261219_180210_652.jpg
├── ZertalV4.sh
├── Zertalv4.fish
└── README.md
```

## Installation paths

| Item | Destination |
|---|---|
| Fish configuration | `~/.config/fish/Zertalv4.fish` |
| Logo image | `~/.config/fish/assets/logo-v4.jpg` |
| Saved username | `~/.config/fish/zertal_name` |
| Bash backup | `~/.bashrc.backup.*` |

## Notes

> [!TIP]
> Keep `assets/aosow.jpg` in the repository. The installer expects this exact file path and filename.

> [!WARNING]
> Do not rename `ZertalV4.sh`, `Zertalv4.fish`, or `assets/aosow.jpg` unless you also update the related references.

> [!CAUTION]
> The installer adds a managed V4 startup block to `~/.bashrc`. It creates a timestamped backup before changing the file.

- The installer does not install or download packages.
- Existing unrelated Bash configuration lines are preserved.
- The installer replaces only a previous managed V4 startup block.
- Fish and Chafa should be installed before launching the environment.
- CMatrix is not required; the Matrix animation is implemented in Fish.
- Telegram is not required to run this project.

## Disable auto-start

To remove the ZERTAL TERMINAL V4 auto-start block:

```bash
sed -i '/^# >>> ZERTAL TERMINAL V4 AUTO START >>>$/,/^# <<< ZERTAL TERMINAL V4 AUTO START <<<$/{d;}' ~/.bashrc
```

This disables automatic startup. It does not uninstall Fish or delete the ZERTAL configuration files.

## Project language composition

The repository contains one Bash installer and one Fish configuration source file.

```mermaid
pie showData
    title Source files by language
    "Bash" : 50
    "Fish" : 50
```

> [!NOTE]
> The chart represents the count of the two main source files (one Bash file and one Fish file). It is not a measurement of source-code lines or GitHub Linguist statistics.

## Project information

| Field | Details |
|---|---|
| Project | ZERTAL TERMINAL |
| Version | V4.0.3 |
| Release year | 2026 |
| Platform | Termux / Android |
| Main shell | Fish |
| Installer | Bash |
| Matrix theme | Red |
| Terminal theme | Gold |
| Logo | Lion and Sun |
| Developer | AHURA |

---

<p align="center">
  <strong>AHURA · ZERTAL</strong><br>
  <sub>You see the name, not the story.</sub>
</p>
