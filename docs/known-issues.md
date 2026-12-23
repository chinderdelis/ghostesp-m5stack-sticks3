# Known issues

- **Infrared receive distance.** Hold the remote about 1 m away. At 50 cm most
  signals are damaged and at 20 cm the receiver is saturated.
- **Wi-Fi stops during infrared reception.** The access point disappears while the
  Infrared menu is open or `ir rx` runs, and comes back afterwards. Starting
  `ir rx` from the web interface disconnects the page.
- **Learned buttons need an SD card** to be saved.
- **Setup wizard keyboard.** Back reopens the keyboard; confirm the field with the
  enter symbol to go on.
- **`badusb type` from the console** loses the text if it is sent right after the
  USB mode changes. The "USB Keyboard" screen works.
- **Serial port missing after BadUSB.** In keyboard mode the board is no longer a
  serial port. Press the power button once to restart it.
- **Trackpad screen.** With two keys the pointer only moves up and down.
- **Audio** is not configured.
