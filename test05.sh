#!/bin/bash
#Vamos usar a opcao $( ) e a funcao
PESSOA=$(whoami)
listar_pasta () {
ls;
}
	echo "ola $PESSOA Vamos preparar para listar sua pasta atual"
	sleep 2
listar_pasta
