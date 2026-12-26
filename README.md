# Deadtoll

A co-op dungeon roguelite for one to five players. Start at level one, pick a Warden, a Mender or an
Arcanist, and fight your way through together, building your character from the cards each level deals you.

This repository holds only the released builds and the game's web page, not its source.

## Play in the browser

**<https://gevrai.github.io/deadtoll-builds/>**

You need a computer with a recent Chrome, Edge or Firefox (WebGL 2), and a keyboard and mouse or a controller.
The first visit is a large download (60 MB or more). Phones are not supported.

To play together, one player chooses **Host multiplayer** and tells the others the code; they choose
**Join game**. The game runs in the host's tab, so keep it open. Players' computers connect to each other and
can see each other's IP address: play with people you know. The host accepts each new player. To find each
other, both computers briefly contact PeerJS's free service and a Google STUN server, which see their IP
addresses too. Some networks do not allow a direct connection; then joining fails.

## Download for Windows

1. Download `Deadtoll-windows.zip` from the
   [latest release](https://github.com/Gevrai/deadtoll-builds/releases/latest)
   (all versions: [Releases](https://github.com/Gevrai/deadtoll-builds/releases)).
2. Unzip the whole folder. Keep `assets` beside the program.
3. Run `Deadtoll.exe`.

Windows 10 or 11, 64-bit. The first time you host a game, Windows asks about the firewall: allow Deadtoll on
private networks. To play together, see [below](#playing-together-with-a-download).

### "Windows protected your PC"

The program is **not code-signed**. Signing needs a certificate that costs money every year, so Windows cannot
tell who made the file, and SmartScreen warns about any unsigned download that few people have run. The warning
does not mean a virus was found. It does not mean the file is safe either: it means Windows does not know it.
If you downloaded it from this repository's Releases page and are happy to trust its authors, choose
**More info**, then **Run anyway**. If an antivirus deletes or blocks it, do not switch the antivirus off
for it without asking the person who sent you here.

## Download for Linux

1. Download `Deadtoll-linux.tar.gz` from the
   [latest release](https://github.com/Gevrai/deadtoll-builds/releases/latest).
2. Unpack it and keep `assets` beside the program:

   ```sh
   tar xf Deadtoll-linux.tar.gz
   ./Deadtoll/deadtoll
   ```

It needs a 64-bit x86 computer, glibc 2.31 or newer (Ubuntu 20.04, Debian 11, Fedora 32 or later) and a
graphics card with a Vulkan driver. A desktop system already has the libraries. Fedora Workstation needs
nothing more; if the game does not start or has no sound:

```sh
sudo dnf install alsa-lib pipewire-alsa systemd-libs libwayland-client libxkbcommon vulkan-loader mesa-vulkan-drivers
```

In an X11 session it also needs `libX11 libXcursor libXi libXrandr libxkbcommon-x11`. On Debian or Ubuntu:

```sh
sudo apt install libasound2 libudev1 libwayland-client0 libxkbcommon0 libvulkan1 mesa-vulkan-drivers
```

**NVIDIA:** install NVIDIA's own driver (on Fedora from RPM Fusion: `sudo dnf install akmod-nvidia`, then
reboot). On a laptop with two graphics chips the game asks for the faster one by itself.
`./Deadtoll/deadtoll 2>&1 | grep AdapterInfo` shows which one it got, and
`WGPU_ADAPTER_NAME=nvidia ./Deadtoll/deadtoll` insists on the NVIDIA card.

**NixOS:** the program does not start as it is; run it under `steam-run` (not tested):
`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p steam-run --run 'steam-run ./Deadtoll/deadtoll'`.

## Playing together with a download

One player chooses **Host multiplayer** and the others **Join game**, then pick the game from the list or type
the host's address. All need the same version and the same network. Windows and Linux copies play with each
other. **They cannot join games of the browser version.** The host's firewall must let UDP 7777 and 7778 in
(Windows asks; Fedora Workstation already allows them).

## Check the download

Each release lists the SHA-256 checksums, also in its `SHA256SUMS.txt`:

```sh
sha256sum --ignore-missing -c SHA256SUMS.txt                        # Linux
Get-FileHash .\Deadtoll-windows.zip -Algorithm SHA256               # Windows, PowerShell: compare by eye
```

That shows the file is the one published here, unchanged; it is not a safety scan.

## What stays on your computer

The Windows version keeps its settings, a log, a crash report and a diary of your runs in `%APPDATA%\Deadtoll`.
The Linux version keeps its settings in `~/.config/dungeons` and the diary in `~/.local/share/dungeons`.
The browser version keeps its settings in the browser's storage for this site.

## Credits and licences

Art, sound, fonts and software used by the game, with their licences: the
[credits page](https://gevrai.github.io/deadtoll-builds/play/licenses/index.html), and the `licenses` folder
in each download.
