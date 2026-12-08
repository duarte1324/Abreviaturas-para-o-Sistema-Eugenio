#!/bin/bash

echo "Começando a divisão dos dados..."
sleep 1

#awk -f script_separação ficheiro_a_separar 80%_dados 20%_dados
awk -v treino="./dados/treino.txt" -v teste="./dados/teste.txt" -f "./processamento_dados/separar_dados.awk" "./dados/palavras.txt"


echo "Divisão concluida!"


echo "Processando treino.txt"
sleep 1

#bash script_processar_texto ficheiro_a_processar
bash "./processamento_dados/processar_texto.sh" "./dados/treino.txt"

echo "Texto processado"

mkdir -p resultados

echo "Começando a contracao.sh"
sleep 1

#bash script_contracao.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/contracao.sh" "./dados/treino.txt" "./resultados/abreviaturas_contracao.txt"

echo "Contracao feita!"

echo "Começando truncagem.sh"
sleep 1

#bash script_truncagem.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/truncagem.sh" "./dados/treino.txt" "./resultados/abreviaturas_truncagem.txt"

echo "Truncagem feita!"

echo "Começando metodo3.sh"
sleep 1

#bash script_metodo3.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/metodo3.sh" "./dados/treino.txt" "./resultados/abreviaturas_metodo3.txt"

echo "metodo3 feito"

contracao="./resultados/abreviaturas_contracao.txt"
truncagem="./resultados/abreviaturas_truncagem.txt"
metodo3="./resultados/abreviaturas_metodo3.txt"

gawk -f "processamento_dados/substituir.awk" $contracao "./dados/teste.txt" > "./dados/corpus_contracao.txt"

gawk -f "processamento_dados/substituir.awk" $truncagem "./dados/teste.txt" > "./dados/corpus_truncagem.txt"

gawk -f "processamento_dados/substituir.awk" $metodo3 "./dados/teste.txt" > "./dados/corpus_metodo3.txt"


