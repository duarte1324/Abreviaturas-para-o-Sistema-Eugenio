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

treino_file="$1"

> "temp.txt"


n_total=$(wc -w "$treino_file" | awk '{print $1}')

count=0
while read linha; do
    printf "\rPalavras processadas: %d/%d" "$count" "$n_total"
    for palavra in $linha; do
    	((count++))
        palavra_limpa=$(tratar_palavra "$palavra")

        if [ $? -eq 0 ]; then
            echo "$palavra_limpa" >> "temp.txt"
        fi
    done
done < "$treino_file"
printf "\n"

echo "Eliminando palavras repetidas..."

sort temp.txt | uniq > "$treino_file"
shuf "$treino_file" > "temp.txt"
mv "temp.txt" "$treino_file"
