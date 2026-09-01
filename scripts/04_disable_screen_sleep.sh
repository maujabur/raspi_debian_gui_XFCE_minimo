#!/bin/bash
echo "=== 4. DESATIVANDO PROTEÇÃO E DESLIGAMENTO DE TELA ==="

# 4.1 Configurações do XFCE (Criando as propriedades ausentes)
xfconf-query -c xfce4-screensaver -p /lock-on-screen-blank -n -t bool -s false
xfconf-query -c xfce4-screensaver -p /screensaver-enabled -n -t bool -s false
xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/blank-on-ac -n -t int -s 0
xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/dpms-on-ac-off -n -t int -s 0
xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/dpms-on-ac-sleep -n -t int -s 0

# 4.2 Script de Inicialização Autostart (X11 no nível de Usuário)
mkdir -p ~/.config/autostart
cat << 'EOF' > ~/.config/autostart/no-blank.desktop
[Desktop Entry]
Type=Application
Name=Disable Screen Blanking
Exec=xset s off && xset s noblank && xset -dpms
Terminal=false
NoDisplay=true
EOF

# 4.3 Injeção Global no xinitrc (Garantia física do X11)
XINIT_RC="/etc/X11/xinit/xinitrc"
# Adiciona os comandos xset logo após a primeira linha (#!/bin/sh)
sudo sed -i '/#!\/bin\/sh/a xset s off\nxset s noblank\nxset -dpms' $XINIT_RC

# 4.4 Configuração do comando do Servidor X no LightDM
LIGHTDM_CONF="/etc/lightdm/lightdm.conf"
sudo sed -i '/^#xserver-command=X/c\xserver-command=X -s 0 -dpms' $LIGHTDM_CONF
sudo sed -i '/^xserver-command=X/c\xserver-command=X -s 0 -dpms' $LIGHTDM_CONF

echo "Bloqueio de suspensão de tela finalizado com sucesso!"
