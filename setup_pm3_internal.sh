#!/bin/bash

# This script is meant to be run INSIDE the ProxSpace shell.
# Move this file to your ProxSpace/pm3 folder or run it from there.

echo "--- Proxmark3 (Iceman) Automated Setup ---"

# 1. Update pacman (package manager) - usually handled by runme64 but good to ensure
# pacman -Sy

# 2. Clone the repo
if [ -d "proxmark3" ]; then
    echo "proxmark3 folder already exists. Pulling latest..."
    cd proxmark3
    git pull
else
    echo "Cloning RfidResearchGroup/proxmark3..."
    git clone https://github.com/RfidResearchGroup/proxmark3.git
    cd proxmark3
fi

# 3. Clean and Build
echo "Cleaning previous builds..."
make clean

echo "Building Client and Firmware (Generic Platform)..."
# If you have an RDV4, you might need to change this. 
# For "Easy" (cheap generic ones), PM3GENERIC is usually default or PLATFORM=PM3GENERIC
make -j8 all

echo "--- Build Complete ---"
echo "To flash your device (First time):"
echo "1. Connect Proxmark3"
echo "2. Find COM port (e.g., COM3)"
echo "3. Run: ./pm3-flash-all -p COM3"
echo ""
echo "To run the client:"
echo "Run: ./pm3 -p COM3"
