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

N_PREFIXO=3
N_SUFIXO=1

declare -A usadas

n_palavras=$(awk 'END {print NR}' "$treino_file")
count=0

while read palavra; do
	
	((count++))
	printf "\rPalavras analisadas: %d/%d" "$count" "$n_palavras"
	
	palavra_len=${#palavra}
	
	if (( palavra_len < N_PREFIXO + N_SUFIXO + 1 )); then
		echo "$abreviatura : $palavra" >> "$repeticoes_file"
		continue
	fi
	
	sufixo=$N_SUFIXO
	encontrada=false
	
	while (( sufixo < palavra_len - N_PREFIXO )); do
		
		abreviatura="${palavra:0:N_PREFIXO}${palavra: -sufixo}"
		
		if [[ -z "${usadas[$abreviatura]+x}" ]]; then
			usadas["$abreviatura"]=1
			echo "$abreviatura : $palavra" >> "$abreviaturas_file"
			encontrada=true
			break
		fi
		
		((sufixo++))
	done
	
	if [[ "$encontrada" == false ]]; then
 		echo "$abreviatura : $palavra" >> "$repeticoes_file"
 	fi
done < "$treino_file"

printf "\n"
