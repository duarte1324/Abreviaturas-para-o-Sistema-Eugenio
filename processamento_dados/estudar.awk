#
# Nome: estudar.awk
# Descrição: 
#    Script responsavel pelo estudo
#    das abreviaturas e suas estatisticas
#
# Autor: Duarte Carvalho
#

BEGIN {
	ficheiro_resultados = ARGV[3]
	ARGV[3] = ""
}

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

NR == FNR {
    mapa[$3] = $1
    next
}

{
	caracteres_originais += length($0)

	for (i = 1; i <= NF; i++) {
		palavra = tolower($i)
		
		prefixo = ""
		sufixo = ""

		while (palavra ~ /^[[:punct:]]/) {
			prefixo = prefixo substr(palavra, 1, 1)
			palavra = substr(palavra, 2)
		}

		while (palavra ~ /[[:punct:]]$/) {
			sufixo = substr(palavra, length(palavra), 1) sufixo
			palavra = substr(palavra, 1, length(palavra) - 1)
		}

		if (palavra in mapa) {
			if ($i == toupper($i))
				$i = toupper(mapa[palavra])
			else if ($i ~ /^[A-Z]/)
				$i = toupper(substr(mapa[palavra], 1, 1)) substr(mapa[palavra], 2)
			else
				$i = mapa[palavra]

			palavras_substituidas++
		}
	}

    caracteres_finais += length($0)

    texto_final = texto_final $0 ORS
}

END {
    poupanca = 0

    if (caracteres_originais > 0) {
        poupanca = (1 - caracteres_finais / caracteres_originais) * 100
    }

    print "\n===== ESTATÍSTICAS =====" > ficheiro_resultados

    print "Palavras substituídas:", palavras_substituidas > ficheiro_resultados
    print "Caracteres originais:", caracteres_originais > ficheiro_resultados
    print "Caracteres após substituição:", caracteres_finais > ficheiro_resultados
    printf "Poupança de caracteres: %.2f%%\n", poupanca > ficheiro_resultados
    printf "%s", texto_final
    
    close(ficheiro_resultados)
}
