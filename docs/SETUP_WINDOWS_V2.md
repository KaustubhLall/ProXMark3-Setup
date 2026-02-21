# Proxmark3 Windows Setup Guide (Final Working Method)

**Success!** The previous methods (ProxSpace, USB Portable 2023) had issues. The working solution was to download the latest pre-compiled binary and force-flash the firmware.

## 1. Installation Path
The working software is located at:
`C:\Users\kaust\Proxmark3_latest`

## 2. Connecting
1. Connect the Proxmark3 to the USB port.
2. Ensure it is on **COM7** (or check Device Manager if it changes).
3. Run **`pm3_com7.bat`** in the folder above.

## 3. Recovery / Flashing (If needed again)
If the device ever stops responding or you need to update:
1. **Unplug** the device.
2. **Hold the button** on the side.
3. **Plug it in** (while holding the button).
4. Run `pm3-flash-bootrom_com7.bat`.
5. Release button when text scrolls.
6. Unplug and replug normally.
7. Run `pm3-flash-fullimage_com7.bat`.

## 4. Key Cloning Commands
See `docs/KEY_REPLICATION.md` for the specific commands to clone your Apartment and Bike keys.
