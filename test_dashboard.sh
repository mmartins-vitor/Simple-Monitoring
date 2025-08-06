#! /bin/bash

echo "Gerando carga na CPU por 30 segundos"
yes > /dev/null &
PID=$!
sleep 30
kill  $PID

echo "Carga finalizada. Verifique o dashboard do Netdata!"
