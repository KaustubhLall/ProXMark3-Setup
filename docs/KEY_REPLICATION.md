# Key Replication Guide

This guide covers the basics of identifying and cloning RFID tags using the Proxmark3 client.

## Workflow Overview
1. **Search**: Identify the type of tag (Low Frequency vs High Frequency).
2. **Read/Dump**: Extract the data from the source tag.
3. **Simulate (Optional)**: Test if the data works before writing.
4. **Write/Clone**: Write the data to a blank rewritable tag.

---

## 1. Identification (Search)
Place the card/fob on the antenna.

### Auto-Detect
```bash
auto
```
This attempts to detect identifying features of the tag.

### Low Frequency (LF) Search
Common for older apartment fobs, HID cards, etc. (125kHz).
```bash
lf search
```

### High Frequency (HF) Search
Common for credit cards, transit passes, newer building access (13.56MHz).
```bash
hf search
```

---

## 2. Low Frequency (LF) Cloning

### **Your Apartment Key (HID Prox)**
**Type**: HID H10301 26-bit
**Data**: FC: 71, CN: 10090
**Raw ID**: `20068e4ed4`

**To Clone this to a new T5577 fob:**
1. Place the **NEW BLANK** fob on the antenna.
2. Run this command:
   ```bash
   lf hid clone -r 20068e4ed4
   ```
3. Verify it worked by searching again:
   ```bash
   lf search
   ```
   (It should show the same "HID Prox ID found" details).

---

### Generic Examples
*Example: Cloning an EM410x tag (very common generic fob).*

1. **Read & Decode**:
   ```bash
   lf search
   ```
   *Note the ID output, e.g., `[+] EM 410x ID 1234567890`.*

2. **Write to T5577 (Blank Tag)**:
   Most cheap rewritable LF fobs are T5577 chips. They can emulate many LF formats.
   ```bash
   # Replace '1234567890' with the ID found in step 1
   lf em 410x clone --id 1234567890
   ```

*Example: Cloning an HID Prox card.*
1. **Read**:
   ```bash
   lf search
   ```
   *Note the raw hex or facility code/card number.*

2. **Clone to T5577**:
   ```bash
   # Clone using the raw hex identifier detected
   lf hid clone -r <RAW_HEX_DATA>
   ```

---

## 3. High Frequency (HF) Cloning
*Note: HF is more complex due to encryption (Mifare Classic, etc.).*

### Mifare Classic (1k/4k)
1. **Search**:
   ```bash
   hf search
   ```

2. **Check Keys (Chk)**:
   Mifare sectors are protected by keys (A and B). You need to find them.
   ```bash
   hf mf chk * ?
   ```
   *(This checks default keys against all sectors).*

3. **Nested Attack (if some keys found)**:
   If default keys work for some sectors but not others, use the 'nested' attack.
   ```bash
   hf mf nested 1 0 A <KNOWN_KEY> d
   ```

4. **Dump Data**:
   Once all keys are found:
   ```bash
   hf mf dump
   ```
   *This saves a `.bin` file/json to your client folder.*

5. **Restore/Write to Magic Card (Gen1a / UID Changeable)**:
   If you have a "Magic" Mifare card (Gen1a) where block 0 is writable:
   ```bash
   hf mf cload -f <DUMP_FILE.bin>
   ```

---

## Glossary
- **LF**: Low Frequency (125 kHz). Antennas usually circular or cylindrical.
- **HF**: High Frequency (13.56 MHz). Antennas usually flat traces.
- **T5577**: A common rewritable LF chip that can emulate many standards.
- **Magic Card (Gen1a/Gen2)**: Special HF cards that allow rewriting the manufacturer block (UID).
