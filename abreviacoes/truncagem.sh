#!/bin/bash

abreviaturas_file="$2"
treino_file="$1"

> "$abreviaturas_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0
n_palavras=$(awk 'END {print NR}' "$treino_file")

declare -A usadas

COMPRIMENTO_MINIMO=3

while read palavra; do
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	palavra_len=${#palavra}
	if [ $palavra_len -le $COMPRIMENTO_MINIMO ]; then
		continue
	fi
	comprimento=$((COMPRIMENTO_MINIMO + 1))
	econtrada=false
	
	while (( comprimento <= palavra_len )); do
	
		abreviacao="${palavra:0:comprimento}"
		
		if [[ -z "${usadas[$abreviacao]+x}" ]]; then	
			usadas["$abreviacao"]=1
			echo "$abreviacao : $palavra" >> "$abreviaturas_file"
			
			econtrada=true
			break
		fi
		
		((comprimento++))
	done
	
done < "$treino_file"

printf "\n"
