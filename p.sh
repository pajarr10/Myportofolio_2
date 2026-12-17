mkdir -p ~/.local/bin ~/.config/autostart

cat > ~/.local/bin/display-fix.sh <<'EOF'
#!/bin/sh

sleep 3

xrandr --output eDP-1 --scale 1.4x1.4

xfconf-query -c xfce4-desktop \
-p /backdrop/screen0/monitor-eDP-1/workspace0/last-image \
-s "$HOME/Pictures/wallpaper.jpg"
EOF

chmod +x ~/.local/bin/display-fix.sh

cat > ~/.config/autostart/display-fix.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Display Fix
Exec=sh -c "$HOME/.local/bin/display-fix.sh"
Terminal=false
EOF