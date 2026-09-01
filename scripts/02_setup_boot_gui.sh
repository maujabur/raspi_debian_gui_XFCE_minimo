#!/bin/bash
echo "=== 2. CONFIGURANDO BOOT EM MODO GRÁFICO ==="
# Ativa o LightDM como gerenciador padrão
sudo systemctl set-default graphical.target
sudo systemctl enable lightdm
echo "Boot gráfico configurado!"
