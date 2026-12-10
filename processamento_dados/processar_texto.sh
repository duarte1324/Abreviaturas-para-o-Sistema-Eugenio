#!/bin/bash
#
# Nome: processar_texto.sh
# Descrição:
#   Processa e prepara o corpus de treino, realizando a limpeza
#   e normalização das palavras, removendo palavras demasiado
#   curtas e eliminando palavras repetidas.
#
# Autor: Duarte Carvalho
#
tratar_palavra() {
    local palavra="$1"

    palavra="${palavra//[^[:alpha:]]/}"

    palavra="${palavra,,}"

    if [[ "${#palavra}" -lt 4 ]]; then
        return 1
    fi

    echo "$palavra"
    return 0
}

treino_file="$1"

> "temp.txt"


n_total=$(wc -w "$treino_file" | awk '{print $1}')

count=0
while IFS= read -r linha || [[ -n "$linha" ]]; do
	read -ra palavras <<< "$linha"

	for palavra in "${palavras[@]}"; do
		((count += 1))
		
		printf "\rPalavras processadas: %d/%d" "$count" "$n_total"
		
		palavra_limpa=$(tratar_palavra "$palavra")

		if [ $? -eq 0 ]; then
			echo "$palavra_limpa" >> "temp.txt"
		fi
	done
done < "$treino_file"
printf "\n"

echo "Eliminando palavras repetidas..."

sort temp.txt | uniq > "$treino_file"

n_temp=$(wc -l "temp.txt"| awk '{print $1}')
n_treino=$(wc -l "$treino_file"| awk '{print $1}')
razao=$(awk -v a="$n_treino" -v b="$n_temp" 'BEGIN { printf "%.2f", (1 - (a / b)) * 100 }')

printf "====Status do processsamento====\n\n"
printf "Numero de palavras processadas: %d \n" "$n_temp"
printf "Numero de palavras sem repeticoes: %d \n" "$n_treino"
printf "Percentagem de palavras eliminadas: %s%% \n\n" "$razao"

rm temp.txt
