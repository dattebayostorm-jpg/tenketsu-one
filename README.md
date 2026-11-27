# Tenketsu One

**A personal AI assistant for Windows that can actually use your computer.** It chats, and it can also work inside your apps, your Chrome, your files and the web for you, while asking first before anything risky.

🌐 **Website and step-by-step guide: [tenketsusystems.gt.tc](https://tenketsusystems.gt.tc)**

## Install (Windows 10 / 11)

Open **PowerShell** and paste:

```powershell
irm https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/install.ps1 | iex
```

- No admin rights needed. It installs Python 3.12 for your user if you don't have it.
- The download is about 360 MB. Its SHA-256 is checked before anything is installed.
- It installs to `%LOCALAPPDATA%\Tenketsu\JARVIS` and adds a **Tenketsu One** shortcut to your Desktop.
- It opens in your browser at `http://localhost:18765`.

## Android app (optional)

Talk to Tenketsu One from your phone, by voice or text. It can also do things on the phone itself: alarms, timers, reminders, calls and messages (it drafts them and you tap send), directions, music, the flashlight.

1. On your phone, download **[TenketsuOne-Android-2.2.apk](https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/TenketsuOne-Android-2.2.apk)** and open it. Android will ask you to allow installing from your browser.
2. On your PC, tell Tenketsu One **"phone remote on"**. It shows an address and an 8-character code.
3. Type both into the app. That's it: the phone remembers the PC.

Android 7.0 or newer. This is a test build that isn't on the Play Store yet, so Play Protect may warn about an unknown app. The wake word is "Hey JARVIS". It's off by default, runs fully on the phone, and you can turn it on in the app's settings.

## What it can do

- **Chat**, with web search, deep research, documents, images and code.
- **Use your desktop apps**, e.g. *"open calculator and work out 25 times 4"*. It reads the app's real buttons from Windows and clicks them. Tasks it has done before replay instantly.
- **Work in your Chrome**, through its extension (load the folder `%LOCALAPPDATA%\Tenketsu\JARVIS\app\browser_ext` with **Load unpacked** in `chrome://extensions`). It searches, fills in forms and reads pages in your logged-in tabs.
- **Remember you**: your preferences, projects and people. Say *"what do you know about me"* to see what it knows, all stored on your PC.
- **Notice things**: deadlines, late nights, long stretches without a break. It *suggests*; it doesn't act on its own.
- **Measure itself**: say *"how are you improving"* for its weekly scoreboard.

## Brains (API keys)

It works **without any keys**, on a free brain for chat only. To let it use apps, the browser and files, add **two free keys**. Tenketsu One also reminds you in its first reply:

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

This is an early release. It can misclick, misread a page, or give a wrong answer. Check important things. Long multi-step tasks are its weakest area. With the free brain it can chat but can't use tools.

## Uninstall

Delete the `%LOCALAPPDATA%\Tenketsu` folder and the Tenketsu One shortcuts. Your data lives in that folder and in `%USERPROFILE%\.jarvis`.

---

© 2026 Tenketsu One. Free to download and use. All rights reserved: please don't redistribute or copy the code.
Includes open models and libraries under their own licenses (for example Kokoro-82M for offline voice, Apache-2.0).
