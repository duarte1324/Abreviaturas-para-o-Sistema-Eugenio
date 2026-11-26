BEGIN { 
	RS=""
	ORS="\n\n"
}
 
{ 
	if (NR % 5 == 0 )
		print $0 > "./dados/teste.txt"
	else
		print $0 > "./dados/treino.txt"
}
