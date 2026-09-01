#!/bin/bash
echo "=== 3. CONFIGURANDO AUTOLOGIN ==="
CURRENT_USER=$(whoami)
CONFIG_FILE="/etc/lightdm/lightdm.conf"

# Remove linhas antigas de autologin para evitar duplicidade
sudo sed -i '/^autologin-user=/d' $CONFIG_FILE
sudo sed -i '/^autologin-session=/d' $CONFIG_FILE

# Insere as novas configurações abaixo da tag [Seat:*]
sudo sed -i "/^\[Seat:\*\]/a autologin-user=$CURRENT_USER\nautologin-session=xfce" $CONFIG_FILE

echo "Autologin configurado para o usuário: $CURRENT_USER"
