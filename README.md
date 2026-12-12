<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner.png">
    <img src="assets/banner-light.png" alt="rampp" width="560">
  </picture>
</p>

<p align="center">
  A fast, native control panel for Apache, MariaDB and MySQL.<br>
  One small binary for Windows, macOS and Linux. No Electron, no web view, no runtime.
</p>

<p align="center">
  <a href="https://github.com/luvmad/rampp-releases/releases/latest"><b>Download the latest release</b></a>
</p>

---

## Features

- **Start, stop, restart** Apache, MariaDB and MySQL from one window, or all at once.
- **Auto-detection** of existing installs: XAMPP, WAMP, Laragon, official installers, Homebrew and distro packages.
- **Port awareness**: shows which process owns each port and can release it (graceful shutdown first, then kill).
- **Live logs** per module plus a global journal, with log rotation.
- **First-run setup** for databases: the data directory is initialized automatically.
- **Quick actions**: open the config file, the admin page, a SQL console or a terminal with the server binaries on `PATH`.
- **Built-in profiler** for CPU, memory and frame timings.
- **Signed auto-updates** from GitHub Releases.
- Dark and light themes with native window blur. Idle CPU usage stays under 0.5 %.

## Install

Download the installer or the portable build for your platform from the [latest release](https://github.com/luvmad/rampp-releases/releases/latest):

| Platform | Installer | Portable |
|---|---|---|
| Windows x64 | `rampp-setup-windows-x64.exe` | `rampp-x86_64-pc-windows-msvc.zip` |
| Windows x86 | `rampp-setup-windows-x86.exe` | `rampp-i686-pc-windows-msvc.zip` |
| Windows ARM64 | `rampp-setup-windows-arm64.exe` | `rampp-aarch64-pc-windows-msvc.zip` |
| macOS Apple Silicon | `rampp-macos-arm64.dmg` | `rampp-aarch64-apple-darwin.tar.gz` |
| macOS Intel | `rampp-macos-x64.dmg` | `rampp-x86_64-apple-darwin.tar.gz` |
| Linux x64 | `rampp_<version>_amd64.deb` | `rampp-x86_64-unknown-linux-gnu.tar.gz` |
| Linux ARM64 | `rampp_<version>_arm64.deb` | `rampp-aarch64-unknown-linux-gnu.tar.gz` |

The Windows installer needs no admin rights. Portable builds are a single binary: extract it and run `rampp`. Each release ships a `SHA256SUMS` file:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

**macOS**: the binary is not notarized, so remove the quarantine flag once:

```sh
xattr -dr com.apple.quarantine /Applications/rampp.app
```

**Linux**: needs a Vulkan-capable GPU driver and `libxkbcommon`. Binding to port 80 requires root or
`sudo setcap 'cap_net_bind_service=+ep' ./rampp`; otherwise move Apache to a port above 1024.

## Usage

1. Launch rampp. Installed servers are detected on first run.
2. If a module shows **Non configuré**, click **Configurer** and point it to the server binary
   (`httpd`, `mariadbd` or `mysqld`).
3. Click **Démarrer**. The status turns green once the server listens on its port.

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

- Databases bind to `127.0.0.1` unless remote access is enabled in the settings.
- New database data directories get an empty `root` password, as is usual for local development.
  Set a password before exposing a server to a network.
- Server binaries are validated (absolute path, expected file name) before launch.
- No telemetry. The only network request is the update check against GitHub.

## License

Proprietary. All rights reserved.
