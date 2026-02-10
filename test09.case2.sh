#!/bin/bash
PESSOA=$(whoami)
#Esta e uma variavel somente para interacao com o usuario e tambem no arquivo de log
DATA=$(date)
#Esta variavel tambem sera atualizar no arquivo de log dentro da funcao Assembly_device

#A funcao Assembly_device sera responsavel em realizar a montagem do dispositivo de armazenamento
# e gerar log (seja o resultado certo ou nao)

Assembly_device () {
echo -n "$DATA $PESSOA " &>> log; mount -t vfat UUID=349C /mnt/ || mount -t vfat UUID=5698-D123 /mnt/
}
        echo "ola $PESSOA"
        sleep 1
        echo "Vamos preparar o dispositivo para iniciar o backup"
        sleep 1
            Assembly_device
case "$?" in 0)

BACKUP () {
#rsync -rv /home/guilherme/Shell_Scripts /mnt ; umount /mnt
rsync -rv /home/guilherme/Shell_Scripts /mnt ; umount /mnt
}        
        echo "dispositivo pronto para inciar o backup"
        sleep 1
        echo "iniciando backup"
        sleep 1
BACKUP;;
    *)
        echo "dispositivo nao foi encontrado";;
esac