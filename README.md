<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner.png">
    <img src="assets/banner-light.png" alt="rampp" width="560">
  </picture>
</p>

<p align="center">
  A fast, native local dev stack: Apache, Nginx, Caddy, PHP, MariaDB, MySQL, PostgreSQL, MongoDB, Redis and 20+ more.<br>
  One small binary for Windows, macOS and Linux. No Electron, no web view, no runtime.
</p>

<p align="center">
  <a href="https://github.com/luvmad/rampp-releases/releases/latest"><b>Download the latest release</b></a>
</p>

---

## Features

- **Full local stack**: Apache, Nginx, Caddy, FrankenPHP, Tomcat, PHP, MariaDB, MySQL, PostgreSQL, MongoDB, Redis, Memcached, Mailpit, MinIO, Meilisearch, Typesense, Qdrant, Elasticsearch, Neo4j, RabbitMQ, ClickHouse and llama.cpp, started from one window or all at once.
- **Per-OS interface**: only the servers, packages and options available on your platform are shown.
- **Version switching** from the window or the tray menu: several Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis, Node, Python, Go, Java, Bun, Deno, .NET, Ruby and Rust versions side by side.
- **Zero-config sites**: drop a folder in the web folder and it is served as `<folder>.test` over HTTPS (local CA), with docroot detection for Laravel, Symfony, WordPress, Drupal and CakePHP. Pick a PHP version per site from a dropdown; per-site Apache and PHP logs; a localhost home page listing your projects.
- **`rampp.toml` project file**: commit it with your code to declare the PHP, Node, Python, Go and Java versions, the docroot, databases to create, servers to start and env vars. A teammate clones the repo and gets the same setup.
- **Site snapshots**: one click saves the project files and its databases; restore or delete them later.
- **Dump viewer**: `dump()`, `dd()` and `rampp_dump()` show up live in a Dumps page, filterable by site.
- **Mail per site**: Mailpit tags each site's mail, with a "Mails (N)" button on the site card.
- **WordPress in one click**: download, database and user with a random password, `wp-config.php` with fresh salts, and WP-CLI.
- **Open here**: terminal (with the active runtimes on `PATH`), editor and folder buttons on every site.
- **PHP tuning**: edit `php.ini` from the app (extensions, OPcache, Xdebug, limits) and toggle Apache modules.
- **Database tools**: phpMyAdmin or Adminer, SQL console, database and table browser, scheduled compressed backups and restore.
- **Dev tools**: Composer, plus `php`, `composer`, `node`, `npm`, `python`, `pip`, `go`, `java` and `wp` shims on `PATH` that follow the active versions.
- **AI control (MCP)**: `rampp --mcp` exposes the whole app to Claude, Cursor and other MCP clients (servers, sites, databases, read-only-by-default SQL, logs, backups, snapshots, security, versions, WordPress). Off by default; Settings > Advanced copies the config snippet.
- **Reverse proxy sites**: map a `.test` domain to any local port (Node, Vite, Rails, Django…).
- **Scheduled jobs**: a Cron page to run commands on a schedule.
- **10 languages**: English by default, language picker in Settings.
- **Share a site** through a Cloudflare quick tunnel, with a public URL to copy.
- **System integration**: install servers as Windows services, systemd user units or launchd agents; tray menu on all three platforms; launch at login straight to the tray, without admin rights; notifications.
- **First-run wizard**: checks ports and the VC++ runtime, then downloads the servers you pick. Downloads are HTTPS-only and checksum-verified when the vendor publishes one.
- **Auto-detection** of existing installs: XAMPP, WAMP, Laragon, official installers, Homebrew and distro packages, with import.
- **Port awareness**: shows which process owns each port and can release it.
- **Security tab**: scans each server (root without password, anonymous users, test database, remote root, network exposure) with one-click fixes.
- **Export / import** the whole configuration (passwords excluded).
- **Signed auto-updates** from GitHub Releases.

## Performance

### Windows

Measured on Windows 11 (AMD Ryzen 7 7800X3D 8-Core Processor), with the app open and idle:

| | rampp |
|---|---|
| Memory (working set) | ~60 MB |
| Idle CPU | < 0.05 % |
| Download | 10 MB (Windows portable zip), 22 MB (installer for x64, x86 and ARM64) |
| Binary size | 26 MB (Windows x64), 49 MB (Linux x64), 50 MB (macOS universal) |

### macOS

Measured on a MacBook Pro (Apple M5 Pro, 18 cores, 64 GB, macOS 27.2) with rampp 0.3.4 built from `main` for Apple Silicon,
Apache on port 8080 and PHP 8.5 through php-fpm:

| | rampp |
|---|---|
| Launch to window | 225 ms median (210–251 ms over 6 launches) |
| Memory, app open and idle (Activity Monitor) | 78 MB |
| Idle CPU, no server running | 0.23 % |
| Idle CPU, 5 servers running | 0.37 % |
| Start all (Apache, MariaDB, PostgreSQL, Redis, Mailpit) | all 5 listening in under 0.4 s |
| Quit with 5 servers running | 0.5 s, every server and php-fpm stopped |
| Whole stack resident memory (app, 5 servers, php-fpm) | ~340 MB |
| Download | 25 MB (`rampp-installer-macos.dmg`) |

HTTP throughput with ApacheBench, 10,000 requests to `127.0.0.1:8080`, no failed request:

| Page | 1 connection | 16 connections | p99 at 16 connections |
|---|---|---|---|
| Static HTML | 11,244 req/s | 16,176 req/s | 1 ms |
| PHP `echo` | 5,806 req/s | 13,048 req/s | 1 ms |
| PHP + MariaDB (new PDO connection and `SELECT 1` per request) | 2,868 req/s | 9,158 req/s | 4 ms |

Native GPU-rendered UI (GPUI): no Electron, no web view, no bundled runtime. Servers start as plain child processes, without containers or VMs.

## Install

Download the installer or the portable build for your platform from the [latest release](https://github.com/luvmad/rampp-releases/releases/latest):

| Platform | Installer | Portable |
|---|---|---|
| Windows (x64, x86, ARM64 in one) | `rampp-installer-windows.exe` | `rampp-portable-windows-x86_64.zip`, `-i686.zip`, `-aarch64.zip` |
| macOS (Apple Silicon + Intel in one) | `rampp-installer-macos.dmg` | the app inside the dmg |
| Linux x64 | `rampp-installer-linux-x64.deb` or `.rpm` | `rampp-portable-linux-x86_64.tar.gz` |
| Linux ARM64 | `rampp-installer-linux-arm64.deb` or `.rpm` | `rampp-portable-linux-aarch64.tar.gz` |

The Windows installer installs the right build for your PC (x64, x86 or ARM64) and needs no admin rights.
Portable archives hold a single binary: extract it and run it. `rampp-update-*` is only used by the built-in updater. GitHub shows the SHA-256 of every file on the release page.

**Homebrew**:

```sh
brew tap luvmad/rampp https://github.com/luvmad/rampp-releases
brew install --cask rampp
```

**macOS**: the binary is not notarized, so remove the quarantine flag once:

```sh
xattr -dr com.apple.quarantine /Applications/rampp.app
```

**Linux**: needs a Vulkan-capable GPU driver, `libxkbcommon` and `libdbus-1` (password storage). Binding to port 80 requires root or
`sudo setcap 'cap_net_bind_service=+ep' ./rampp`; otherwise move Apache to a port above 1024.

## Usage

1. Launch rampp. The first-run wizard checks your ports and offers to download servers; existing installs are detected.
2. Click **Start** on a server, or start everything from the tray menu.
3. Add sites in **Sites**, pick their PHP version, and open them at `https://<name>.test`.

Settings, data directories and logs live in:

| OS | Path |
|---|---|
| Windows | `%LOCALAPPDATA%\rampp` |
| macOS | `~/Library/Application Support/rampp` |
| Linux | `$XDG_DATA_HOME/rampp` or `~/.local/share/rampp` |

## Updates

rampp checks for a new version at startup. When one is available, an update button appears in the title bar;
one click downloads it, replaces the binary and restarts.

Every archive is signed with an Ed25519 key using [zipsign](https://github.com/Kijewski/zipsign). The public key is
compiled into the app and any update whose signature does not match is rejected. Downloads go over HTTPS (rustls).

## Security

- Every server binds to `127.0.0.1` unless network access is enabled, which then requires passwords.
- Database passwords live in the system keychain (Windows Credential Manager, macOS Keychain, Secret Service on Linux), never in config files.
- MariaDB/MySQL refuse local-file loading; PostgreSQL uses scram-sha-256; Redis gets a generated password.
- New MariaDB/MySQL data directories start with an empty `root` password; the Security tab sets one in one click.
- Config, backups and private keys are readable only by the current user. Downloads are HTTPS-only, size-limited and checked against archive path traversal.
- No telemetry. Network requests are the update check and the downloads you start.

## License

Proprietary. All rights reserved.