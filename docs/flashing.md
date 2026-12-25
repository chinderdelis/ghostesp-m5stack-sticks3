# Flashing

The board appears as `/dev/ttyACM0` on Linux (check with `ls -l /dev/serial/by-id`).
Commands use esptool 5; on esptool 4 the names use underscores (`write_flash`).

## Web flasher

Open <https://ghostesp-m5stack-sticks3.pages.dev> with Chrome or Edge on a computer, connect the board and choose:

- **First install**: writes the merged image and erases the saved settings.
- **Update**: writes the four separate images below; leave *Erase device* unticked to keep the settings.

The rest of this page covers the command line.

## If the port does not appear

With USB connected, hold the power button until the green LED blinks. The board
is then in download mode. After writing, press the power button once to start the
firmware. If the port is still missing, try another cable: some only carry power.

## Back up first

```sh
esptool -p /dev/ttyACM0 read-flash 0 0x800000 sticks3-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 sticks3-backup.bin
```

A backup can contain saved passwords. Do not share it. This backup and the
restore below were not run on this board while preparing the port.

## Merged image

```sh
esptool --chip esp32s3 -p /dev/ttyACM0 write-flash 0x0 Ghost_ESP_IDF_FULL.bin
```

This erases the settings saved on the board.

## Separate images

Writing these keeps the saved settings.

| File | Address |
|---|---|
| `bootloader.bin` | 0x0 |
| `partitions.bin` | 0x8000 |
| `ota_data_initial.bin` | 0x10000 |
| `firmware.bin` | 0x20000 |

Flash settings: mode `dio`, size 8 MB, frequency 80 MHz.

## Restore

```sh
esptool -p /dev/ttyACM0 write-flash 0 sticks3-backup.bin
```
