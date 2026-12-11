#!/data/data/com.termux/files/usr/bin/bash
# Catppuccin theme installer for Termux
# Themes converted from https://github.com/catppuccin/konsole

set -e

TERMUX_DIR="$HOME/.termux"
TARGET="$TERMUX_DIR/colors.properties"

write_theme() {
    case "$1" in
        mocha)
            cat > "$TARGET" <<'EOF'
# Catppuccin Mocha for Termux
background=#1e1e2e
foreground=#cdd6f4
cursor=#f5e0dc

color0=#45475a
color1=#f38ba8
color2=#a6e3a1
color3=#f9e2af
color4=#89b4fa
color5=#f5c2e7
color6=#94e2d5
color7=#a6adc8
color8=#585b70
color9=#f37799
color10=#89d88b
color11=#ebd391
color12=#74a8fc
color13=#f2aede
color14=#6bd7ca
color15=#bac2de
EOF
            ;;
        macchiato)
            cat > "$TARGET" <<'EOF'
# Catppuccin Macchiato for Termux
background=#24273a
foreground=#cad3f5
cursor=#f4dbd6

color0=#494d64
color1=#ed8796
color2=#a6da95
color3=#eed49f
color4=#8aadf4
color5=#f5bde6
color6=#8bd5ca
color7=#a5adcb
color8=#5b6078
color9=#ec7486
color10=#8ccf7f
color11=#e1c682
color12=#78a1f6
color13=#f2a9dd
color14=#63cbc0
color15=#b8c0e0
EOF
            ;;
        frappe)
            cat > "$TARGET" <<'EOF'
# Catppuccin Frappe for Termux
background=#303446
foreground=#c6d0f5
cursor=#f2d5cf

color0=#51576d
color1=#e78284
color2=#a6d189
color3=#e5c890
color4=#8caaee
color5=#f4b8e4
color6=#81c8be
color7=#a5adce
color8=#626880
color9=#e67172
color10=#8ec772
color11=#d9ba73
color12=#7b9ef0
color13=#f2a4db
color14=#5abfb5
color15=#b5bfe2
EOF
            ;;
        latte)
            cat > "$TARGET" <<'EOF'
# Catppuccin Latte for Termux
background=#eff1f5
foreground=#4c4f69
cursor=#dc8a78

color0=#5c5f77
color1=#d20f39
color2=#40a02b
color3=#df8e1d
color4=#1e66f5
color5=#ea76cb
color6=#179299
color7=#acb0be
color8=#6c6f85
color9=#de293e
color10=#49af3d
color11=#eea02d
color12=#456eff
color13=#fe85d8
color14=#2d9fa8
color15=#bcc0cc
EOF
            ;;
    esac
}

mkdir -p "$TERMUX_DIR"

choice="$1"
if [ -z "$choice" ]; then
    echo "Catppuccin for Termux"
    echo
    echo "  1) Mocha"
    echo "  2) Macchiato"
    echo "  3) Frappe"
    echo "  4) Latte"
    echo
    printf "Choose a flavor [1-4]: "
    read -r choice
fi

case "$choice" in
    1|mocha)     flavor=mocha ;;
    2|macchiato) flavor=macchiato ;;
    3|frappe)    flavor=frappe ;;
    4|latte)     flavor=latte ;;
    *) echo "Invalid choice: $choice"; exit 1 ;;
esac

if [ -f "$TARGET" ]; then
    cp "$TARGET" "$TARGET.bak"
    echo "Existing colors.properties backed up to colors.properties.bak"
fi

write_theme "$flavor"

if command -v termux-reload-settings >/dev/null 2>&1; then
    termux-reload-settings
fi

echo "Catppuccin $flavor applied."
echo "If colors do not change, restart Termux."
