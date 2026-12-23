# Hardware

| Part | Description |
|---|---|
| Microcontroller | ESP32-S3-PICO-1-N8R8, 8 MB flash, 8 MB octal PSRAM |
| Display | ST7789P3, 135x240, used in landscape, SPI mode 0, panel offset 40, 53 |
| Power chip | M5PM1, I2C at 100 kHz; does not answer at 400 kHz |
| Accelerometer | BMI270 |
| Audio | ES8311 codec and speaker amplifier; not used, the amplifier is kept off |
| Infrared | LED and receiver, both powered from the 5 V rail |

Source: <https://docs.m5stack.com/en/core/StickS3>, the board schematic and the
M5PM1 manual.

## Power

The display is powered through a pin of the M5PM1 (PYG2), so the firmware sets
up that chip before the panel. It also turns on the 5 V rail, which infrared
needs. **Do not power the board from the Grove connector while this firmware is
running**, because the 5 V rail is an output.

The battery level is a linear estimate between 3.3 V and 4.15 V. The charging
symbol only means that USB supplies at least 4.5 V.

## Infrared receiver

Three board-specific measures are needed to receive a remote control:

1. The receiver output reaches GPIO42 through a resistor divider. Without the
   internal pull-up the idle level is below the input threshold. The signal is
   captured with the RMT peripheral.
2. With the backlight on, Wi-Fi transmissions cause false pulses: 3 to 12 per
   second were measured, and none with either one off. Wi-Fi is therefore paused
   while the receiver is in use. The electrical cause was not measured.
3. The receiver splits pulses and shortens them, but the period of each bit stays
   exact. NEC and Samsung32 frames are rebuilt from the periods. For other
   signals only split pulses are joined.
