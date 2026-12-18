# Tenketsu One

**A personal AI assistant for Windows, macOS and Linux that can actually use your computer.** It chats, and it can also work inside your apps, your Chrome, your files and the web for you, while asking first before anything risky.

Made by **[Tenketsu Systems](https://dattebayostorm-jpg.github.io/about.html)**, an AI lab in Hyderabad, India, founded by 13-year-old **K Udith**.

🌐 **Website and step-by-step guide: [dattebayostorm-jpg.github.io](https://dattebayostorm-jpg.github.io/)**

## Install (Windows 10 / 11)

Open **PowerShell** and paste:

```powershell
irm https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/install.ps1 | iex
```

- No admin rights needed. It installs Python 3.12 for your user if you don't have it.
- The download is about 360 MB. Its SHA-256 is checked before anything is installed.
- It installs to `%LOCALAPPDATA%\Tenketsu\JARVIS` and adds a **Tenketsu One** shortcut to your Desktop.
- It opens in your browser at `http://localhost:18765`.

## Install (macOS 12 or newer: Apple Silicon or Intel)

Open **Terminal** and paste:

```bash
curl -fsSL https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/install-mac.sh | bash
```

- Needs Python 3.10+. If you don't have it, the installer opens python.org for you (or uses Homebrew if you have it). It never asks for your password.
- It installs to `~/Library/Application Support/Tenketsu One` and adds **Tenketsu One** to your Applications (Launchpad and Spotlight find it).
- The first time, macOS asks you to allow **Accessibility** (to click and type for you) and **Screen Recording** (to see your screen). Only you can click Allow: System Settings → Privacy & Security.
- Shortcuts are translated for you: when it presses Ctrl+C on Windows, it presses ⌘C on a Mac.

## Install (Linux: Ubuntu, Debian, Mint, Fedora, Arch, openSUSE)

Open a terminal and paste:

```bash
curl -fsSL https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/install.sh | bash
```

- It installs the desktop tools it needs with your package manager (your password is typed in your own terminal, never seen by Tenketsu One).
- It installs to `~/.local/share/tenketsu/jarvis`, adds **Tenketsu One** to your app menu and a `tenketsu` command.
- Best on an X11 session. On Wayland, chat, voice, browser and files work, but clicking inside other apps is limited.

## Android app (optional)

Talk to Tenketsu One from your phone, by voice or text. It can also do things on the phone itself: alarms, timers, reminders, calls and messages (it drafts them and you tap send), directions, music, the flashlight.

1. On your phone, download **[TenketsuOne-Android-2.2.apk](https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/TenketsuOne-Android-2.2.apk)** and open it. Android will ask you to allow installing from your browser.
2. On your PC, tell Tenketsu One **"phone remote on"**. It shows an address and an 8-character code.
3. Type both into the app. That's it: the phone remembers the PC.

Android 7.0 or newer. This is a test build that isn't on the Play Store yet, so Play Protect may warn about an unknown app. The wake word is "Hey JARVIS". It's off by default, runs fully on the phone, and you can turn it on in the app's settings.

## What it can do

- **Chat**, with web search, deep research, documents, images and code.
- **Use your desktop apps**, e.g. *"open calculator and work out 25 times 4"*. It reads the app's real buttons (Windows UI Automation, macOS Accessibility, Linux AT-SPI) and clicks them. Tasks it has done before replay instantly.
- **Work in your Chrome**, through its extension (load the `browser_ext` folder inside the install folder's `app` folder with **Load unpacked** in `chrome://extensions`). It searches, fills in forms and reads pages in your logged-in tabs.
- **Remember you**: your preferences, projects and people. Say *"what do you know about me"* to see what it knows, all stored on your PC.
- **Notice things**: deadlines, late nights, long stretches without a break. It *suggests*; it doesn't act on its own.
- **Measure itself**: say *"how are you improving"* for its weekly scoreboard.

## Brains (API keys)

To chat and to let it use apps, the browser and files, add **two free keys** (about 2 minutes). Without a key it falls back to a shared free AI, which is slow and, as of 18 December 2026, often not answering. Tenketsu One also reminds you in its first reply:

1. **NVIDIA** (main brain): <https://build.nvidia.com> → *Get API Key*.
2. **Google Gemini** (eyes, so it can see your screen): <https://aistudio.google.com/apikey> → *Create API key*.
3. Open `http://localhost:18765/v2/` → **Settings → Brains → Add key** for each.

Keys stay on your computer. Groq, OpenRouter and others work the same way.

## Safety

- **Risky actions always ask you first**: sending, posting, deleting, buying, signing in.
- It never types passwords or payment details.
- Press **Esc** or the **Stop** button to stop the desktop agent at any time.
- Unattended background goals can't touch your screen unless you tick the box for that goal.
- Everything it learns about you stays in files on your PC.

## Honest limits

This is an early release. It can misclick, misread a page, or give a wrong answer. Check important things. Long multi-step tasks are its weakest area. macOS and Linux are newer than Windows: they pass our automated tests on real machines, but have had less everyday use. With the free brain it can chat but can't use tools.

## Uninstall

- **Windows:** delete the `%LOCALAPPDATA%\Tenketsu` folder and the Tenketsu One shortcuts.
- **macOS:** delete `~/Library/Application Support/Tenketsu One` and `~/Applications/Tenketsu One.app`.
- **Linux:** delete `~/.local/share/tenketsu`, `~/.local/bin/tenketsu`, `~/.local/bin/jarvis` and `~/.local/share/applications/tenketsu-jarvis.desktop`.

Your data also lives in the `.jarvis` folder in your home folder.

---

© 2026 Tenketsu One. Free to download and use. All rights reserved: please don't redistribute or copy the code.
Includes open models and libraries under their own licenses (for example Kokoro-82M for offline voice, Apache-2.0).
