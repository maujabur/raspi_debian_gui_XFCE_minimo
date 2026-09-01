#!/bin/bash
echo "=== 5. CONFIGURANDO PLYMOUTH COM IMAGEM LOCAL ==="

# 5.1 Busca a imagem diretamente na pasta onde o comando está sendo executado
LOCAL_IMAGE="./boot-logo.png"

# Validação: Verifica se o arquivo boot-logo.png realmente existe na pasta atual
if [ ! -f "$LOCAL_IMAGE" ]; then
    echo "ERRO: O arquivo 'boot-logo.png' nao foi encontrado na pasta atual!"
    echo "Por favor, garanta que esta na pasta certa e que o arquivo existe."
    exit 1
fi

# 5.2 Instala as ferramentas visuais e remove as logos do Debian
sudo apt update
sudo apt install -y plymouth plymouth-themes x11-xserver-utils
sudo apt purge -y desktop-base

# 5.3 Sobrescreve o cmdline.txt com os comandos silenciosos ordenados
PARTUUID=$(sudo blkid -s PARTUUID -o value /dev/mmcblk0p2)
echo "console=serial0,115200 console=tty3 loglevel=3 quiet splash plymouth.ignore-serial-consoles rd.systemd.show_status=false systemd.show_status=false rd.udev.log_level=3 logo.nologo vt.global_cursor_default=0 fastboot root=PARTUUID=$PARTUUID rootfstype=ext4 fsck.repair=yes rootwait" | sudo tee /boot/firmware/cmdline.txt

# 5.4 Configura o Framebuffer para forçar a renderização gráfica precoce
sudo mkdir -p /etc/initramfs-tools/conf.d
echo "FRAMEBUFFER=y" | sudo tee /etc/initramfs-tools/conf.d/splash

# 5.5 Força a inclusão dos drivers de vídeo no Ramdisk
sudo sed -i '/vc4/d' /etc/initramfs-tools/modules
sudo sed -i '/v3d/d' /etc/initramfs-tools/modules
echo "vc4" | sudo tee -a /etc/initramfs-tools/modules
echo "v3d" | sudo tee -a /etc/initramfs-tools/modules

# 5.6 Cria a estrutura de pastas nível por nível (garantindo compatibilidade no Lite)
sudo mkdir -p /usr/share/images
sudo mkdir -p /usr/share/images/vendor-logos
sudo mkdir -p /usr/share/plymouth/themes/spinner

# 5.7 Copia o arquivo local com o nome correto descoberto por você
sudo cp "$LOCAL_IMAGE" /usr/share/plymouth/themes/spinner/watermark.png
sudo cp "$LOCAL_IMAGE" /usr/share/images/vendor-logos/logo-text-dev.png
sudo ln -sf /usr/share/images/vendor-logos/logo-text-dev.png /usr/share/plymouth/themes/default.png

# 5.8 Corrige as barras duplas (//) de fábrica do Debian e alinha ao centro
SPINNER_CONF="/usr/share/plymouth/themes/spinner/spinner.plymouth"
sudo sed -i 's|ImageDir=/usr/share/plymouth/themes//spinner|ImageDir=/usr/share/plymouth/themes/spinner|g' $SPINNER_CONF
sudo sed -i 's/HorizontalAlignment=.*/HorizontalAlignment=0.5/g' $SPINNER_CONF
sudo sed -i 's/VerticalAlignment=.*/VerticalAlignment=0.5/g' $SPINNER_CONF
sudo sed -i 's/Watermark=.*/Watermark=watermark/g' $SPINNER_CONF

# 5.9 Configura as propriedades de silêncio no config.txt do firmware
CONFIG="/boot/firmware/config.txt"
sudo sed -i '/disable_splash=/d' $CONFIG
sudo sed -i '/auto_initramfs=/d' $CONFIG
sudo sed -i '/boot_delay=/d' $CONFIG
echo -e "\ndisable_splash=1\nauto_initramfs=1\nboot_delay=0" | sudo tee -a $CONFIG

# 5.10 Define o tema spinner e força a recriação limpa do Ramdisk
sudo plymouth-set-default-theme spinner -R
sudo update-initramfs -c -k all

echo "--------------------------------------------------------"
echo "Script 05 Finalizado com Sucesso e validado!"
echo "--------------------------------------------------------"
