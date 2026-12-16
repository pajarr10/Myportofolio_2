
mkdir -p ~/.config/conky ~/.config/autostart

cat > ~/.config/conky/conky.conf <<'EOF'
conky.config = {
    alignment = 'top_right',
    background = true,
    update_interval = 1,
    total_run_times = 0,

    own_window = true,
    own_window_type = 'desktop',
    own_window_transparent = true,
    own_window_argb_visual = true,
    own_window_argb_value = 0,
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',

    double_buffer = true,
    draw_shades = false,
    draw_outline = false,
    draw_borders = false,

    use_xft = true,
    font = 'DejaVu Sans Mono:size=9',
    default_color = '00ff99',
    color1 = 'ffffff',
    color2 = '00cc77',
    color3 = '888888',

    gap_x = 35,
    gap_y = 45,
    minimum_width = 400,
    maximum_width = 400,

    cpu_avg_samples = 2,
    net_avg_samples = 2,
    no_buffers = true,
    uppercase = false,
};

conky.text = [[
${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}${font DejaVu Sans Mono:size=25}${time %H:%M}${font}
${color2}${time %A, %d %B %Y}
${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

${color1}SYSTEM INFORMATION
${color2}HOST       ${color1}${nodename}
${color2}OS         ${color1}${sysname}
${color2}KERNEL     ${color1}${kernel}
${color2}UPTIME     ${color1}${uptime}

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}PROCESSOR
${color2}CPU        ${color1}${cpu}% ${color2}${cpubar 7}
${color2}FREQUENCY  ${color1}${freq_g} GHz
${color2}PROCESSES  ${color1}${processes}

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}MEMORY
${color2}RAM        ${color1}$mem / $memmax
${color2}USAGE      ${color1}${memperc}% ${color2}${membar 7}
${color2}SWAP       ${color1}$swap / $swapmax

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}STORAGE
${color2}ROOT       ${color1}${fs_used /} / ${fs_size /}
${color2}USAGE      ${color1}${fs_used_perc /}% ${color2}${fs_bar 7 /}

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}NETWORK
${color2}DOWNLOAD   ${color1}${downspeed}
${color2}UPLOAD     ${color1}${upspeed}
${color2}TOTAL DOWN ${color1}${totaldown}
${color2}TOTAL UP   ${color1}${totalup}

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}RUNNING PROCESSES
${color2}${top name 1}${color1} ${top cpu 1}%
${color2}${top name 2}${color1} ${top cpu 2}%
${color2}${top name 3}${color1} ${top cpu 3}%

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color1}VOID LINUX
${color2}DESKTOP    ${color1}XFCE
${color2}MONITOR    ${color1}CONKY
${color2}STATUS     ${color1}ONLINE

${color2}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${color3}P4JAR SYSTEM MONITOR
]];
EOF

cat > ~/.config/autostart/conky.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Conky HUD
Comment=System Monitor
Exec=conky -c /home/pajar/.config/conky/conky.conf
Terminal=false
X-GNOME-Autostart-enabled=true
EOF

pkill conky 2>/dev/null
conky -c ~/.config/conky/conky.conf >/dev/null 2>&1 &
