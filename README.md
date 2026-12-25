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

1. Download **[Deadtoll-windows.zip](https://github.com/Gevrai/deadtoll-builds/releases/latest/download/Deadtoll-windows.zip)**
   (all versions: [Releases](https://github.com/Gevrai/deadtoll-builds/releases)).
2. Unzip the whole folder. Keep `assets` beside the program.
3. Run `Deadtoll.exe`.

Windows 10 or 11, 64-bit. The first time you host a game, Windows asks about the firewall: allow Deadtoll on
private networks. To play together, one player chooses **Host multiplayer** and the others **Join game**, then
pick the game from the list or type the host's address. The Windows version plays with other Windows copies of
the same version on the same network, not with the browser version.

### "Windows protected your PC"

The program is **not code-signed**. Signing needs a certificate that costs money every year, so Windows cannot
tell who made the file, and SmartScreen warns about any unsigned download that few people have run. The warning
does not mean a virus was found. It does not mean the file is safe either: it means Windows does not know it.
If you downloaded it from this repository's Releases page and are happy to trust its authors, choose
**More info**, then **Run anyway**. If an antivirus deletes or blocks it, do not switch the antivirus off
for it without asking the person who sent you here.

### Check the download

Each release lists the SHA-256 checksum of the zip, also in its `SHA256SUMS.txt`. In PowerShell:

```powershell
Get-FileHash .\Deadtoll-windows.zip -Algorithm SHA256
```

The value must match. That shows the file is the one published here, unchanged; it is not a safety scan.

## What stays on your computer

The Windows version keeps its settings, a log, a crash report and a diary of your runs in `%APPDATA%\Deadtoll`.
The browser version keeps its settings in the browser's storage for this site.

## Credits and licences

Art, sound, fonts and software used by the game, with their licences: the
[credits page](https://gevrai.github.io/deadtoll-builds/play/licenses/index.html), and the `licenses` folder
in the Windows download.
