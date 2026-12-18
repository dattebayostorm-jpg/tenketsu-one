# Tenketsu One installer
#
#   irm https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/install.ps1 | iex
#
#   irm <your-link>/install.ps1 | iex
#
# What it does (no admin needed):
#   1. finds Python 3.10+ (installs Python 3.12 for this user with winget if missing)
#   2. downloads the Tenketsu One release zip and checks its SHA-256
#   3. installs Tenketsu One into %LOCALAPPDATA%\Tenketsu\JARVIS (an update keeps your settings and data)
#   4. creates a private Python environment and installs the 7 core packages
#   5. adds "Tenketsu One" shortcuts to the Desktop and Start Menu, then starts it
# Works with no API keys (free built-in brains). Keys you add later stay on your PC.
#
# Optional settings (set before running):
#   $env:JARVIS_ZIP_URL     release zip URL or a local path   $env:JARVIS_HOME      install folder
#   $env:JARVIS_PORT        port (default 18765)              $env:JARVIS_NO_START  "1" = don't start after install
#   $env:JARVIS_WITH_OLLAMA "1" = also install Ollama (for the offline Naruto model)
#   $env:JARVIS_NO_SHORTCUTS "1" = don't create Desktop / Start Menu shortcuts (testing)

function Install-Jarvis {
    $ErrorActionPreference = "Stop"
    $ProgressPreference = "SilentlyContinue"          # Invoke-WebRequest is 10x slower with the progress bar
    $DefaultZip = "https://github.com/dattebayostorm-jpg/tenketsu-one/releases/latest/download/tenketsu-one.zip"
    $Zip     = if ($env:JARVIS_ZIP_URL) { $env:JARVIS_ZIP_URL } else { $DefaultZip }
    $Root    = if ($env:JARVIS_HOME) { $env:JARVIS_HOME } else { Join-Path $env:LOCALAPPDATA "Tenketsu\JARVIS" }
    $Port    = if ($env:JARVIS_PORT) { $env:JARVIS_PORT } else { "18765" }
    $App     = Join-Path $Root "app"
    $Venv    = Join-Path $Root ".venv"

    function Say($t, $c = "Gray") { Write-Host "  $t" -ForegroundColor $c }
    Write-Host ""
    Write-Host "  T E N K E T S U   O N E   installer" -ForegroundColor Cyan
    Write-Host ""

    if ($env:OS -ne "Windows_NT") { Say "Tenketsu One needs Windows 10 or 11." Red; return }
    if ($Zip -like "*OWNER/REPO*") { Say "This installer has no download link yet (set `$env:JARVIS_ZIP_URL)." Red; return }

    # ---- 1. Python 3.10+ -------------------------------------------------------------------------------
    function Find-Python {
        $cands = @()
        foreach ($c in @("py -3", "python", "python3")) { $cands += $c }
        foreach ($v in @("313", "312", "311", "310")) {
            $p = Join-Path $env:LOCALAPPDATA "Programs\Python\Python$v\python.exe"
            if (Test-Path $p) { $cands += "`"$p`"" }
        }
        foreach ($c in $cands) {
            try {
                $out = cmd /c "$c -c `"import sys;print('%d.%d' % sys.version_info[:2])`"" 2>$null
                if ($LASTEXITCODE -eq 0 -and $out -match '^3\.(\d+)$' -and [int]$Matches[1] -ge 10) { return $c }
            } catch {}
        }
        return $null
    }
    Say "[1/5] Checking Python..."
    $py = Find-Python
    if (-not $py) {
        if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
            Say "Python 3.10+ is needed. Install it from https://www.python.org/downloads/ and run this again." Red; return
        }
        Say "Installing Python 3.12 for your user (one time, about 1 minute)..." Yellow
        winget install -e --id Python.Python.3.12 --scope user --silent --accept-package-agreements --accept-source-agreements | Out-Null
        $py = Find-Python
        if (-not $py) { Say "Python install didn't finish. Close this window, open a new one and run the command again." Red; return }
    }
    Say "Python found: $py" DarkGray

    # ---- 2. Download + verify ------------------------------------------------------------------------
    Say "[2/5] Downloading Tenketsu One (about 360 MB)..."
    $tmp = Join-Path $env:TEMP ("jarvis-install-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
    New-Item -ItemType Directory -Force $tmp | Out-Null
    $zipFile = Join-Path $tmp "jarvis.zip"
    if (Test-Path $Zip) { Copy-Item $Zip $zipFile } else { Invoke-WebRequest -UseBasicParsing $Zip -OutFile $zipFile }
    $expected = $env:JARVIS_ZIP_SHA256
    if (-not $expected) {
        try {
            $shaSrc = "$Zip.sha256"
            if (-not (Test-Path $shaSrc)) {                # GitHub serves it as bytes: save it, then read it as text
                $shaFile = Join-Path $tmp "zip.sha256"
                Invoke-WebRequest -UseBasicParsing $shaSrc -OutFile $shaFile
                $shaSrc = $shaFile
            }
            $shaTxt = Get-Content $shaSrc -Raw
            $expected = ($shaTxt -split '\s+')[0]
        } catch { $expected = $null }
    }
    $actual = (Get-FileHash $zipFile -Algorithm SHA256).Hash.ToLower()
    if ($expected) {
        if ($actual -ne $expected.ToLower()) { Say "Download check FAILED (file was changed or damaged). Nothing was installed." Red; return }
        Say "Download verified (SHA-256 OK)" DarkGray
    } else { Say "No checksum published - skipped verification" Yellow }

    # ---- 3. Install / update (settings and data are never overwritten) ---------------------------------
    Say "[3/5] Installing to $Root ..."
    Expand-Archive $zipFile -DestinationPath $tmp -Force
    $src = Join-Path $tmp "jarvis"
    New-Item -ItemType Directory -Force $App | Out-Null
    # /E copies the new app files; files that exist only on this PC (keys, memory, tasks...) are left alone
    robocopy $src $App /E /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { Say "Copying files failed (robocopy code $LASTEXITCODE)." Red; return }
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue

    # ---- 4. Private Python environment ------------------------------------------------------------------
    Say "[4/5] Setting up Tenketsu One's Python packages (first time: 1-3 minutes)..."
    $venvPy = Join-Path $Venv "Scripts\python.exe"
    # 2>nul inside cmd: Microsoft Store Python prints a harmless "environment location may have moved" warning,
    # and with ErrorActionPreference=Stop PowerShell treated that stderr line as fatal (found in the 27 Nov test)
    if (-not (Test-Path $venvPy)) { cmd /c "$py -m venv `"$Venv`" 2>nul" | Out-Null }
    if (-not (Test-Path $venvPy)) { Say "Couldn't create the Python environment." Red; return }
    & $venvPy -m pip install --upgrade pip --quiet --disable-pip-version-check 2>$null | Out-Null
    & $venvPy -m pip install -r (Join-Path $App "requirements.txt") --quiet --disable-pip-version-check
    if ($LASTEXITCODE -ne 0) { Say "Installing packages failed - check your internet and run the command again." Red; return }

    if ($env:JARVIS_WITH_OLLAMA -eq "1" -and -not (Get-Command ollama -ErrorAction SilentlyContinue)) {
        Say "Installing Ollama (for the offline Naruto model)..." Yellow
        winget install -e --id Ollama.Ollama --silent --accept-package-agreements --accept-source-agreements | Out-Null
    }

    # ---- 5. Launcher + shortcuts --------------------------------------------------------------------
    Say "[5/5] Adding shortcuts..."
    $launcher = Join-Path $Root "Tenketsu One.cmd"
    @(
        "@echo off",
        "title Tenketsu One",
        "set JARVIS_PORT=$Port",
        "cd /d `"%~dp0app`"",
        "`"%~dp0.venv\Scripts\python.exe`" -u server.py --open",
        "if errorlevel 1 pause"
    ) | Set-Content -Path $launcher -Encoding ASCII
    $ws = New-Object -ComObject WScript.Shell
    $lnkDirs = if ($env:JARVIS_NO_SHORTCUTS -eq "1") { @() } else {
        @([Environment]::GetFolderPath("Desktop"), (Join-Path ([Environment]::GetFolderPath("StartMenu")) "Programs")) }
    foreach ($dir in $lnkDirs) {
        try {
            $lnk = $ws.CreateShortcut((Join-Path $dir "Tenketsu One.lnk"))
            $lnk.TargetPath = $launcher
            $lnk.WorkingDirectory = $Root
            $lnk.Description = "Tenketsu One - your AI assistant"
            $ico = Join-Path $App "web\icons\tenketsu.ico"
            if (Test-Path $ico) { $lnk.IconLocation = $ico }
            $lnk.Save()
        } catch {}
    }

    Write-Host ""
    Say "Tenketsu One is installed." Green
    Say "Open it any time from the Tenketsu One icon on your Desktop  ->  http://localhost:$Port" Green
    Say "It works without keys. To unlock apps, browser and files, add two free keys in http://localhost:$Port/v2/ -> Settings -> Brains:" DarkGray
    Say "  NVIDIA: build.nvidia.com   |   Google Gemini: aistudio.google.com/apikey   (keys stay on this PC)" DarkGray
    Write-Host ""
    if ($env:JARVIS_NO_START -ne "1") { Start-Process -FilePath $launcher -WorkingDirectory $Root }
}
Install-Jarvis
