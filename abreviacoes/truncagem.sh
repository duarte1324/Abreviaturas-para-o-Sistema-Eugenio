#!/bin/bash

abreviaturas_file="./abreviacoes/resultados/abreviaturas_truncagem.txt"
perdidas_file="./abreviacoes/resultados/truncagem_perdidas.txt"
treino_file="./dados/treino.txt"

> "$abreviaturas_file"
> "$perdidas_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0
n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

COMPRIMENTO_MINIMO=3

while read palavra; do
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	palavra_len=${#palavra}
	if [ $palavra_len -le $COMPRIMENTO_MINIMO ]; then
		echo "NONE : $palavra" >> "$perdidas_file"
	else
		comprimento=$((COMPRIMENTO_MINIMO + 1))
		abreviacao="${palavra:0:comprimento}"
		existe=$(grep "$abreviacao" "$abreviaturas_file" | wc -l)

		while [ $existe -ne 0 ]; do
			((comprimento++))
			if [ $comprimento -gt $palavra_len ]; then
				echo "$abreviacao : $palavra" >> "$perdidas_file"
				break
			fi
			abreviacao="${palavra:0:comprimento}"
			existe=$(grep "$abreviacao" "$abreviaturas_file" | wc -l)
		done
		if [ $existe -eq 0 ]; then
			echo "$abreviacao : $palavra" >> "$abreviaturas_file"
		fi
	fi
done < "$treino_file"

printf "\n"
