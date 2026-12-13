<div align="center">

<a href="https://github.com/hiddenpni-maker/pnifox-core/releases/latest">
  <img src=".github/assets/core-hero.svg" alt="pnifox-core — Pure-Go Anti-Censorship Engine v1.0.1" width="100%" />
</a>

<br/><br/>

<p>
  <a href="https://github.com/hiddenpni-maker/pnifox-core/releases/latest"><img src="https://img.shields.io/github/v/release/hiddenpni-maker/pnifox-core?style=for-the-badge&amp;color=10b981&amp;label=Release" alt="Latest Release" /></a>
  <a href="https://github.com/hiddenpni-maker/pnifox-core/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/hiddenpni-maker/pnifox-core/release.yml?style=for-the-badge&amp;label=Build" alt="Build Status" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/Go-1.26-00ADD8?style=for-the-badge&amp;logo=go&amp;logoColor=white" alt="Go 1.26" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-AGPL%20v3-3B82F6?style=for-the-badge" alt="AGPL-3.0" /></a>
  <a href="https://github.com/hiddenpni-maker/pni-vpn"><img src="https://img.shields.io/badge/GUI_Client-pnifox_v3.0-FF6B2B?style=for-the-badge" alt="pnifox Client" /></a>
  <a href="https://t.me/otaqe_pni"><img src="https://img.shields.io/badge/Telegram-%40otaqe__pni-26A5E4?style=for-the-badge&amp;logo=telegram&amp;logoColor=white" alt="Telegram" /></a>
</p>

<p>
  <a href="#architecture"><strong>🏗️ Architecture &amp; 3-Lane Router</strong></a> •
  <a href="#features-v101"><strong>⚡ Features (v1.0.1)</strong></a> •
  <a href="#downloads"><strong>⬇️ 10 Binary Targets</strong></a> •
  <a href="#cli-flags"><strong>⌨️ CLI Reference</strong></a> •
  <a href="#راهنمای-فارسی"><strong>🇮🇷 راهنمای فارسی</strong></a>
</p>

</div>

<p align="center">
  <img src=".github/assets/core-divider.svg" width="100%" alt="" />
</p>

<a name="architecture"></a>

## 🏗️ 3-Lane Smart Router &amp; Fallback Architecture

<div align="center">
  <img src=".github/assets/router-topology.svg" alt="pnifox-core 3-Lane Smart Router &amp; 3-Layer Fallback Pipeline" width="100%" />
</div>

<p align="center">
  <strong>Zero-server, single-binary censorship circumvention engine</strong> built around pure Go (<code>gVisor</code> TUN + <code>quic-go</code> MASQUE H3/STUN + embedded <code>psiphon-tunnel-core</code>), powering <a href="https://github.com/hiddenpni-maker/pni-vpn"><strong>pnifox (<code>pni-vpn</code>)</strong></a> and usable standalone on desktops, servers, Android/Termux, and OpenWrt routers.
</p>

<p align="center">
  <img src=".github/assets/core-divider.svg" width="100%" alt="" />
</p>

<a name="features-v101"></a>

## ⚡ Key Features (`v1.0.1`)

- **Native Go Layer-3 TUN Mode (`--tun`):** Pure-Go `gVisor` netstack + Wintun (Windows, bundled `wintun.dll`) / `/dev/net/tun` (Linux). Captures all system TCP &amp; UDP traffic (games, Discord voice, Telegram, browsers) with clean TCP half-close drain &amp; loopback/TUN-subnet UDP protection (`v1.0.1`), automatic TLS SNI / HTTP Host sniffing, physical NIC binding (`IP_UNICAST_IF` / `SO_BINDTODEVICE`), and clean route restoration on `Ctrl+C`.
- **Native Go MASQUE Engine (`--native-masque=true`):** Zero external runtime dependencies. Connects over **HTTP/3 (QUIC) + RFC 5389 STUN preamble** with **Persistent Gateway Cache (`--gateway-cache`)** for sub-second reconnects (~0.45s–1.0s) and automatic 4-second fast-failover across ISPs.
- **Embedded Clean Foreign-IP Exit (`--foreign-ip`, `--country DE`):** Built-in `psiphon-tunnel-core` chained over Native MASQUE H3+STUN — unlocks ChatGPT, Gemini, Claude, and geo-sanctioned services with selectable country exit (`DE`, `NL`, `US`, `GB`, etc.) and **zero external binaries**.
- **3-Layer Anti-Censorship Resilience:**
  1. **Layer 1:** Native MASQUE HTTP/3 + STUN preamble + Gateway Cache.
  2. **Layer 2:** Native MASQUE HTTP/2 TCP + TLS ClientHello Fragmentation fallback.
  3. **Layer 3 (`--psiphon-fallback=true`):** Automatic Direct Psiphon CDN-Fronting fallback if an ISP blocks Cloudflare MASQUE edges.
- **3-Lane Smart Router + Full SOCKS5 UDP ASSOCIATE (`RFC 1928`):**
  - **Lane 1 (`DIRECT_IR`):** Bypasses `.ir` and local/private LAN traffic directly at full ISP speed (`--bypass-iran=true`).
  - **Lane 2 (`CLEAN_EXIT`):** Routes geo-sanctioned &amp; AI services through the clean foreign-IP exit (`--foreign-ip`, `--global-clean-exit`, or external `--clean-exit-socks`).
  - **Lane 3 (`FAST_TUNNEL`):** High-bandwidth streaming, downloads, DNS, and UDP gaming/voice over Native MASQUE.
- **Interactive CLI &amp; Zero-Admin Windows System Proxy (`--mode interactive`, `--system-proxy`):** Guided menu supporting both zero-admin System Proxy and full-system Admin TUN Mode, cleanly restoring OS settings on `Ctrl+C`.
- **Native MASQUE-in-MASQUE (`--mim`) &amp; DPI Auto-Pilot (`--autopilot=true`):** Optional double-hop `H3-over-H3` tunnel plus a 3-second startup DPI probe that adapts TLS Record Splitting and pre-freeze rotation automatically.

<p align="center">
  <img src=".github/assets/core-divider.svg" width="100%" alt="" />
</p>

<a name="downloads"></a>

## ⬇️ Cross-Platform Releases (10 Targets)

<div align="center">
  <img src=".github/assets/platforms-grid.svg" alt="Supported OS and Architectures" width="100%" />
</div>

<br/>

| Platform | Architecture | Release Archive | Direct Download |
| :--- | :--- | :--- | :--- |
| **Windows** | `amd64` (includes `wintun.dll`) | `pnifox-core-windows-amd64.zip` | [**⬇️ Download ZIP**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-windows-amd64.zip) |
| **Linux** | `amd64` (x86_64) | `pnifox-core-linux-amd64.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-linux-amd64.tar.gz) |
| **Linux** | `arm64` (aarch64) | `pnifox-core-linux-arm64.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-linux-arm64.tar.gz) |
| **Linux** | `armv7` | `pnifox-core-linux-armv7.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-linux-armv7.tar.gz) |
| **macOS** | `arm64` (Apple Silicon) | `pnifox-core-darwin-arm64.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-darwin-arm64.tar.gz) |
| **macOS** | `amd64` (Intel) | `pnifox-core-darwin-amd64.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-darwin-amd64.tar.gz) |
| **Android** | `arm64` (Termux / App) | `pnifox-core-android-arm64.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-android-arm64.tar.gz) |
| **Android** | `armv7` | `pnifox-core-android-armv7.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-android-armv7.tar.gz) |
| **OpenWrt** | `mipsle` (Little Endian) | `pnifox-core-openwrt-mipsle.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-openwrt-mipsle.tar.gz) |
| **OpenWrt** | `mips` (Big Endian) | `pnifox-core-openwrt-mips.tar.gz` | [**⬇️ Download tar.gz**](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-openwrt-mips.tar.gz) |

> 🔐 **SHA-256 Checksums:** [`SHA256SUMS.txt`](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/SHA256SUMS.txt)

---

## 🚀 Quick Start

### Interactive Mode (Recommended — Windows / Linux / macOS)
```bash
pnifox-core --mode interactive
```

### Windows
Download [`pnifox-core-windows-amd64.zip`](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-windows-amd64.zip) and extract it:
- **Full-System TUN Mode (Games, Discord, Telegram, All Apps):** Right-click `run-pnifox-core-tun.bat` → **Run as administrator** (official `wintun.dll` is included).
- **Zero-Admin Browser/System Proxy:** Run `.\pnifox-core.exe --mode interactive` and choose Option 1, 2, or 3.

### Linux / macOS / Android (Termux)
```bash
curl -fsSL https://raw.githubusercontent.com/hiddenpni-maker/pnifox-core/main/scripts/pnifox-core.sh -o pnifox-core.sh
chmod +x pnifox-core.sh
./pnifox-core.sh install

# Interactive menu (or add --tun with sudo on Linux)
pnifox-core --mode interactive
```

### Build from Source (Go 1.26)
```bash
git clone https://github.com/hiddenpni-maker/pnifox-core.git
cd pnifox-core
GOTOOLCHAIN=go1.26.0 go test -tags PSIPHON_DISABLE_QUIC ./...
GOTOOLCHAIN=go1.26.0 go build -tags PSIPHON_DISABLE_QUIC -trimpath -ldflags="-s -w" -o pnifox-core ./cmd/pnifox-core
```

---

<a name="cli-flags"></a>

## ⌨️ Key CLI Flags

<details open>
<summary><strong>Click to toggle CLI reference</strong></summary>

| Flag | Default | Description |
| :--- | :--- | :--- |
| `--mode` | `proxy` | `interactive`, `proxy`, `autopilot`, `register`, `scan`, `check`, `why`, `masque-test` |
| `--tun` | `false` | Enable native Go Layer-3 TUN Mode (all system TCP+UDP; requires Admin/root) |
| `--tun-name` | `pnifox-tun0` | Virtual TUN adapter name |
| `--tun-mtu` | `1400` | Virtual TUN interface MTU |
| `--bind` | `127.0.0.1:10820` | Local SOCKS5 listen address (TCP + UDP ASSOCIATE) |
| `--http-bind` | `""` | Optional local HTTP/CONNECT proxy address (e.g. `127.0.0.1:10821`) |
| `--system-proxy` | `false` | Auto-enable OS System Proxy (Windows, no Admin required) and restore on exit |
| `--native-masque` | `false` | Enable built-in Go MASQUE (H3+STUN / H2) engine |
| `--foreign-ip` | `false` | Enable embedded Psiphon clean foreign-IP exit over MASQUE |
| `--country` | `""` | Preferred foreign-IP country code (e.g. `DE`, `NL`, `US`, `GB`) |
| `--global-clean-exit` | `false` | Route all non-Iran traffic through clean foreign-IP exit |
| `--gateway-cache` | `pnifox-gateway-cache.json` | Persistent 7-day cache for sub-second MASQUE reconnects |
| `--psiphon-fallback` | `true` | Layer-3 direct Psiphon CDN-fronting fallback if all MASQUE edges are blocked |
| `--mim` | `false` | Enable native Go MASQUE-in-MASQUE (H3-over-H3) double-hop |
| `--autopilot` | `false` | Run 3-second ISP DPI probe before starting |
| `--bypass-iran` | `true` | Bypass `.ir` and private LAN traffic directly |
| `--control-bind` | `""` | Authenticated local HTTP control API (`127.0.0.1:10830`) |
| `--version` | `false` | Print version and exit |

</details>

---

## 📄 License &amp; Attribution

`pnifox-core` is licensed under **AGPL-3.0-only**. See [`LICENSE`](./LICENSE), [`NOTICE`](./NOTICE), and [`TRADEMARK.md`](./TRADEMARK.md).  
Third-party GUI clients and services integrating `pnifox-core` must preserve `LICENSE` and `NOTICE`, credit **PNIFOX Core**, and follow AGPL-3.0 source-disclosure rules.

<p align="center">
  <img src=".github/assets/core-divider.svg" width="100%" alt="" />
</p>

## 🇮🇷 راهنمای فارسی (`v1.0.1`)

**`pnifox-core v1.0.1`** هستهٔ مستقل، بدون نیاز به سرور و متن‌باز پروژهٔ [**PNIFOX**](https://github.com/hiddenpni-maker/pni-vpn) نوشته‌شده با زبان **Go 1.26** است که در قالب یک باینری سبک، **TUN Mode بومی** (`gVisor` + `WinTUN` / `Linux TUN` با بستن تمیز نیمه‌بسته TCP و حذف لوپ UDP روی ساب‌نت TUN)، تونل بومی **Cloudflare WARP MASQUE (HTTP/3 + STUN و کش گیت‌وی زیر ۱ ثانیه)**، **خروجی آی‌پی تمیز خارجی با Psiphon داخلی (برای ChatGPT، Gemini و سایت‌های تحریمی با انتخاب کشور)**، **پروکسی خودکار ویندوز بدون نیاز به ادمین**، **Auto-Pilot ضد DPI**، **SOCKS5 UDP** و **روتر هوشمند ۳-مسیره (بایپس بدون لوپ ایران)** را یکجا ارائه می‌دهد.

### اجرای سریع در ویندوز (پیشنهادی)
فایل [`pnifox-core-windows-amd64.zip`](https://github.com/hiddenpni-maker/pnifox-core/releases/latest/download/pnifox-core-windows-amd64.zip) را از بخش **Releases** دانلود و اکسترکت کنید (فایل رسمی `wintun.dll` داخل زیپ موجود است):
- **حالت کل سیستم (TUN Mode برای بازی، دیسکورد، تلگرام و همه برنامه‌ها):** روی `run-pnifox-core-tun.bat` راست‌کلیک کنید و **Run as administrator** بزنید.
- **حالت منوی تعاملی (System Proxy بدون نیاز به ادمین یا TUN Mode):** در PowerShell بزنید:
```powershell
.\pnifox-core.exe --mode interactive
```
با زدن `Ctrl+C` تمام روت‌ها و تنظیمات پروکسی ویندوز به‌صورت خودکار به حالت اول برمی‌گردند.

### اجرای سریع در لینوکس، مک و اندروید (Termux)
```bash
curl -fsSL https://raw.githubusercontent.com/hiddenpni-maker/pnifox-core/main/scripts/pnifox-core.sh -o pnifox-core.sh
chmod +x pnifox-core.sh
./pnifox-core.sh install

pnifox-core --mode interactive
```

### لایسنس و استفاده در پروژه‌های دیگر
این هسته تحت لایسنس **AGPL-3.0** منتشر شده است. استفاده از آن در کلاینت‌های گرافیکی، روترهای OpenWrt، اسکریپت‌ها و پروژه‌های متن‌باز با **حفظ فایل‌های `LICENSE` و `NOTICE`** و **ذکر نام PNIFOX Core** کاملاً آزاد است (برای جزئیات برند و نام تجاری، [`TRADEMARK.md`](./TRADEMARK.md) را ببینید).

<div align="center">
  <a href="https://github.com/hiddenpni-maker/pni-vpn">
    <img src=".github/assets/core-footer.svg" alt="pnifox-core Footer" width="100%" />
  </a>
</div>
