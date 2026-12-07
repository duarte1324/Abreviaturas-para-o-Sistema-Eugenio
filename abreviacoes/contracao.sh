#!/bin/bash

#Leio o ficheiro palavras_treino.txt linha por linha
#Para cada palavra faço as seguintes operações:
#	Removo as vogais
#	Verifico se aquela abreviatura já existe
#	Se não existe, guardo em abreviaturas_contracao.txt da seguinte forma
#		abreviatura : brvtr

vogais='aeiouáàâãéèêẽíìîĩóòôõúùûũ'

abreviaturas_file="./abreviacoes/resultados/abreviaturas_contracao.txt"
repeticoes_file="./abreviacoes/resultados/contracao_repetidas.txt"
treino_file="./dados/treino.txt"

> "$abreviaturas_file"
> "$repeticoes_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0

declare -A abreviaturas

while read palavra; do
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	abreviatura="${palavra//[$vogais]/}"
	
	if [[ -z "$abreviatura" ]]; then
		continue
	fi
	
	if [[ -z "${abreviaturas[$abreviatura]}" ]]; then
		abreviaturas[$abreviatura]=1
		echo "$abreviatura : $palavra" >> "$abreviaturas_file"
	else
		echo "$abreviatura : $palavra" >> "$repeticoes_file"
	fi
done < "$treino_file"

printf "\n"

