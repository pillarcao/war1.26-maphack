# ⚡ WC3 Map Hack v2.0

> **hacked by @ba1jir © 2026**

A DLL injection tool that reveals the full map in Warcraft III, removing fog of war and showing all enemy units during gameplay.

---

## 📸 Screenshots

### The Injector Console
![Injector Console](ss2.png)

### In-Game (Map Revealed)
![In-Game](ss.png)

---

## 🎯 Features

- **Full Map Visibility** — See the entire map without fog restrictions
- **Unit Visibility** — All enemy units become visible on the minimap
- **Online & LAN Support** — Fully tested and works perfectly on **GameRanger**, Radmin VPN, and local LAN games.
- **Cross-Architecture Support** — Works with both 32-bit and 64-bit systems
- **Auto-Detection** — Automatically finds the running `war3.exe` process
- **Color-Coded Output** — Beautiful console UI with status indicators
- **Portable** — Works from any directory, no hardcoded paths

## 📋 Requirements

- **Warcraft III** (v1.24b or compatible)
- **Windows OS** (tested on Windows 10/11)
- **Administrator privileges** (required for DLL injection)
- **MinGW/g++** (only needed if compiling from source)

## 🚀 Usage

### Step 1: Launch Warcraft III
Start the game and enter a match.

### Step 2: Run map.exe (as Administrator)
```cmd
cd /d "YOUR_WARCRAFT_FOLDER"
map.exe
```

### Expected Output
```
  ╔══════════════════════════════════════════════╗
  ║     █▀▄▀█ █▀█ █▀█   █ █ █▀█ █▀▀ █▄▀       ║
  ║     █ ▀ █ █▀█ █▀▀   █▀█ █▀█ █▄▄ █ █       ║
  ║          ⚡ WC3 Map Hack v2.0 ⚡             ║
  ║        hacked by @ba1jir  ©2026             ║
  ╚══════════════════════════════════════════════╝

  [+] war3.exe found (PID: 12345)
  [+] Process handle acquired
  [+] fog_dll5.dll located
  [*] Injecting payload into war3.exe...
  [+] Payload injected!
  [+] Patches applied: OK patches=7 (fog+units)
```

## 🔨 Building from Source

```cmd
build
```
Or manually:
```cmd
g++ -o map.exe map.cpp -static -lkernel32 -lshell32
```

## 📁 Project Files

| File | Description |
|------|-------------|
| `map.cpp` | Main injector source code |
| `map.exe` | Compiled injector executable |
| `fog_dll5.dll` | Map hack DLL payload |
| `build.bat` | One-click build script |
| `fog_status.txt` | Runtime patch status output |

## ⚙️ How It Works

1. **Process Detection** — Scans running processes for `war3.exe`
2. **Architecture Detection** — Detects if cross-arch injection is needed (64-bit → 32-bit)
3. **PE Export Resolution** — Reads target's `kernel32.dll` export table to find `LoadLibraryA`
4. **DLL Injection** — Injects `fog_dll5.dll` via `CreateRemoteThread`
5. **Patching** — The DLL patches fog-related memory addresses in `game.dll`

## ⚠️ Disclaimer

This tool is for **educational purposes only**. Use at your own risk. The author is not responsible for any consequences of using this tool.

---

## ☕ Support

If you found this tool useful, consider buying me a coffee!

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/baljir)

**@ba1jir / 2026**
