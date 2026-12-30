<div align="center">

<!-- <img src="extension/chrome/icons/icon128.png" alt="Download Gateway logo" width="88" /> -->

<img src="assets/social-preview-1280x640.png" alt="Download Gateway preview" />

# Download Gateway

**Your browser finds the file. Your server handles the download.**

A self-hosted download manager built on aria2, with a real-time web dashboard, WireGuard integration, and browser extensions for Chrome and Firefox that connect your browser to your own server.

[![Chrome Web Store](https://img.shields.io/badge/Chrome_Web_Store-Install_extension-4285F4?logo=googlechrome&logoColor=white)](https://chromewebstore.google.com/detail/download-gateway/jcannfkjncbbcaobogieccppnahpjlcf)
[![Firefox Add-ons](https://img.shields.io/badge/Firefox_Add--ons-View_extension-FF7139?logo=firefoxbrowser&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/download-gateway/)
[![CI](https://github.com/priyaranjankumar/DownloadGateway/actions/workflows/ci.yml/badge.svg)](https://github.com/priyaranjankumar/DownloadGateway/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-22c55e.svg)](LICENSE)
[![Issues](https://img.shields.io/github/issues/priyaranjankumar/DownloadGateway)](https://github.com/priyaranjankumar/DownloadGateway/issues)

<p>
<a href="https://buymeacoffee.com/priyaranjankumar">
<img alt="Buy Me a Coffee" src="https://img.shields.io/badge/Buy_Me_a_Coffee-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=black" />
</a>
</p>

[Quick start](#quick-start) · [Browser extensions](#browser-extensions) · [Features](#features) · [Architecture](#architecture) · [Configuration](#configuration) · [Contribute](#contributing)

</div>

## What is Download Gateway?

Download Gateway brings download management into your homelab. Queue a URL, magnet link or torrent, then let your Linux server download it to the directory you choose. Monitor activity, manage the queue, and configure optional VPN routing from one dashboard.

The companion extensions for Chrome and Firefox can send links and selected page media directly to your Gateway, or optionally intercept browser downloads that match your rules.

> **Self-hosted by design:** the extension is a client for your own Download Gateway instance. Install the server first; the extension is not a standalone downloader or a hosted download service.

## Quick start

### Proxmox VE (recommended)

Run this installer from the **Proxmox host shell**. Review the [installer source](proxmox/ct/downloadgateway.sh) before running it.

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/priyaranjankumar/DownloadGateway/master/proxmox/ct/downloadgateway.sh)"
```

The default installation creates an unprivileged Ubuntu 24.04 LXC with 2 vCPUs, 2 GB RAM, 8 GB storage and TUN passthrough for WireGuard. Adjust resources and attach storage for your downloads as needed.

[Full Proxmox deployment guide](docs/proxmox-deployment.md) (bind mounts, overrides, VPN, backup and restore).

### Debian / Ubuntu server

```bash
git clone https://github.com/priyaranjankumar/DownloadGateway.git /opt/download-gateway-src
cd /opt/download-gateway-src
sudo bash deploy/scripts/install.sh
```

The installer configures the backend, frontend, aria2, systemd services and application configuration. Use a dedicated Linux host or container.

**Already installed?** Run `update` inside your Gateway container or server. The updater is designed to back up the database, preserve existing configuration, rebuild the application and restart services. Back up your data before updating.

## Browser extensions

[![Install from Chrome Web Store](https://img.shields.io/badge/Install_from_Chrome_Web_Store-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white)](https://chromewebstore.google.com/detail/download-gateway/jcannfkjncbbcaobogieccppnahpjlcf)
[![Firefox Add-ons](https://img.shields.io/badge/Firefox_Add--ons-FF7139?style=for-the-badge&logo=firefoxbrowser&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/download-gateway/)

**Connect in three steps:**

1. In the Gateway web UI, open **Settings → Browser Extension & API Tokens** and create a revocable API token.
2. Install the extension and open its Settings. Enter your Gateway URL (e.g. `https://downloads.example.com`) and API token.
3. Click **Test Connection**, then **Save Settings**. Queue your first download.

| Browser feature | What it does |
| :--- | :--- |
| Send downloads | Queue links, magnets and torrent files from your browser. |
| Scan Page | Find links, media and magnets on the active tab, filter results and queue selected items. |
| Auto-interception | Choose file extensions, minimum size and website rules. The extension is designed to keep the original browser download if the Gateway rejects it or cannot be reached. |
| Scheduling | Schedule a one-time download directly from the popup. |
| Status & notifications | Optional live badge, VPN status, in-page nudges and desktop notifications. |
| Optional forwarding | Forward HTTP headers and cookies when needed for authorized downloads. Grant cookie permissions deliberately. |

The extension requires access to your Gateway URL; website access for nudges and cookie access are separate permissions. See the [Privacy Policy](PRIVACY.md) for details, including how connection settings and the API token are stored by Chrome Sync or Firefox Sync when enabled. Use HTTPS when connecting across untrusted networks.

<details>
<summary><strong>Load extensions for local development</strong></summary>

**Chrome**
1. Open `chrome://extensions` and enable Developer mode.
2. Choose **Load unpacked** and select the [`extension/chrome/`](extension/chrome/) directory (no build step required).

**Firefox (142 or newer)**
1. Open `about:debugging` and choose **This Firefox**.
2. Select **Load Temporary Add-on** and open [`extension/firefox/manifest.json`](extension/firefox/manifest.json).
3. The temporary add-on remains installed until Firefox restarts or you remove it. See Mozilla's [temporary installation guide](https://extensionworkshop.com/documentation/develop/temporary-installation-in-firefox/).

Use **Open in tab** if your OS file picker closes the popup.

</details>

## Features

| Area | Highlights |
| :--- | :--- |
| **Downloads** | HTTP(S), FTP, SFTP, BitTorrent and magnet links with aria2; batch URLs, torrent uploads, per-task controls and checksum verification. |
| **Queue management** | Pause, resume, remove and move downloads individually or in bulk; file selection, history and one-time scheduling. |
| **VPN & monitoring** | WireGuard profiles, connect/disconnect controls, IP and DNS checks, configurable kill switch and pause-on-drop behavior. |
| **Storage & automation** | Multi-root file browser, routing rules, watch folders, RSS/Atom feeds, archive extraction and configurable disk-space guards. |
| **Media & integrations** | Plex/Jellyfin library refreshes, webhooks and notifications for Discord, Slack, ntfy, Telegram or your own endpoint. |
| **Dashboard** | Live WebSocket telemetry, system resource monitoring, logs, PWA support, themes, keyboard shortcuts and command palette. |

<details>
<summary><strong>Advanced download options and limits</strong></summary>

- Per-task custom filenames, HTTP headers, checksums, connection limits and download/upload speed caps.
- Batch up to 100 URLs with optional duplicate skipping and per-item results.
- Torrent uploads: 5 MiB soft warning, 10 MiB hard cap.
- Bulk pause/resume/remove/move and clear completed, failed or stopped downloads.
- One-time scheduling (local input normalized to UTC), dispatch-time disk checks and configurable day/night bandwidth caps.

</details>

## Architecture

```mermaid
flowchart TD
    WEB["Web dashboard / PWA"] -->|REST and WebSocket| API["FastAPI"]
    EXT["Chrome / Firefox extensions"] -->|REST / API token| API
    API <-->|Settings, schedules and history| DB[("SQLite")]
    API <-->|JSON-RPC / events| ARIA["aria2"]
    ARIA --> DISK[("Configured download roots")]
    ARIA --> VPN["Network / optional WireGuard routing"]
    API --> AUTO["Scheduler, routing, RSS, webhooks"]
```

| Layer | Built with |
| :--- | :--- |
| Web UI | React 19, TypeScript, Vite, Tailwind CSS, TanStack Query |
| API | Python 3.11+, FastAPI, Pydantic, SQLite |
| Browser | Chrome & Firefox, Manifest V3, JavaScript |
| Download engine | aria2 |
| Network | WireGuard, iptables |

## Configuration

Production settings live in `/etc/download-gateway/config.env`. For local development, see [`backend/.env.example`](backend/.env.example). Configure access, storage and network settings to suit your environment.

<details>
<summary><strong>Environment variables and additional storage roots</strong></summary>

| Variable | Default | Description |
|----------|---------|-------------|
| `DG_SECRET_KEY` | *(auto-generated)* | JWT signing secret |
| `DG_ARIA2_RPC_URL` | `http://localhost:6800/jsonrpc` | `aria2` JSON-RPC endpoint |
| `DG_ARIA2_RPC_SECRET` | *(auto-generated)* | `aria2` RPC secret token |
| `DG_DOWNLOAD_DIR` | `/downloads` | Primary download directory |
| `DG_EXTRA_DIRS` | `[]` | Additional mount points, e.g. `["/Movies", "/TVShows"]` |
| `DG_DATABASE_PATH` | `./data/gateway.db` | SQLite database path |
| `DG_WIREGUARD_CONFIG_DIR` | `/etc/wireguard/configs` | Stored WireGuard `.conf` profiles |
| `DG_WIREGUARD_INTERFACE` | `wg0` | WireGuard interface name |
| `DG_JWT_EXPIRE_MINUTES` | `1440` | Web session JWT lifetime (minutes) |
| `DG_LAN_SUBNET` | `192.168.1.0/24` | LAN subnet allowed through kill switch |
| `DG_CORS_ORIGINS` | `[]` | Optional explicit CORS origins (e.g. `["chrome-extension://jcannfkjncbbcaobogieccppnahpjlcf"]`) |
| `DG_LOG_LEVEL` | `INFO` | Application log level |

### Adding Extra Download Directories

1. Add bind mounts to your Proxmox LXC config (e.g. `mp1: /srv/data/movies,mp=/Movies`).
2. Set `DG_EXTRA_DIRS=["/Movies", "/TVShows"]` in `/etc/download-gateway/config.env`.
3. Run `update` so systemd `ReadWritePaths` overrides are applied automatically.

</details>

<details>
<summary><strong>API reference and common endpoints</strong></summary>

When the backend is running, interactive docs are available at:
- **Swagger UI:** `http://localhost:8000/docs`
- **ReDoc:** `http://localhost:8000/redoc`

| Endpoint | Description |
|----------|-------------|
| `POST /api/downloads` | Queue a URL/mirror set or base64 `.torrent` (`?reject_duplicates=true` returns `409`) |
| `POST /api/downloads/batch` | Queue up to 100 items in one call (rate-limited, header merging, partial results) |
| `POST /api/downloads/bulk` | Bulk `pause`, `resume`, `remove` (`delete_files`), or `move` (completed downloads) |
| `POST /api/downloads/stopped/clear` | Clear `complete` / `error` / `removed` items from `aria2`'s stopped list |
| `GET /api/downloads/check-duplicate` | Check active/waiting queue URIs and download history |
| `GET/POST /api/schedules` | Manage one-time scheduled downloads (supports forwarded headers & `.torrent`) |
| `GET /api/system/badge` | Lightweight authenticated endpoint for extension badge counts & VPN state |

</details>

## Security & privacy

- Dedicated service users, authenticated API access, revocable tokens, rate limiting, input validation and restricted file paths.
- Optional WireGuard routing and kill switch. Verify the configuration and routing for your environment before relying on it.
- Place the Gateway behind an HTTPS reverse proxy when accessing it outside a trusted network. Do not expose an unauthenticated service to the internet.
- Review the extension's [Privacy Policy](PRIVACY.md) and grant optional permissions only when needed.

Never include API tokens, cookies, passwords or private URLs in reports or screenshots.

## Development

**Prerequisites:** Python 3.11+, Node.js 20+ and aria2 (WireGuard for VPN testing).

<details>
<summary><strong>Run locally and check changes</strong></summary>

```bash
# Terminal 1 — aria2 RPC daemon (local development)
aria2c --enable-rpc --rpc-listen-port=6800

# Terminal 2 — API
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000

# Terminal 3 — web UI
cd frontend
npm install
npm run dev
```

Run checks from the repository root:

```bash
(cd backend && python -m unittest discover -s tests)
(cd frontend && npm run lint && npm run build)
for f in extension/chrome/*.js extension/firefox/*.js; do node --check "$f"; done
```

</details>

## Contributing

Have an idea, found something broken, or run into an issue on a different setup? I'd love to hear about it.

- [Report a bug or request a feature](https://github.com/priyaranjankumar/DownloadGateway/issues/new)
- [Browse existing issues](https://github.com/priyaranjankumar/DownloadGateway/issues)
- Submit a pull request if you'd like to help improve the project; run the relevant checks first.

When opening a bug report, include your deployment type, Gateway/extension version, steps to reproduce, and redacted logs if available. For a feature request, describe the use case and what you would like the project to do.

## Support

If Download Gateway is useful to you, a star on GitHub helps others discover it. Feedback and contributions are always welcome.

<a href="https://buymeacoffee.com/priyaranjankumar">
  <img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&emoji=&slug=priyaranjankumar&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff" alt="Buy Me a Coffee" />
</a>

## License

Download Gateway is open source under the [MIT License](LICENSE).
