#!/bin/bash

#Leio o ficheiro palavras_treino.txt linha por linha
#Para cada palavra faço as seguintes operações:
#	Removo as vogais
#	Verifico se aquela abreviatura já existe
#	Se não existe, guardo em abreviaturas_contracao.txt da seguinte forma
#		abreviatura : brvtr

vogais='aeiouáàâãéèêẽíìîĩóòôõúùûũ'

pwd

abreviaturas_file="./abreviacoes/resultados/abreviaturas_contracao.txt"
repeticoes_file="./abreviacoes/resultados/contracao_repetidas.txt"
treino_file="./dados/treino.txt"

> "$abreviaturas_file"
> "$repeticoes_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0

while read palavra; do
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	abreviatura=$(echo "$palavra" | sed "s/[$vogais]//g")
	n_repeticoes=$(grep "$abreviatura" "$abreviaturas_file" | wc -l)
	if [ $n_repeticoes -eq 0 ]; then
		echo "$palavra : $abreviatura" >> "$abreviaturas_file"
	else
		echo "$palavra : $abreviatura" >> "$repeticoes_file"
	fi
done < "$treino_file"

printf "\n"

