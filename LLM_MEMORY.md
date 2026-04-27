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
- [x] Switched to Latest Build: Downloaded `rrg_other` (2026-02-16) to `C:\Users\kaust\Proxmark3_latest`.
- [x] Firmware Flashed: Successfully flashed Bootrom and Fullimage using "Button Trick" on COM7.
- [x] Connection Verified: User confirmed "im in".
- [x] **Clone Apt Key 1 (LF)**: `lf hid clone -r 20068e4ed4` on T5577 blank — DONE & VERIFIED (FC:71 CN:10090). Created 2 copies. (Note: User needs to use flat T5577 card or hold fob for 10s due to weak door reader).
- [x] Cloning Guide (LF) documented in `docs/KEY_REPLICATION.md`.
- [x] Cloning Guide (HF) documented in `docs/KEY_REPLICATION.md`.
- [x] **Work Card FULLY DUMPED & CLONED**: LF HID Corporate 1000 35-bit. FC: 1999, CN: 30669. Raw: `2af9e0ef9a`. Cloned to T5577 blank using `lf hid clone -r 2af9e0ef9a`. DONE & VERIFIED.
- [x] **Bike Key (Master) FULLY DUMPED**: Mifare Classic 1K confirmed. All 64 blocks read. Card is UID-only (all data blocks are zeros). Dump saved to `C:\Users\kaust\Proxmark3_latest\client\bike_key_13EC8DEA.bin`.
- [x] **Bike Key (Base) FULLY DUMPED**: Mifare Classic 1K. UID `B3 4E E5 EA`. All default keys. Dump saved to `hf-mf-B34EE5EA-dump.bin`.
- [x] **Fob #2 (Julia's building fob) FULLY DUMPED**: Mifare Classic 1K EV1. UID `14 57 C0 11`. Full dump saved to `C:\Users\kaust\Proxmark3_latest\client\hf-mf-1457C011-dump-001.bin`.
- [x] **Clone Bike Key (Master)**: Wrote UID `13EC8DEA` to Magic Gen1a blank using `hf mf csetblk --blk 0 -d 13EC8DEA980804000408C82307FC8190` (UID-only system, full block write was unstable but block 0 succeeded). DONE & VERIFIED.
- [x] **Clone Bike Key (Base)**: Wrote full dump to Magic Gen1a blank using `hf mf cload -f hf-mf-B34EE5EA-dump.bin`. DONE & VERIFIED (UID `B3 4E E5 EA`).
- [x] **Clone Fob #2 (Julia's)**: Created 2 copies. Wrote UID `1457C011` via `csetblk`, then restored full dump using `hf mf restore --1k -k hf-mf-1457C011-key.bin -f hf-mf-1457C011-dump --ka --force` to Magic Gen1a blanks. DONE & VERIFIED.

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
- **Work Card**: LF HID Corporate 1000 35-bit.
  - **FC**: 1999
  - **CN**: 30669
  - **Raw**: `2af9e0ef9a`
  - **Clone method**: `lf hid clone -r 2af9e0ef9a` to T5577 blank.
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
- **Fob #2 (GF's building fob)**: HF (13.56MHz). Small oval keychain fob, different color from Fob #1.
  - **Type**: Mifare Classic 1K EV1 (Hard PRNG, genuine NXP)
  - **UID**: `14 57 C0 11` (4-byte NUID)
  - **SAK**: `08`, **ATQA**: `00 04`
  - **Block 0**: `14 57 C0 11 92 88 04 00 C8 03 00 20 00 00 00 20`
  - **Keys**: Sector 0 key A: `A0A1A2A3A4A5`, key B: `B578F38A5C61`. Sector 2 key B: `0000014B5C31`. Sectors 3-15: `FFFFFFFFFFFF`. Sector 6: unknown (all zeros, likely unused).
  - **Sector 5 data**: `3030303030303030303030303030303030303030303030303030303000000000` (ASCII "00000...") — access credential
  - **Status**: FULLY DUMPED (sector 6 failed but is all zeros).
  - **Dump**: `C:\Users\kaust\Proxmark3_latest\client\hf-mf-1457C011-dump-001.bin`
  - **Clone method**: `hf mf cload -f hf-mf-1457C011-dump-001.bin` on Magic Gen1a/CUID blank.
  - **Note**: Flat oval fob couples well with PM3 Easy HF antenna — 10/10 reads. Use `hf 14a config --bcc fix --atqa force --rats skip`.

## Persistent Instructions for LLM
- Always check this file for context at the start of a session.
- Update "Current Status" as tasks are completed.
- Log any specific commands that worked for the user in a "Known Working Commands" section.

## Known Working Commands
- **PM3 Launch (COM8)**: `$env:HOME = "C:\Users\kaust\Proxmark3_latest\client\"; $env:QT_PLUGIN_PATH = "C:\Users\kaust\Proxmark3_latest\client\libs\"; $env:QT_QPA_PLATFORM_PLUGIN_PATH = $env:QT_PLUGIN_PATH; $env:PATH = "$env:QT_PLUGIN_PATH;$env:QT_PLUGIN_PATH\shell\;$env:PATH"; $env:MSYSTEM = "MINGW64"; & "C:\Users\kaust\Proxmark3_latest\client\proxmark3.exe" COM8 -c "<COMMAND>"`
- **Apt Key Clone (LF)**: `lf hid clone -r 20068e4ed4` (on T5577 blank on LF antenna)
- **Apt Key Verify**: `lf hid reader`
- **BCC Fix (HF weak coupling)**: `hf 14a config --bcc fix --atqa force --rats skip` — reset with `hf 14a config --std`
- **Bike Key Clone** (on Magic Gen1a blank): `hf mf cload -f bike_key_13EC8DEA.bin`
- **Fob #2 Clone** (on Magic Gen1a/CUID blank): `hf mf cload -f hf-mf-1457C011-dump-001.bin`

## Blank Fob / Blank Card Inventory (2026-02-24)
- **T5577 125kHz LF fobs** (10-pack): ✅ CONFIRMED WORKING. Used one to clone Apt Key 1.
- **Mifare Classic 1K S50 stickers** (10-pack): Regular M1 — NOT Magic/CUID. Block 0 locked. Cannot clone HF keys that need UID change. Only useful for data-only clones where UID doesn't matter.
- **Magic Mifare Classic 1K Gen1a blanks** (ordered for Session 4): ✅ CONFIRMED WORKING. Used two to clone Bike Key and Julia's Key.

## Next Steps
1. **Test Apt Key 1 clone** at apartment door (remember to hold flat against reader for 10+ seconds due to weak/old LF reader).
2. **Test Bike Key clone** at the bike lock.
3. **Test Julia's Key clone** at her building door.
4. **(Optional)** If the Apt Key 1 fob clone continues to struggle at the apartment door, consider ordering **T5577 LF cards** (credit-card size) to improve antenna coupling with the weak reader.
