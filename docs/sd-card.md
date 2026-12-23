# Adding a microSD card to the StickS3

The M5Stack StickS3 has no card slot. A microSD module with an SPI interface can be wired to the
Hat2 connector on top of the board.

**Status: not tested.** The steps below come from the board documentation and from the GhostESP
source code. No SD module has been connected to this port yet.

## Wiring

Use a module that works at 3.3 V. Do not connect a bare card to the pins, and do not power the
module from the 5 V pins.

| SD module | StickS3 pin | Hat2 pin number |
|---|---|---|
| GND | GND | 1 |
| 3V3 | 3V3_L2 | 13 |
| CS | G7 | 8 |
| SCK | G5 | 2 |
| MISO | G4 | 4 |
| MOSI | G6 | 6 |

Pin numbers are those of the Hat2 table at https://docs.m5stack.com/en/core/StickS3. Check them
against your board before powering it. Power the board off while wiring.

## Configuration

Open the serial console on the USB port (115200 baud) and type:

```
commsetpins 43 44
sd_pins_spi 7 5 4 6
sd_save_config
reboot
```

- `commsetpins <tx> <rx>` moves the link between two GhostESP boards away from G6 and G7, which are
  its default pins and are needed by the card. The setting is saved by the command itself.
- `sd_pins_spi <cs> <clk> <miso> <mosi>` sets the card pins. The order matters.
- `sd_save_config` stores the pins so they are kept after a restart.

After the restart, check the card with:

```
sd status
```

If your module is wired differently, pass your own GPIO numbers to `sd_pins_spi`.

## In italiano

La StickS3 non ha il lettore di schede: si collega un modulo microSD SPI a 3,3 V al connettore Hat2
(CS su G7, SCK su G5, MISO su G4, MOSI su G6, alimentazione da 3V3, mai dai 5 V). Poi dalla console
USB: `commsetpins 43 44`, `sd_pins_spi 7 5 4 6`, `sd_save_config`, `reboot`, e `sd status` per il
controllo. Procedura non ancora provata con un modulo reale.
