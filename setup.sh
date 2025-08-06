#!/bin/bash

echo "Instalando Netdata...."
bash <(curl -Ss https://get.netdata.cloud/kickstart.sh) --dont-wait

echo "Configurando alerta de CPU..."
CONFIG_FILE="/etc/netdata/health.d/cpu.conf"

if [ -f "$CONFIG_FILE" ]; then
    sudo sed -i 's/warn: \$this >.*/warn: \$this > 80/' $CONFIG_FILE
    sudo sed -i 's/crit: \$this >.*/crit: \$this > 90/' $CONFIG_FILE
    echo "Alertas de CPU atualizados."
else
    echo "Arquivo cpu.conf não encontrado. Criando configuração mínima..."
    sudo mkdir -p /etc/netdata/health.d
    sudo tee $CONFIG_FILE > /dev/null <<EOF
alarm: cpu_usage_high
on: system.cpu
lookup: average -1m percentage
every: 10s
warn: \$this > 80
crit: \$this > 90
info: CPU usage is too high
EOF
fi

echo "Reinicialização do serviço não necessária no WSL. Verifique o dashboard manualmente."
echo "Netdata instalado e configurado com sucesso!"
