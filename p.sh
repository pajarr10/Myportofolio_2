mkdir -p ~/.config/autostart

cat > ~/.config/autostart/display-scale.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Display Scale
Exec=xrandr --output eDP-1 --scale 1.2x1.2
X-GNOME-Autostart-enabled=true
EOF