#!/bin/bash
echo "=== 6. APLICANDO PERSONALIZAÇÃO GRÁFICA DO XFCE ==="

# 6.1 Rastreia a pasta atual e valida se a imagem do desktop existe
DIR="$( cd "$( dirname "${BASH_SOURCE}" )" && pwd )"
LOCAL_WALLPAPER="$DIR/desktop-wallpaper.png"

if [ ! -f "$LOCAL_WALLPAPER" ]; then
    echo "ERRO: O arquivo 'desktop-wallpaper.png' nao foi encontrado na pasta atual!"
    echo "Por favor, coloque a sua imagem de fundo na mesma pasta do script."
    exit 1
fi

# Copia a sua imagem para a pasta global de backgrounds do sistema
sudo mkdir -p /usr/share/backgrounds/custom
sudo cp "$LOCAL_WALLPAPER" /usr/share/backgrounds/custom/my-background.png
FINAL_WALLPAPER="/usr/share/backgrounds/custom/my-background.png"

# 6.2 Window Manager: Desativa o Snapping nas bordas e em outras janelas
xfconf-query -c xfwm4 -p /general/snap_to_border -n -t bool -s false 2>/dev/null
xfconf-query -c xfwm4 -p /general/snap_to_windows -n -t bool -s false 2>/dev/null

# 6.3 Desktop Background & Icons: Sobrescreve o XML forçando a sua imagem
# Desligamos o xfconfd temporariamente para ele não reescrever o lixo de cache
pkill xfconfd 2>/dev/null
mkdir -p ~/.config/xfce4/xfconf/xfce-perchannel-xml/

cat << EOF > ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <!-- Aplica o caminho para todos os mapeamentos de monitores possiveis do Pi 4 -->
      <property name="monitorHDMI-A-1" type="empty">
        <property name="workspace0" type="empty">
          <property name="image-style" type="int" value="1"/>
          <property name="last-image" type="string" value="$FINAL_WALLPAPER"/>
        </property>
      </property>
      <property name="monitorHDMI-1" type="empty">
        <property name="workspace0" type="empty">
          <property name="image-style" type="int" value="1"/>
          <property name="last-image" type="string" value="$FINAL_WALLPAPER"/>
        </property>
      </property>
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="image-style" type="int" value="1"/>
          <property name="last-image" type="string" value="$FINAL_WALLPAPER"/>
        </property>
      </property>
    </property>
  </property>
  <property name="desktop-icons" type="empty">
    <property name="file-icons" type="empty">
      <property name="show-home" type="bool" value="false"/>
      <property name="show-filesystem" type="bool" value="false"/>
      <property name="show-trash" type="bool" value="false"/>
      <property name="show-removable" type="bool" value="false"/>
    </property>
  </property>
</channel>
EOF

# 6.4 Painel: Configura ocultação automática no Painel 1 e remove Painel 2
xfconf-query -c xfce4-panel -p /panels/panel-1/autohide-behavior -n -t int -s 2 2>/dev/null
xfconf-query -c xfce4-panel -p /panels/panel-2 -r -R 2>/dev/null

# 6.5 Appearance: Define o tema visual para Adwaita-dark
xfconf-query -c xsettings -p /Net/ThemeName -n -t string -s "Adwaita-dark" 2>/dev/null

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
echo "Ajustes esteticos concluidos!"
echo "O Raspberry Pi precisa reiniciar para aplicar a imagem."
echo "--------------------------------------------------------"
