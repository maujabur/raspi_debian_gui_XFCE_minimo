# Raspberry Pi 4 - Sistema de Vídeo Customizado (XFCE + X11 Minimal)

Este repositório contém a esteira de automação para transformar o **Raspberry Pi OS Lite (64-bit)** em um sistema operacional minimalista, focado em performance para reprodução de vídeo em baixo nível (C++, SDL2, FFmpeg). 

O sistema é **100% livre de telemetria, pop-ups de atualização, descanso de tela ou hibernação**, contando com uma inicialização gráfica customizada e limpa.

## 📁 Estrutura de Pastas

```text
.
├── README.md               # Este arquivo de instruções
└── scripts/                # Pasta de automação (copiada para a partição de boot)
    ├── boot-logo.png       # Sua imagem de boot customizada (PNG quadrada, ex: 512x512)
    ├── 00_expand_filesystem.sh
    ├── 01_install_xfce.sh
    ├── 02_setup_boot_gui.sh
    ├── 03_setup_autologin.sh
    ├── 04_disable_screen_sleep.sh
    └── 05_clean_boot_splash.sh
    └── 06_xfce_customization.sh
```

---

## 🚀 Como Instalar (Passo a Passo)

### 1. Preparação do Cartão SD
1. Grave o **Raspberry Pi OS Lite (64-bit)** no seu cartão SD utilizando o *Raspberry Pi Imager*.
2. Assim que a gravação terminar, abra a partição de boot do cartão SD no seu computador (ela aparecerá como uma unidade de disco removível).
3. Copie a pasta **`scripts/`** deste projeto inteira para a **raiz** dessa partição de boot.
4. Insira o cartão no Raspberry Pi 4 e ligue o aparelho.

### 2. Execução dos Scripts no Raspberry Pi
Após o primeiro boot, faça login no terminal do Raspberry Pi. A pasta que você copiou estará acessível no caminho `/boot/firmware/scripts/` (ou `/boot/scripts/` dependendo da versão).

Execute os seguintes comandos para dar permissão e iniciar a automação:

```bash
# 1. Acesse a pasta dos scripts
cd /boot/firmware/scripts/

# 2. Dê permissão de execução para todos os arquivos
chmod +x *.sh

# 3. Execute o Script 00 (Obrigatório primeiro)
./00_expand_filesystem.sh
```
> ⚠️ **Nota:** O Script 00 vai expandir o armazenamento do cartão SD e **reiniciar o Raspberry Pi automaticamente**. 

Após o reinício, faça login novamente, volte à pasta e execute o restante dos scripts em sequência:

```bash
cd /boot/firmware/scripts/
./01_install_xfce.sh
./02_setup_boot_gui.sh
./03_setup_autologin.sh
./04_disable_screen_sleep.sh
./05_clean_boot_splash.sh
./06_xfce_customization.sh
```

Ao final do Script 05, dê um comando de reinício final:
```bash
sudo reboot
```

---

## 🛠️ O que cada script faz?

* **`00_expand_filesystem.sh`**: Força a expansão da partição do Linux para ocupar 100% do tamanho do cartão SD (evita erros de falta de espaço).
* **`01_install_xfce.sh`**: Instala o servidor gráfico X11, o gerenciador LightDM e uma interface XFCE extremamente leve e limpa.
* **`02_setup_boot_gui.sh`**: Configura o sistema operacional para iniciar direto no ambiente de janelas gráfico em vez do terminal de texto.
* **`03_setup_autologin.sh`**: Detecta o usuário atual e configura o LightDM para pular a tela de senha, entrando direto na área de trabalho.
* **`04_disable_screen_sleep.sh`**: Aplica travas físicas no XFCE, no LightDM e na raiz do X11 para impedir terminantemente que a tela apague, hiberne ou ative protetores de tela (essencial para totens e players de vídeo).
* **`05_clean_boot_splash.sh`**: Remove a tela arco-íris de fábrica, oculta as mensagens de texto de carregamento (`[ OK ]`), corrige bugs de caminhos do Debian 13 e ativa o motor gráfico Plymouth para exibir a imagem `boot-logo.png` centralizada com um indicador de carregamento giratório.
* **`06_xfce_customization.sh`** : Transforma a interface gráfica em um modo Kiosk industrial. Desativa o alinhamento magnético de janelas (*window snapping*), define o fundo do desktop como uma cor sólida escura (`#0f3212`), remove todos os ícones nativos da área de trabalho, remove a barra/dock inferior (painel 2), ativa a ocultação automática permanente do painel superior e altera o tema do sistema para `Adwaita-dark`. Também limpa e otimiza as preferências do terminal XFCE (fundo preto e sem barras de rolagem).
