#!/bin/bash
#
# Nome: contracao.sh
# Descrição:
#   Script responsável pela criação
#   de abreviaturas usando o metodo
#   da contracao
#
# Autor: Duarte Carvalho
#

vogais='aeiouáàâãéèêẽíìîĩóòôõúùûũ'

abreviaturas_file="$2"
treino_file="$1"

> "$abreviaturas_file"


echo "Lendo palavras_treino.txt..."

n_palavras=$(wc -l "$treino_file" | awk '{print $1}')

count=0

declare -A abreviaturas

while IFS= read -r palavra|| [[ -n "$palavra" ]]; do
	((count += 1))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	abreviatura="${palavra//[$vogais]/}"
	
	if [[ -z "$abreviatura" ]]; then
		continue
	fi
	
	if [[ ! -v "abreviaturas[$abreviatura]" ]]; then
		abreviaturas[$abreviatura]=1
		echo "$abreviatura : $palavra" >> "$abreviaturas_file"
	fi
done < "$treino_file"

printf "\n"

