#!/bin/bash
#
# Nome: metodo3.sh
# Descrição:
#   Script responsável pela criação
#   de abreviaturas usando o metodo
#   da metodo 3 (Prefixo + Sufixo)
#
# Autor: Duarte Carvalho
#

abreviaturas_file="$2"
treino_file="$1"

> "$abreviaturas_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(awk 'END {print NR}' "$treino_file")

N_PREFIXO=3
N_SUFIXO=1

declare -A abreviaturas

count=0

while IFS= read -r palavra|| [[ -n "$palavra" ]]; do
	((count += 1))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	
	palavra_len=${#palavra}
	
	if (( palavra_len <= N_PREFIXO + N_SUFIXO )); then
		continue
	fi
	
	sufixo=$N_SUFIXO
	
	while (( sufixo < palavra_len - N_PREFIXO )); do
		
		abreviatura="${palavra:0:N_PREFIXO}${palavra: -sufixo}"
		
		if [[ ! -v "abreviaturas[$abreviatura]" ]]; then
			abreviaturas["$abreviatura"]=1
			echo "$abreviatura : $palavra" >> "$abreviaturas_file"
			break
		fi
		
		((sufixo += 1))
	done
done < "$treino_file"

printf "\n"
