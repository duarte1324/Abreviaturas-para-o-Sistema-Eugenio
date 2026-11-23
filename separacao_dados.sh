#!/bin/bash

tratar_palavra() {
    local palavra="$1"

    # Remover pontuação e caracteres que não sejam letras
    palavra="${palavra//[^[:alpha:]]/}"

    # Converter para minúsculas
    palavra="${palavra,,}"

    # Verificar tamanho
    if [ ${#palavra} -lt 4 ]; then
        return 1
    fi

    echo "$palavra"
    return 0
}

file="$1"

if [ ! -f "$file" ]; then
    echo "Erro: o ficheiro não existe!"
    exit 1
fi

n_total=$(wc -w $file | awk '{print $1}')

file_baralhado="palavras_baralhadas.txt"

# Limpar ficheiro de saída anterior
> "$file_baralhado"

echo "A processar ficheiro..."
sleep 1

count=1
while read linha; do
    printf "\rPalavras processadas: %d/%d" "$count" "$n_total"
    for palavra in $linha; do
        palavra_limpa=$(tratar_palavra "$palavra")

        if [ $? -eq 0 ]; then
            echo "$palavra_limpa" >> "$file_baralhado"
        fi
        ((count++))
    done
done < "$file"

printf "\n"

shuf $file_baralhado > temp.txt
mv temp.txt $file_baralhado

echo "Processamento concluído!"
sleep 1

echo "Executando a divisão de dados..."
sleep 1

n_palavras=$(wc -l $file_baralhado | awk '{print $1}')

n_treino=$((n_palavras*80/100))
n_estudo=$((n_palavras - n_treino))

echo "Numero de palavras: $n_palavras"
echo "Numero para treino: $n_treino"
echo "Numero para estudo: $n_estudo"
sleep 1

contador=0
contador_estudo=0
contador_treino=0
> "palavras_treino.txt"
> "palavras_estudo.txt"

while read linha; do
	((contador++))
	palavra=$(echo "$linha" | cut -f1)
	if [ $contador -le $n_treino ]; then
		echo "$palavra" >> palavras_treino.txt
		((contador_treino++))
	else
		echo "$palavra" >> palavras_estudo.txt
		((contador_estudo++))
	fi
	
	printf "\033[3A"
	
	printf "\033[2KTotal: %d/%d\n" "$contador" "$n_palavras"
	printf "\033[2KTreino: %d/%d\n" "$contador_treino" "$n_treino"
	printf "\033[2KEstudo: %d/%d\n" "$contador_estudo" "$n_estudo"

done < $file_baralhado
printf "\n"
echo "Separacao concluida!"

echo "Eliminando repetições..."
sleep 1

sort $"palavras_treino.txt" | uniq > temp.txt
shuf temp.txt > "palavras_treino.txt"

sort $"palavras_estudo.txt" | uniq > temp.txt
shuf temp.txt > "palavras_estudo.txt"

rm temp.txt

#POSSIVEL PROBLEMA
#Os resultados finais podem não vir a ter uma proporção de 80/20
#Possivel correção futura por vir


