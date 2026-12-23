# Tested features

All tests were run on one M5Stack StickS3 on 2026-12-23, with builds made while
the port was being written. Not every test was repeated on the final build.

| Feature | How |
|---|---|
| Display, both keys, carousel menu, Apps gallery | on the board |
| Grid menu | screen capture over USB, keys simulated from the console |
| On-screen keyboard | on the board |
| PIN lock: set, lock, unlock | on the board |
| Screen timeout and wake-up | on the board |
| Battery level and charging symbol | on the board |
| Accelerometer | on the board |
| BadUSB, "USB Keyboard" | letters chosen on the board arrive on a computer |
| Wi-Fi scan | `scanap`, 4 networks found |
| Bluetooth LE scan | `blescan -r`, 367 packets |
| Web interface | page opened from a computer |
| Infrared transmit | `TURNHISTVOFF` turned a TV off |
| Infrared receive | Samsung remote at about 1 m, volume up and down decoded with `ir rx` |
| Infrared > Learn Remote | signal shown as Samsung32 on the board |
| Wi-Fi pause and restore around `ir rx` | 12 cycles, no restarts, network visible again |

## Release image, written to address 0 (2026-12-23)

| Feature | How |
|---|---|
| First boot, setup wizard, menu | on the board |
| Wi-Fi scan, Bluetooth LE scan | serial console, 5 networks, more than 350 packets |
| Access point `GhostNet` | seen from a computer, also after `ir rx` |
| Infrared receive | started and timed out with no false signals; remote not used |

## Not tested

- SD card, GPS receiver, ENV III sensor: no modules were available.
- Saving a learned infrared button and sending it again (needs an SD card).
- Remote controls other than Samsung. NEC and Sony frames were decoded only from
  simulated signals on a computer.
- NFC, over-the-air updates, audio.
