#!/bin/bash
echo "=== 6. APLICANDO PERSONALIZAÇÃO GRÁFICA DO XFCE ==="

# 6.1 Window Manager: Desativa o Snapping nas bordas e em outras janelas
xfconf-query -c xfwm4 -p /general/snap_to_border -n -t bool -s false
xfwm4-settings --export-to-file /tmp/xfwm4.xml 2>/dev/null # Força gravação

# 6.2 Desktop Background: Estilo nenhum (cor sólida) e cor #0f3212
# Usamos -t uint repetido para mapear os canais RGBA nativos do backend GVariant
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitorHDMI-A-1/workspace0/image-style -n -t int -s 0
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitorHDMI-A-1/workspace0/color-style -n -t int -s 0
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitorHDMI-A-1/workspace0/rgba1 -n -t uint -s 3855 -t uint -s 12850 -t uint -s 4626 -t uint -s 65535

# Fallback genérico caso o driver gráfico mude o nome do monitor ativo
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/image-style -n -t int -s 0
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/color-style -n -t int -s 0
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/rgba1 -n -t uint -s 3855 -t uint -s 12850 -t uint -s 4626 -t uint -s 65535

# 6.3 Desktop Icons: Desmarca Home, File System, Trash e Devices
xfconf-query -c xfce4-desktop -p /desktop-icons/file-icons/show-home -n -t bool -s false
xfconf-query -c xfce4-desktop -p /desktop-icons/file-icons/show-filesystem -n -t bool -s false
xfconf-query -c xfce4-desktop -p /desktop-icons/file-icons/show-trash -n -t bool -s false
xfconf-query -c xfce4-desktop -p /desktop-icons/file-icons/show-removable -n -t bool -s false

# 6.4 Painel: Configura ocultação automática no Painel 1 (Sem apagar os itens)
# Value 2 = Always Autohide (Ocultar sempre)
xfconf-query -c xfce4-panel -p /panels/panel-1/autohide-behavior -n -t int -s 2

# remove o painel 2 (barra inferior/dock) de forma segura se ele existir
xfconf-query -c xfce4-panel -p /panels/panel-2 -r -R 2>/dev/null

# 6.5 Appearance: Define o tema visual para Adwaita-dark
xfconf-query -c xsettings -p /Net/ThemeName -n -t string -s "Adwaita-dark"

# 6.6 Terminal Preferences: Fundo preto, sem barra de menu e sem scrollbar
mkdir -p ~/.config/xfce4/terminal
cat << 'EOF' > ~/.config/xfce4/terminal/terminalrc
[Configuration]
ColorBackground=#000000
ColorForeground=#ffffff
MiscAlwaysShowTabs=FALSE
MiscBell=FALSE
MiscBordersPermissive=FALSE
MiscCursorBlinks=FALSE
MiscCursorShape=TERMINAL_CURSOR_SHAPE_BLOCK
MiscDefaultGeometry=80x24
MiscInheritGeometry=FALSE
MiscMenubarVisible=FALSE
MiscToolbarVisible=FALSE
MiscScrollbarVisible=TERMINAL_SCROLLBAR_NONE
ScrollingLines=1000
EOF

echo "--------------------------------------------------------"
echo "Ajustes estéticos e ocultação de painel aplicados!"
echo "--------------------------------------------------------"
