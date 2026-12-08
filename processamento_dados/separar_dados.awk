BEGIN { 
	RS=""
	ORS="\n\n"
}
 
{ 
	if (NR % 5 == 0 )
		print $0 > teste
	else
		print $0 > treino
}
