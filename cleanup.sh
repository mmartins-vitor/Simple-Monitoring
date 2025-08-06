#!/bin/bash

echo "Removendo Netdata..."

# Tenta parar o processo manualmente (compatível com WSL)
pkill netdata 2>/dev/null

# Tenta encontrar o desinstalador oficial
UNINSTALLER_PATH=$(sudo find / -name netdata-uninstaller.sh 2>/dev/null | head -n 1)

if [ -n "$UNINSTALLER_PATH" ]; then
    echo "Executando desinstalador localizado em: $UNINSTALLER_PATH"
    sudo bash "$UNINSTALLER_PATH" --yes
else
    curl https://get.netdata.cloud/kickstart.sh > /tmp/netdata-kickstart.sh && sh /tmp/netdata-kickstart.sh --uninstall
fi

echo "Processo de remoção finalizado."
