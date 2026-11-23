#!/bin/bash

#Leio o ficheiro palavras_treino.txt linha por linha
#Para cada palavra faço as seguintes operações:
#	Removo as vogais
#	Verifico se aquela abreviatura já existe
#	Se não existe, guardo em abreviaturas_contracao.txt da seguinte forma
#		abreviatura : brvtr

vogais='aeiouáàâãéèêẽíìîĩóòôõúùûũ'

> "abreviaturas_contracao.txt"
> "contracao_repetidas.txt"

echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "../palavras_treino.txt" | awk '{print $1}')

count=0

while read palavra; do
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	abreviatura=$(echo "$palavra" | sed "s/[$vogais]//g")
	n_repeticoes=$(grep "$abreviatura" "abreviaturas_contracao.txt" | wc -l)
	if [ $n_repeticoes -eq 0 ]; then
		echo "$palavra : $abreviatura" >> "abreviaturas_contracao.txt"
	else
		echo "$palavra : $abreviatura" >> "contracao_repetidas.txt"
	fi
done < "../palavras_treino.txt"

printf "\n"

echo "Feito!"
