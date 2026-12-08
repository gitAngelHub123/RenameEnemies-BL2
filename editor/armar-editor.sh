#!/bin/sh
# Arma la carpeta RenombrarEnemigos_Editor con el Python OFICIAL portátil de python.org (firmado por la PSF)
# + tkinter/Tcl/Tk sacados del instalador oficial (Wine aparte ~/.local/share/wine-editor-build, C:\py312).
# Sin PyInstaller: así los antivirus no lo marcan como sospechoso.
set -e
EMBED=${1:?"uso: armar-editor.sh python-3.12.10-embed-amd64.zip [destino]"}
DEST=${2:-dist/RenombrarEnemigos_Editor}
P=$HOME/.local/share/wine-editor-build/drive_c/py312
rm -rf "$DEST"; mkdir -p "$DEST/python/tcl"
unzip -q "$EMBED" -d "$DEST/python"
cp "$P/DLLs/_tkinter.pyd" "$P/DLLs/tcl86t.dll" "$P/DLLs/tk86t.dll" "$P/DLLs/zlib1.dll" "$DEST/python/"
cp -r "$P/Lib/tkinter" "$DEST/python/"; rm -rf "$DEST/python/tkinter/__pycache__" "$DEST/python/tkinter/test"
cp -r "$P/tcl/tcl8.6" "$P/tcl/tk8.6" "$DEST/python/tcl/"
cp "$(dirname "$0")/EditorEnemigos.py" "$DEST/"
echo "Listo: $DEST"
