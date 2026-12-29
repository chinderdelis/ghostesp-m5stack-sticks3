# GhostESP for M5Stack StickS3

Unofficial board-support port of [GhostESP](https://github.com/GhostESP-Revival/GhostESP) to the M5Stack StickS3 (ESP32-S3, 135x240 display, two keys, infrared).

## Install from your browser

### **[Open the web flasher](https://ghostesp-m5stack-sticks3.pages.dev)**

No tools to install: the page writes the firmware over USB.

1. Open the page with **Chrome or Edge on a computer**.
2. Connect the StickS3 with a USB data cable.
3. Choose **First install** (board running other firmware: replaces it and **erases the saved settings**) or **Update** (board already running this port: leave *Erase device* unticked to keep the settings).
4. Pick the serial port and confirm. If the port does not appear, hold the power button until the green LED blinks and try again.
5. When writing ends, press the power button once. Join the Wi-Fi network `GhostNet` (password `GhostNet`) and open <http://192.168.4.1>.

To be able to go back to the previous firmware, [make a backup first](docs/flashing.md).

GhostESP is developed by the GhostESP-Revival team and contributors. All of the firmware's features are their work; this repository only adds what is needed to run it on one more board. It is a community project and is not affiliated with or endorsed by GhostESP-Revival, M5Stack or Espressif.

- Upstream project: <https://github.com/GhostESP-Revival/GhostESP>
- Documentation: <https://docs.ghostesp.net>
- Upstream request for this board: [GhostESP-Revival/GhostESP#306](https://github.com/GhostESP-Revival/GhostESP/issues/306)
- Pull request for this board: [GhostESP-Revival/GhostESP#465](https://github.com/GhostESP-Revival/GhostESP/pull/465)

## Status

| | |
|---|---|
| Upstream base | `Development-deki` at commit `cbd789f0c` |
| Toolchain | ESP-IDF v6.1 |
| Release | `v2.2.3-pre4+sticks3.1` |
| Patches | 4, in `patches/` |
| Application size | about 3.7 MB of a 4.1 MB application partition |
| Hardware tested on | one M5Stack StickS3 |

## What works on this board

| Feature | State |
|---|---|
| Display, two keys, menus, on-screen keyboard | tested |
| PIN lock, screen timeout and wake-up | tested |
| Battery level, accelerometer | tested |
| Wi-Fi scan, Bluetooth LE scan, web interface | tested |
| BadUSB as a USB keyboard | tested |
| Infrared transmit | tested on a TV |
| Infrared receive | tested with a Samsung remote at about 1 m |
| SD card on an external module | enabled, not tested |
| GPS receiver or ENV III sensor on the Grove connector | enabled, not tested |
| Audio | not configured |

The rest of GhostESP's features are built from upstream as they are and were not tested one by one on this board. Details are in [docs/tested-features.md](docs/tested-features.md).

## Requirements

- An M5Stack StickS3 and a USB data cable;
- for the [web flasher](#install-from-your-browser): Chrome or Edge on a computer;
- for the command line: [esptool](https://github.com/espressif/esptool) 5 or later (`pip install esptool`);
- to build from source: Linux, `git`, Python 3 and ESP-IDF v6.1.

## Installation

The simplest way is the [web flasher](#install-from-your-browser). The alternatives are below.

Writing the full image replaces the firmware on the board and erases its settings. To be able to go back, make a backup first: see [docs/flashing.md](docs/flashing.md).

### Write the prebuilt firmware

Download `Ghost_ESP_IDF_FULL.bin` and `SHA256SUMS` from the [Releases page](https://github.com/chinderdelis/ghostesp-m5stack-sticks3/releases), then:

```sh
sha256sum -c --ignore-missing SHA256SUMS
esptool --chip esp32s3 -p /dev/ttyACM0 write-flash 0x0 Ghost_ESP_IDF_FULL.bin
```

### Or build from source

```sh
git clone -b v6.1 --depth 1 --recursive https://github.com/espressif/esp-idf.git ~/esp-idf
~/esp-idf/install.sh esp32s3

git clone https://github.com/chinderdelis/ghostesp-m5stack-sticks3.git
cd ghostesp-m5stack-sticks3
./scripts/bootstrap.sh   # clone GhostESP at the locked commit and apply the patches
./scripts/build.sh       # binaries and SHA256SUMS in dist/
./scripts/flash.sh       # write dist/Ghost_ESP_IDF_FULL.bin
```

`IDF_PATH` (default `~/esp-idf`) and `PORT` (default `/dev/ttyACM0`) can be overridden.

If the port does not appear, hold the power button with USB connected until the green LED blinks. After writing, press it once to start the firmware.

## Usage

### First start

On a freshly written board GhostESP opens its setup wizard. In the text fields, confirm with the enter symbol to go on: Back reopens the keyboard.

### Keys

| Key | Short press | Hold |
|---|---|---|
| KEY1 (front) | Select | Up |
| KEY2 (side) | Down | Back |

The power button is handled by the power chip: one press restarts the board, two presses turn it off. When the screen is off, the first key press only wakes it.

### Web interface

Join the access point `GhostNet` (default password `GhostNet`; change it if others are nearby) and open <http://192.168.4.1>.

### Serial console

Connect to the USB port at 115200 baud. `help` lists the commands. Commands used while testing this port: `version`, `chipinfo`, `scanap 6`, `blescan -r`, `stop`, `ir rx 60`.

### Infrared

- To send: `Infrared` > `Universals`.
- To receive: `Infrared` > `Learn Remote`, or `ir rx <seconds>` on the console. Hold the remote about **1 m** from the top edge of the board; closer than that the receiver is overloaded.
- The access point is off while the Infrared menu is open and comes back when you leave it.
- Saving a learned button needs an SD card.

### SD card

The board has no slot, but a 3.3 V SPI module can be wired to the top connector. Wiring and commands are in [docs/sd-card.md](docs/sd-card.md).

### Caution

The firmware turns on the 5 V output, which infrared needs. Do not power the board from the Grove connector while it is running.

Scan or test only networks and devices you own or are authorised to test. The disclaimers of the [upstream project](https://github.com/GhostESP-Revival/GhostESP#disclaimers) apply.

## How the port works

| Patch | What it does |
|---|---|
| 1 | larger stacks for the infrared receive tasks; affects every board with an infrared receiver |
| 2 | board profile, M5PM1 power chip, display, keys and battery level |
| 3 | menus, keyboard, PIN screen and Back handling for two keys |
| 4 | infrared receiver for this board |

Pins are in [docs/pinout.md](docs/pinout.md), hardware notes in [docs/hardware.md](docs/hardware.md).

## Repository layout

```text
patches/        the port, as four patches on top of the locked upstream commit
scripts/        bootstrap.sh, apply-patches.sh, build.sh, flash.sh, deploy-web.sh
web/            web flasher page, published on Cloudflare Pages
docs/           hardware, pinout, flashing, SD card, tested features, known issues
upstream.lock   upstream repository, branch, commit, toolchain and board profile
LICENSE         GPL-3.0
NOTICE.md       origin of the code
```

`bootstrap.sh` creates `GhostESP-src/` and `build.sh` creates `dist/`; both are ignored by git.

## Known issues

See [docs/known-issues.md](docs/known-issues.md). Please report problems with this board in this repository's issues, not to the upstream project.

## License

GPL-3.0, the same as GhostESP. See `LICENSE` and `NOTICE.md`.

## Credits

- [chinderdelis](https://github.com/chinderdelis): the M5Stack StickS3 board support and the web flasher;
- [GhostESP: Revival](https://github.com/GhostESP-Revival/GhostESP), maintained by [jaylikesbunda](https://github.com/jaylikesbunda) with its contributors;
- [Spooks4576](https://github.com/Spooks4576), original GhostESP developer;
- everyone listed in the [upstream credits](https://github.com/GhostESP-Revival/GhostESP#credits);
- [ESP Web Tools](https://github.com/esphome/esp-web-tools), used by the web flasher.

The GhostESP name is used here to describe compatibility, following the project's [brand guidelines](https://github.com/GhostESP-Revival/GhostESP/blob/Development-deki/BRAND_GUIDELINES.md).

StickS3 port by [Antonino Albanese (chinderdelis)](https://github.com/chinderdelis).

---

## Italiano

Porting non ufficiale di [GhostESP](https://github.com/GhostESP-Revival/GhostESP) per la scheda M5Stack StickS3 (ESP32-S3). Il firmware e le sue funzioni sono opera degli autori di GhostESP; qui c'è solo il supporto per questa scheda.

**Installazione dal browser:** apri <https://ghostesp-m5stack-sticks3.pages.dev> con Chrome o Edge su un computer, collega la scheda con un cavo USB dati e scegli *First install* (primo uso, cancella le impostazioni) o *Update* (aggiornamento, lascia vuota la casella *Erase device*). Se la porta non compare, tieni premuto il tasto di accensione finché il LED verde lampeggia; a fine scrittura premilo una volta.

Provati: schermo, tasti, tastiera, PIN, batteria, accelerometro, scansione WiFi e Bluetooth, pagina web, BadUSB come tastiera USB, infrarossi in trasmissione e in ricezione. Non provati: scheda SD, GPS e sensore ENV III.

KEY1 (davanti): pressione breve = seleziona, lunga = su. KEY2 (di lato): breve = giù, lunga = indietro. Per ricevere un telecomando tenerlo a circa 1 metro dal lato superiore; durante la ricezione la rete WiFi della scheda si spegne e poi torna.

L'immagine completa cancella il firmware e le impostazioni presenti: fare prima una copia, come spiegato in [docs/flashing.md](docs/flashing.md). Non alimentare la scheda dal connettore Grove mentre il firmware è in funzione. Licenza GPL-3.0.
