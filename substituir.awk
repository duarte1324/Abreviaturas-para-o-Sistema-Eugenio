BEGINFILE {
	if (FILENAME == ARGV[1]){
		RS = "\n"
		ORS = "\n"
	}
	else if(FILENAME == ARGV[2]){
		RS = ""
		ORS = "\n\n"
	}
}

# Ler o ficheiro de abreviaturas
NR == FNR {
    mapa[$3] = $1
    next
}
# Processar o corpus
{
    caracteres_originais += length($0)

    for (i = 1; i <= NF; i++) {
        if ($i in mapa) {
            $i = mapa[$i]
            palavras_substituidas++
        }
    }

    caracteres_finais += length($0)

    texto_final = texto_final $0 ORS
}

# Apresentar estatísticas
END {
    poupanca = 0

    if (caracteres_originais > 0) {
        poupanca = (1 - caracteres_finais / caracteres_originais) * 100
    }

    print "\n===== ESTATÍSTICAS =====" > "/dev/stderr"

    print "Palavras substituídas:", palavras_substituidas > "/dev/stderr"
    print "Caracteres originais:", caracteres_originais > "/dev/stderr"
    print "Caracteres após substituição:", caracteres_finais > "/dev/stderr"
    printf "Poupança de caracteres: %.2f%%\n", poupanca > "/dev/stderr"
    printf "%s", texto_final
}
