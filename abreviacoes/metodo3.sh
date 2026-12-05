#!/bin/bash

#Um prefixo fixo e um sufixo variável
#O prefixo aumenta adaptativamente de acordo com o tamanho da palavra 
#O prefixo minimo é 3 caracteres
#O sufixo minimo é 1
#Por tanto, uma palavra só pode ser abreviada se tiver > 4 caracteres

abreviaturas_file="./abreviacoes/resultados/abreviaturas_metodo3.txt"
repeticoes_file="./abreviacoes/resultados/metodo3_repetidas.txt"
treino_file="./dados/treino.txt"

> "$abreviaturas_file"
> "$repeticoes_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0
n_prefix=3
n_sufix=1

while read palavra; do
	palavra_len=${#palavra}
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	if [ $palavra_len -lt 5 ]; then
		continue
	fi
	
	n_repeticoes=0
	n_limite=$((palavra_len - n_prefix))
	sem_abreviatura="verdade"
	while [ $n_sufix -lt $n_limite ]; do
		abreviatura="${palavra:0:n_prefix}${palavra: -n_sufix}"
		n_repeticoes=$(grep -F -c "$abreviatura" "$abreviaturas_file")
		if [ $n_repeticoes -eq 0 ]; then
			sem_abreviatura="falso"
			break
		else
			((n_sufix++))
		fi
	done
	if [ $sem_abreviatura = "verdade" ]; then
		echo "$abreviatura : $palavra" >> "$repeticoes_file"
	else
		echo "$abreviatura : $palavra" >> "$abreviaturas_file"
	fi
	n_sufix=1
done < "$treino_file"

printf "\n"
