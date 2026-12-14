# OnRustGram for macOS (`v1.2.1`)

Dedicated **macOS** edition of **OnRustGram** — a clean-room, pure-Rust desktop Telegram client with an authentic Telegram / AyuGram Desktop Night Mode UI (`#17212B` / `#0E1621`), direct MTProto (`grammers-client`), ACID local archiving (`redb 5`), Ghost Mode, Anti-Delete Media Vault, Visual Word-Diff Edit History, Multi-Account Switching, SOCKS5 Proxy, Streamer Mode, Local Passcode Encryption (`ChaCha20-Poly1305`), native **macOS traffic-light window controls**, native `Cmd` shortcuts, **macOS Menu Bar** tray icon, Retina HiDPI support, and `LaunchAgents` autostart.

Licensed under the **GNU General Public License v3.0** — see [LICENSE](LICENSE).

## Download & Install (macOS 12+)

Go to **[GitHub Releases](https://github.com/HanoiClown/OnRustGram-macOS/releases/latest)**:
1. Download **`OnRustGram-1.2.1-macos-universal.dmg`** (runs natively on both **Apple Silicon M1/M2/M3/M4** and **Intel Macs** — or grab the smaller `arm64` / `x86_64` `.dmg`).
2. Double-click the `.dmg` and drag **OnRustGram.app** into **Applications**.
3. **First launch (unsigned open-source build)**: macOS Gatekeeper warns about apps without a paid Apple Developer signature. Either right-click **OnRustGram.app → Open**, or clear the quarantine flag once in Terminal:
   ```bash
   xattr -cr /Applications/OnRustGram.app
   ```

## macOS Shortcuts
- `Cmd+K` / `Cmd+F` — Search chats & global `@username`
- `Enter` / `Shift+Enter` — Send message / Insert newline
- `↑` (in empty composer) — Edit your last sent message
- `Option+↑` / `Option+↓` — Switch chats
- `Cmd+1..5` — Switch chat folder tabs
- `Cmd+V` — Paste screenshot/image from clipboard
- `Cmd+Shift+S` — Toggle Streamer Mode
- `Cmd+L` — Lock app with local passcode
- `Cmd+W` / `Cmd+Q` — Hide to Menu Bar / Quit cleanly

---

## Other Operating Systems
- **Windows (`OnRustGram-Setup.exe` + Portable)**: **[HanoiClown/OnRustGram](https://github.com/HanoiClown/OnRustGram)**
- **Linux (`.deb`, `.tar.gz`, Wayland & X11)**: **[HanoiClown/OnRustGram-Linux](https://github.com/HanoiClown/OnRustGram-Linux)**

---

## Build from Source

```bash
cargo test
cargo build --release
./packaging/macos/create-dmg.sh target/release/OnRustGram 1.2.1 $(uname -m)
```

## License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0-or-later)**. See [LICENSE](LICENSE) for full details.
