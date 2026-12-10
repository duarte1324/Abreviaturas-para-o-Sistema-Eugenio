#!/bin/bash
#
# Nome: main.sh
# Descrição: 
#    Script principal responsável pela execução
#    do programa de geração e avaliação de abreviaturas.
#
# Autor: Duarte Carvalho
#
set -e

printf "\n***Inicialização do programa de Abreviaturas para o Sistema Eugenio***\n"



printf "\n========Começando a divisão dos dados========\n"; sleep 1

#awk -v treino=ficheiro_treino -v teste=ficheiro_teste -f script_separação ficheiro_a_separar
awk -v treino="./dados/treino.txt" \
    -v teste="./dados/teste.txt" \
    -f "./processamento_dados/separar_dados.awk" \
    "./dados/palavras.txt"
    
printf "Divisão concluida!\n"

printf "\n========Processando os dados para o treino========\n"; sleep 1

#bash script_processar_texto ficheiro_a_processar
bash "./processamento_dados/processar_texto.sh" \
     "./dados/treino.txt"

printf "Processamento concluido!\n"

mkdir -p "./resultados"

printf "\n========Começando a criação de abreviaturas========\n"; sleep 1

printf "\n====Execução de contracao.sh====\n"; sleep 1

#bash script_contracao.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/contracao.sh" \
     "./dados/treino.txt" \
     "./resultados/abreviaturas_contracao.txt"

printf "\nContracao concluida!\n"

printf "\n====Execução de truncagem.sh====\n"; sleep 1

#bash script_truncagem.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/truncagem.sh" \
     "./dados/treino.txt" \
     "./resultados/abreviaturas_truncagem.txt"

printf "\nTruncagem concluida!\n"

printf "\n====Execução de metodo3.sh====\n"; sleep 1

#bash script_metodo3.sh dados_a_usar ficheiro_abreviacoes
bash "abreviacoes/metodo3.sh" \
     "./dados/treino.txt" \
     "./resultados/abreviaturas_metodo3.txt"
     
printf "\nMetodo 3 concluido!\n"


contracao="./resultados/abreviaturas_contracao.txt"
truncagem="./resultados/abreviaturas_truncagem.txt"
metodo3="./resultados/abreviaturas_metodo3.txt"

resultado_contracao="./resultados/contracao_resultados.txt"
resultado_truncagem="./resultados/truncagem_resultados.txt"
resultado_metodo3="./resultados/metodo3_resultados.txt"

printf "\n========Começando a analise das abreviaturas========\n"; sleep 1

#gawk -f ficheiro_a_executar abreviaturas ficheiro_substituir ficheiro_estatisticas > corpus_abreviaturas
gawk -f "processamento_dados/estudar.awk" \
     "$contracao" \
     "./dados/teste.txt" \
     "$resultado_contracao" > \
     "./dados/corpus_contracao.txt"
     
#gawk -f ficheiro_a_executar abreviaturas ficheiro_substituir ficheiro_estatisticas > corpus_abreviaturas
gawk -f "processamento_dados/estudar.awk" \
     "$truncagem" \
     "./dados/teste.txt" \
     "$resultado_truncagem" > \
     "./dados/corpus_truncagem.txt"

#gawk -f ficheiro_a_executar abreviaturas ficheiro_substituir ficheiro_estatisticas > corpus_abreviaturas
gawk -f "processamento_dados/estudar.awk" \
     "$metodo3" \
     "./dados/teste.txt" \
     "$resultado_metodo3" > \
     "./dados/corpus_metodo3.txt"

printf "\n======== CONTRAÇÃO ========\n"; sleep 1

cat "$resultado_contracao"

printf "\n======== TRUNCAGEM ========\n"; sleep 1

cat "$resultado_truncagem"

printf "\n======== METODO 3 ========\n"; sleep 1

cat "$resultado_metodo3"

printf "\nPrograma concluido!\n"
