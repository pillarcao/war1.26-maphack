# ⚡ WC3 Map Hack v2.0

> **hacked by @ba1jir © 2026**

Warcraft III тоглоомын газрын зургийг бүрэн ил харуулдаг DLL injection хэрэгсэл. Fog of war арилгаж, дайсны бүх unit-үүдийг харуулна.

---

## 📸 Зургууд

### Консол Хэрэгсэл
![Injector Console](ss2.png)

### Тоглоом Дотор (Газрын зураг ил)
![In-Game](ss.png)

---

## 🎯 Боломжууд

- **Бүрэн Газрын Зураг** — Газрын зургийг манангүйгээр бүрэн харах
- **Unit Харах** — Дайсны бүх unit-үүдийг minimap дээр харах
- **Онлайн & LAN Дэмжлэг** — **GameRanger**, Radmin VPN болон дотоод сүлжээгээр (LAN) тоглоход бүрэн ажиллана.
- **Cross-Architecture Дэмжлэг** — 32-bit болон 64-bit систем дээр ажиллана
- **Автомат Илрүүлэлт** — Ажиллаж буй `war3.exe` процессыг автоматаар олох
- **Өнгөт Output** — Үзэсгэлэнтэй консол интерфэйс
- **Portable** — Ямар ч фолдероос ажиллана

## 📋 Шаардлага

- **Warcraft III** (v1.24b буюу нийцтэй хувилбар)
- **Windows OS** (Windows 10/11 дээр туршсан)
- **Администратор эрх** (DLL injection хийхэд шаардлагатай)
- **MinGW/g++** (зөвхөн эх кодоос компайл хийх бол)

## 🚀 Хэрхэн ажиллуулах

### Алхам 1: Warcraft III нээх
Тоглоомыг нээж, тоглоом руу орно.

### Алхам 2: map.exe ажиллуулах (Администратор эрхтэй)
```cmd
cd /d "WARCRAFT_ФОЛДЕР"
map.exe
```

### Гаралтын жишээ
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

## 🔨 Эх кодоос компайл хийх

```cmd
build
```
Эсвэл гараар:
```cmd
g++ -o map.exe map.cpp -static -lkernel32 -lshell32
```

## 📁 Төслийн Файлууд

| Файл | Тайлбар |
|------|---------|
| `map.cpp` | Үндсэн injector-ийн эх код |
| `map.exe` | Компайл хийгдсэн injector програм |
| `fog_dll5.dll` | Map hack DLL payload |
| `build.bat` | Нэг товшилтоор компайл хийх скрипт |
| `fog_status.txt` | Ажиллагааны patch статус |

## ⚙️ Хэрхэн ажилладаг

1. **Процесс Илрүүлэх** — Ажиллаж буй процессуудаас `war3.exe`-г хайна
2. **Architecture Илрүүлэх** — 64-bit → 32-bit cross-arch injection хэрэгтэй эсэхийг шалгана
3. **PE Export Resolution** — Target-ийн `kernel32.dll` export table-ээс `LoadLibraryA`-г олно
4. **DLL Injection** — `CreateRemoteThread` ашиглан `fog_dll5.dll`-г тарина
5. **Patch Хийх** — DLL нь `game.dll` доторх fog-тэй холбоотой хаягуудыг патч хийнэ

## ⚠️ Анхааруулга

Энэ хэрэгсэл нь зөвхөн **сургалтын зорилгоор** хийгдсэн. Ашиглахдаа өөрийн хариуцлагаар ашиглана уу.

---

## ☕ Дэмжлэг

Энэ хэрэгсэл танд хэрэгтэй байсан бол кофе авч өгөөрэй!

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/baljir)

**@ba1jir / 2026**
