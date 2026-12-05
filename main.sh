#!/bin/bash

echo "Começando a divisão dos dados..."
sleep 1

awk -f separar_dados.awk "./dados/palavras.txt"


echo "Divisão concluida!"


echo "Processando treino.txt"
sleep 1

bash processar_texto.sh

echo "Texto processado"


echo "Começando a contracao.sh"
sleep 1

bash abreviacoes/contracao.sh

echo "Contracao feita!"

echo "Começando truncagem.sh"
sleep 1

bash abreviacoes/truncagem.sh

echo "Truncagem feita!"

echo "Começando metodo3.sh"
sleep 1

bash abreviacoes/metodo3.sh

echo "metodo3 feito"
