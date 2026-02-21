# LLM Memory & Context
This file serves as a persistent memory for the LLM assistant to maintain context across sessions.

## Project Goal
- Setup Proxmark3 (Iceman Fork) on Windows.
- Learn to replicate keys (specifically apartment keys and bike keys).
- Document the entire process for perfect replication.

## User Preferences
- **OS**: Windows.
- **Device**: Proxmark3 (implied Easy or RDV4, likely Easy if "just bought").
- **Goal**: Clone keys (LF and HF).

## Current Status
- [x] Repo initialized.
- [x] Windows Setup (ProxSpace) documented in `docs/SETUP_WINDOWS.md`.
- [x] Switched to USB Portable Version (`C:\Users\kaust\Proxmark3` - Abandoned due to firmware mismatch).
- [x] **Switched to Latest Build**: Downloaded `rrg_other` (2026-02-16) to `C:\Users\kaust\Proxmark3_latest`.
- [x] **Firmware Flashed**: Successfully flashed Bootrom and Fullimage using "Button Trick" on COM7.
- [x] **Connection Verified**: User confirmed "im in".
- [ ] **Clone Apartment Key**: Clone command works (`lf hid clone -r 20068e4ed4`), but user's blank fobs are not T5577. Need to order proper T5577 125kHz LF blanks.
- [x] **New Fob Scanned**: Mifare Classic 1K EV1. UID `14 57 C0 11`. Partial dump (Sectors 0-12 OK, 13-15 Locked).
- [x] Cloning Guide (LF) documented in `docs/KEY_REPLICATION.md`.
- [x] Cloning Guide (HF) documented in `docs/KEY_REPLICATION.md`.
- [x] **Bike Key FULLY DUMPED**: Mifare Classic 1K confirmed. All 64 blocks read. Card is UID-only (all data blocks are zeros). Dump saved to `C:\Users\kaust\Proxmark3_latest\client\bike_key_13EC8DEA.bin`.

## Key Information
- **Firmware**: Iceman Fork (Latest 2026 Build).
- **Working Directory**: `C:\Users\kaust\Proxmark3_latest`
- **Connection**: COM8 (changed from COM7 as of 2026-02-20)

## User's Keys (To be filled)
- **Apartment Key**: HID Prox (H10301 26-bit).
  - **FC**: 71
  - **CN**: 10090
  - **Raw**: `20068e4ed4`
  - **Chipset**: Detected as T55xx (Likely already a clone/rewritable).
- **Bike Key**: "MCIWIL NFC SMARTKEY" thick half card. HF (13.56MHz).
  - **Type**: Mifare Classic 1K (ISO14443-A) — **CONFIRMED**
  - **UID**: `13 EC 8D EA` (4-byte)
  - **BCC**: `98` (valid)
  - **SAK**: `08`, **ATQA**: `04 00`
  - **Block 0**: `13 EC 8D EA 98 08 04 00 04 08 C8 23 07 FC 81 90`
  - **All keys**: `FFFFFFFFFFFF` (default) — all 16 sectors
  - **Data**: All zeros — **UID-only access system**
  - **Dump file**: `C:\Users\kaust\Proxmark3_latest\client\bike_key_13EC8DEA.bin` (1024 bytes)
  - **Clone method**: Write block 0 to a Magic Mifare Gen1a card with matching UID
  - **Note**: Required `hf 14a config --bcc fix --atqa force --rats skip` for reliable reads due to weak PM3 Easy HF coupling with this thick card.
- **New Fob (Unknown Use)**:
  - **Type**: Mifare Classic 1K EV1 (Hard PRNG)
  - **UID**: `14 57 C0 11`
  - **Keys**: Mixed. Sector 0 (`A0...` / `B5...`), Sectors 1-12 (`FFFF...`), Sectors 13-15 (Unknown/Locked).
  - **Status**: Partial dump. 
  - **Dump**: `C:\Users\kaust\Proxmark3_latest\client\hf-mf-1457C011-dump.bin`

## Persistent Instructions for LLM
- Always check this file for context at the start of a session.
- Update "Current Status" as tasks are completed.
- Log any specific commands that worked for the user in a "Known Working Commands" section.

## Known Working Commands
- **Launch Client**: `C:\Users\kaust\Proxmark3_latest\pm3_com7.bat`
- **Apartment Key Clone Command**: `lf hid clone -r 20068e4ed4`
- **BCC Fix for Bike Key (reliable reads)**: `hf 14a config --bcc fix --atqa force --rats skip` (then `hf mf rdbl --blk <N> -k FFFFFFFFFFFF`). Reset with `hf 14a config --std`.
- **Bike Key Clone Command** (on Magic Gen1a card): `hf mf cload -f bike_key_13EC8DEA.bin`
- **PM3 Launch (COM8)**: `$env:HOME = "C:\Users\kaust\Proxmark3_latest\client\"; $env:QT_PLUGIN_PATH = "C:\Users\kaust\Proxmark3_latest\client\libs\"; $env:QT_QPA_PLATFORM_PLUGIN_PATH = $env:QT_PLUGIN_PATH; $env:PATH = "$env:QT_PLUGIN_PATH;$env:QT_PLUGIN_PATH\shell\;$env:PATH"; $env:MSYSTEM = "MINGW64"; & "C:\Users\kaust\Proxmark3_latest\client\proxmark3.exe" COM8 -c "<COMMAND>"`

## Blank Fob Test Results (2026-02-20)
- **Blue chip fob ("M1")**: Mifare Classic 1K, UID `5AD9A384`, SAK `08`. Regular card — **NOT Magic** (Gen1a wupC1 failed, Gen2 direct write failed). Block 0 locked. Cannot clone bike key.
- **NFC Sticker**: Same chip as blue fob (UID `5AD9A384`). Regular Mifare Classic 1K — **NOT Magic**. Block 0 locked. Cannot clone bike key.
- **White card**: Dead — no response on HF or LF. No chip detected.
- **Need to order for apartment key**: **T5577 125kHz LF writable fobs**.
- **Need to order for bike key**: **Magic Mifare Classic 1K Gen1a** — available as sticker, card, or fob. User wants **sticker form factor** to put on a glove.

## Next Session Goals
1. **Order T5577 LF blanks** — clone apartment key once they arrive.
2. **Order Magic Mifare Classic 1K Gen1a stickers** — user wants to stick clone on glove.
3. **Clone Apartment Key**: `lf hid clone -r 20068e4ed4` on T5577 blank.
4. **Clone Bike Key**: `hf mf cload -f bike_key_13EC8DEA.bin` on Magic Gen1a sticker (or use `hf mf wrbl --blk 0 -k FFFFFFFFFFFF -d 13EC8DEA980804000408C82307FC8190 --force` if Gen2/CUID).
5. **Test both clones** at apartment and bike lock.
