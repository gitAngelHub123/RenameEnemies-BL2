#!/bin/sh
# Arma EditorEnemigos.exe con el Python de Windows del Wine aparte
export WINEPREFIX=$HOME/.local/share/wine-editor-build WINEDEBUG=-all
W=$HOME/.local/share/Steam/compatibilitytools.d/GE-Proton9-22/files/bin/wine
cd "$(dirname "$0")" && $W "C:\\py312\\python.exe" -m PyInstaller --onedir --windowed --noupx --name EditorEnemigos --noconfirm --distpath dist --workpath /tmp/build-editor EditorEnemigos.py
