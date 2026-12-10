#!/bin/bash
#
# Nome: truncagem.sh
# Descrição:
#   Script responsável pela criação
#   de abreviaturas usando o metodo
#   da truncagem
#
# Autor: Duarte Carvalho
#

abreviaturas_file="$2"
treino_file="$1"

> "$abreviaturas_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0
n_palavras=$(awk 'END {print NR}' "$treino_file")

declare -A abreviaturas

COMPRIMENTO_MINIMO=3

while IFS= read -r palavra|| [[ -n "$palavra" ]]; do
	((count += 1))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	palavra_len=${#palavra}
	if (( palavra_len <= $COMPRIMENTO_MINIMO )); then
		continue
	fi
	comprimento=$((COMPRIMENTO_MINIMO))
	
	while (( comprimento < palavra_len )); do
	
		abreviacao="${palavra:0:comprimento}"
		
		if [[ ! -v "abreviaturas[$abreviacao]" ]]; then	
			abreviaturas["$abreviacao"]=1
			echo "$abreviacao : $palavra" >> "$abreviaturas_file"
			break
		fi
		
		((comprimento++))
	done
	
done < "$treino_file"

printf "\n"
