#
# Nome: separar_dados.awk
# Descrição: Divide um corpus de texto em dois conjuntos:
#            treino (80%) e teste (20%).
#
# Entrada: Corpus de texto.
# Saída: Dois ficheiros com os parágrafos distribuídos.
#

BEGIN { 
	RS=""
	ORS="\n\n"
	n_total = 0
	n_treino = 0
	n_teste = 0
}
 
{ 
	if (NR % 5 == 0 ){
		print $0 > teste
		n_teste++
	}
	else {
		print $0 > treino
		n_treino++
	}
	n_total++
	
}

END {
	razao_teste = (n_teste /n_total) * 100
	razao_treino = (n_treino /n_total) * 100

	print "\n====Status da divisão===="
	printf "Total de parágrafos: %d\n", n_total
	printf "Nr. parágrafos para teste: %d\n", n_teste
	printf "Nr. parágrafos para treino:%d\n", n_treino
	printf "Razão teste/total: %.2f%%\n", razao_teste
	printf "Razão treino/total: %.2f%%\n\n", razao_treino
}
