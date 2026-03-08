#!/usr/bin/env bash

echo "⚡ Fast Copy Tool"

OS="$(uname)"

echo "Detected OS: $OS"

# -------------------------
# Function to open folder
# -------------------------

open_folder() {
    DIR="$1"

    if [[ "$OS" == "Linux" ]]; then
        xdg-open "$DIR" >/dev/null 2>&1 &

    elif [[ "$OS" == "Darwin" ]]; then
        open "$DIR"

    elif [[ "$OS" == *"MINGW"* || "$OS" == *"MSYS"* || "$OS" == *"CYGWIN"* ]]; then
        explorer "$DIR"

    fi
}

# -------------------------
# Folder Selection
# -------------------------

if [[ "$OS" == "Linux" ]]; then

    if command -v zenity >/dev/null 2>&1; then
        SRC=$(zenity --file-selection --directory --title="Select Source Folder")
        DST=$(zenity --file-selection --directory --title="Select Destination Folder")
    else
        echo "Zenity not installed. Falling back to CLI."
        read -p "Enter source folder: " SRC
        read -p "Enter destination folder: " DST
    fi

elif [[ "$OS" == "Darwin" ]]; then

    SRC=$(osascript -e 'POSIX path of (choose folder with prompt "Select Source Folder")')
    DST=$(osascript -e 'POSIX path of (choose folder with prompt "Select Destination Folder")')

elif [[ "$OS" == *"MINGW"* || "$OS" == *"MSYS"* || "$OS" == *"CYGWIN"* ]]; then

    SRC=$(powershell -NoProfile -Command \
    "Add-Type -AssemblyName System.Windows.Forms; \
    \$f=New-Object System.Windows.Forms.FolderBrowserDialog; \
    \$f.Description='Select Source Folder'; \
    \$f.ShowDialog() | Out-Null; \
    \$f.SelectedPath")

    DST=$(powershell -NoProfile -Command \
    "Add-Type -AssemblyName System.Windows.Forms; \
    \$f=New-Object System.Windows.Forms.FolderBrowserDialog; \
    \$f.Description='Select Destination Folder'; \
    \$f.ShowDialog() | Out-Null; \
    \$f.SelectedPath")

else
    echo "Unsupported OS"
    exit 1
fi

echo ""
echo "Source: $SRC"
echo "Destination: $DST"
echo ""

# -------------------------
# Open folders before copy
# -------------------------

echo "Opening folders..."
open_folder "$SRC"
open_folder "$DST"

# -------------------------
# Copy Logic
# -------------------------

if [[ "$OS" == "Linux" || "$OS" == "Darwin" ]]; then

    echo "Using rsync for fast copy..."
    rsync -ah --info=progress2 --partial "$SRC"/ "$DST"/

elif [[ "$OS" == *"MINGW"* || "$OS" == *"MSYS"* || "$OS" == *"CYGWIN"* ]]; then

    echo "Using robocopy for fast copy..."
    robocopy "$SRC" "$DST" /E /MT:64 /R:1 /W:1 /TEE

fi

echo ""
echo "✅ Copy Completed"

# -------------------------
# Open destination after copy
# -------------------------

open_folder "$DST"