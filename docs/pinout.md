# Pinout

| Function | Pin |
|---|---|
| Display MOSI / SCK | GPIO39 / GPIO40 |
| Display DC / CS / RST | GPIO45 / GPIO41 / GPIO21 |
| Display backlight | GPIO38 |
| KEY1 (front) / KEY2 (side) | GPIO11 / GPIO12, active low |
| Internal I2C SDA / SCL | GPIO47 / GPIO48 |
| Infrared transmit / receive | GPIO46 / GPIO42 |
| Grove connector | GPIO9 / GPIO10 |

| I2C device | Address |
|---|---|
| ES8311 audio codec | 0x18 |
| BMI270 accelerometer | 0x68 |
| M5PM1 power chip | 0x6E |

## Grove connector

GhostESP uses it for a GPS receiver (receive on GPIO9, 9600 baud) or for an
ENV III sensor (SDA GPIO9, SCL GPIO10). Both use GPIO9, so connect only one of
them at a time. Neither was tested on this port.

## SD card

The board has no slot. A module can be wired to the top connector: see
[sd-card.md](sd-card.md).
