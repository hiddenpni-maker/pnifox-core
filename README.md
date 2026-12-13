# pnifox-core

**A standalone, pure-Go censorship-circumvention core built around Native Cloudflare WARP MASQUE (HTTP/3 + STUN & automatic HTTP/2 fallback), RFC 1928 SOCKS5 UDP ASSOCIATE, DPI Auto-Pilot, and a 3-Lane Smart Router.**

[![License: AGPL v3](https://img.shields.io/badge/License-AGPL%20v3-blue.svg)](./LICENSE)

[English](#features) | [راهنمای فارسی](#راهنمای-فارسی)

---

## Features

- **Native Go MASQUE Engine (`--native-masque=true`):** Zero external runtime dependencies. Connects over **HTTP/3 (QUIC) + RFC 5389 STUN preamble** and automatically demotes to **HTTP/2 TCP + TLS Record Split** on networks that block or throttle UDP.
- **Full SOCKS5 TCP + UDP ASSOCIATE (RFC 1928):** Supports Telegram Voice/Video Chats and WebRTC UDP traffic while intelligently blocking `UDP/443` (QUIC) when Clean Exit is active so browsers and AI services never leak WARP IPs.
- **3-Lane Smart Router:**
  - **Lane 1 (`DIRECT_IR`):** Bypasses `.ir` and local/private LAN traffic directly at full speed (`--bypass-iran=true`).
  - **Lane 2 (`CLEAN_EXIT`):** Routes geo-sanctioned & AI services (ChatGPT, Gemini, Claude, dev/finance) through clean foreign-IP upstreams (`--clean-exit-socks`, `--strict-clean-socks`) with fail-closed protection.
  - **Lane 3 (`FAST_TUNNEL`):** High-bandwidth streaming, downloads, and general web over Native MASQUE.
- **ISP DPI Auto-Pilot (`--autopilot=true`):** 3-second startup probe that adapts TLS ClientHello Record Splitting and pre-freeze rotation automatically.
- **Local Control API (`--control-bind`):** Authenticated localhost HTTP API (`/status`, `/override`) for GUI clients and live exit health monitoring.
- **Cross-Platform Single Binary:** Windows (`amd64`), Linux (`amd64`, `arm64`), macOS (`amd64`, `arm64`), Android/Termux (`arm64`, `armv7`).

## Quick Start

### Linux / macOS / Android (Termux)
```bash
curl -fsSL https://raw.githubusercontent.com/hiddenpni-maker/pnifox-core/main/scripts/pnifox-core.sh -o pnifox-core.sh
chmod +x pnifox-core.sh
./pnifox-core.sh install
```

Run with Native MASQUE + Auto-Pilot:
```bash
pnifox-core --mode proxy --native-masque=true --masque-transport auto --autopilot=true --bind 127.0.0.1:10820
```

### Windows
Download `pnifox-core-windows-amd64.zip` from [Releases](https://github.com/hiddenpni-maker/pnifox-core/releases) and double-click `run-pnifox-core.bat`, or run in PowerShell:
```powershell
.\pnifox-core.exe --mode proxy --native-masque=true --masque-transport auto --autopilot=true --bind 127.0.0.1:10820
```

### Build from Source (Go 1.24+)
```bash
git clone https://github.com/hiddenpni-maker/pnifox-core.git
cd pnifox-core
go test ./...
go build -trimpath -ldflags="-s -w" -o pnifox-core ./cmd/pnifox-core
```

## Key CLI Flags

| Flag | Default | Description |
| :--- | :--- | :--- |
| `--mode` | `proxy` | `proxy`, `autopilot`, `register`, `scan`, `check`, `why`, `masque-test` |
| `--bind` | `127.0.0.1:10820` | Local SOCKS5 listen address (TCP + UDP ASSOCIATE) |
| `--http-bind` | `""` | Optional local HTTP/CONNECT proxy address (e.g. `127.0.0.1:10821`) |
| `--native-masque` | `false` | Enable built-in Go MASQUE (H3+STUN / H2) engine |
| `--masque-transport` | `auto` | `auto` (H3 with automatic H2 fallback), `h3`, or `h2` |
| `--stun-preamble` | `true` | Send RFC 5389 STUN preamble before QUIC Initial packets |
| `--autopilot` | `false` | Run 3-second ISP DPI probe before starting |
| `--bypass-iran` | `true` | Bypass `.ir` and private LAN traffic directly |
| `--clean-exit-socks` | `""` | Comma-separated clean foreign-IP upstreams (SOCKS5/HTTP) |
| `--strict-clean-socks` | `""` | Dedicated clean exit for geo-strict AI/raw-IP traffic (fail-closed) |
| `--global-clean-exit` | `false` | Route all non-Iran traffic through clean foreign-IP exit |
| `--control-bind` | `""` | Authenticated local HTTP control API (`127.0.0.1:10830`) |
| `--version` | `false` | Print version and exit |

## License & Attribution

`pnifox-core` is licensed under **AGPL-3.0-only**. See [`LICENSE`](./LICENSE), [`NOTICE`](./NOTICE), and [`TRADEMARK.md`](./TRADEMARK.md).  
Third-party GUI clients and services integrating `pnifox-core` must preserve `LICENSE` and `NOTICE`, credit **PNIFOX Core**, and follow AGPL-3.0 source-disclosure rules.

---

## راهنمای فارسی

**`pnifox-core`** هسته مستقل و متن‌باز پروژه **PNIFOX** نوشته‌شده با زبان **Go** است که بدون نیاز به وابستگی خارجی، تونل بومی **Cloudflare WARP MASQUE (HTTP/3 + STUN با سوییچ خودکار به HTTP/2)**، **پشتیبانی کامل از UDP (`SOCKS5 UDP ASSOCIATE`) برای تماس صوتی و ویس چت تلگرام**، **Auto-Pilot ضد DPI** و **روتر هوشمند ۳-مسیره** را در قالب یک باینری سبک ارائه می‌دهد.

### اجرای سریع در لینوکس، مک و اندروید (Termux)
```bash
curl -fsSL https://raw.githubusercontent.com/hiddenpni-maker/pnifox-core/main/scripts/pnifox-core.sh -o pnifox-core.sh
chmod +x pnifox-core.sh
./pnifox-core.sh install

pnifox-core --mode proxy --native-masque=true --masque-transport auto --autopilot=true --bind 127.0.0.1:10820
```

### اجرای سریع در ویندوز
فایل `pnifox-core-windows-amd64.zip` را از بخش **Releases** دانلود کنید، از حالت فشرده خارج کنید و روی `run-pnifox-core.bat` دوبار کلیک کنید. سپس پراکسی **SOCKS5** روی `127.0.0.1:10820` در دسترس است.

### لایسنس و استفاده در پروژه‌های دیگر
این هسته تحت لایسنس **AGPL-3.0** منتشر شده است. استفاده از آن در کلاینت‌های گرافیکی، اسکریپت‌ها و پروژه‌های متن‌باز با **حفظ فایل‌های `LICENSE` و `NOTICE`** و **ذکر نام PNIFOX Core** کاملاً آزاد است (برای جزئیات برند و نام تجاری، [`TRADEMARK.md`](./TRADEMARK.md) را ببینید).
