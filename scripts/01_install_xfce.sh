#!/bin/bash
echo "=== 1. INSTALANDO O XFCE E X11 ==="
sudo apt update
sudo apt upgrade -y
sudo apt install -y xorg xfce4 xfce4-goodies lightdm x11-xserver-utils
echo "Instalação concluída!"
