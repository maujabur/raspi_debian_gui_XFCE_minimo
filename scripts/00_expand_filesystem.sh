#!/bin/bash
echo "=== 0. EXPANDINDO O SISTEMA DE ARQUIVOS ==="

# Alerta o sistema para expandir a partição no próximo boot
sudo raspi-config --expand-rootfs

echo "--------------------------------------------------------"
echo "A partição foi agendada para expansão!"
echo "O Raspberry Pi precisa reiniciar AGORA para aplicar."
echo "Após reiniciar, continue executando o script 01."
echo "--------------------------------------------------------"

sleep 3
sudo reboot
