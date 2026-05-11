Funcion agregar_promedio_en_meses(meses, mes, promedio)
    Segun mes Hacer
        1:
            meses[1] = promedio
        2:
            meses[2] = promedio
        3:
            meses[3] = promedio
        4:
            meses[4] = promedio
        5:
            meses[5] = promedio
        6:
            meses[6] = promedio
        7:
            meses[7] = promedio
        8:
            meses[8] = promedio
        9:
            meses[9] = promedio
        10:
            meses[10] = promedio
        11:
            meses[11] = promedio
        De Otro Modo:
            meses[12] = promedio
    Fin Segun
FinFuncion


Algoritmo calcularPromedio
		
	// Escribir "Digite el valor del mes con un número entero (Enero = 1, Febrero = 2...., Diciembre = 12)"
	// Leer mes
	
	// Mientras mes < 1 O mes > 12 Hacer
		// Escribir "Error, digite un valor valido (Enero = 1, Febrero = 2...., Diciembre = 12)"
		// Leer mes
	// FinMientras
	
	Dimension meses[12]
	
	// Variables
	cont = 1;
	mes = 1;
	dia = 1;
	es_bisiesto = 0;
	promedio = 0;
	total = 0;
	
	Repetir
		
		Escribir "=== Mes ", cont, " ==="
		
		Segun cont Hacer
			1, 3, 5, 7, 8, 10, 12:
				Repetir
					temp_dia = Azar(45)
					total = total + temp_dia
					Escribir "La temperatura del día ", dia, " fue de: ", temp_dia
					dia = dia + 1
				Hasta Que dia > 31
				promedio = total / 31
			4, 6, 9, 11:
				Repetir
					temp_dia = Azar(45)
					total = total + temp_dia
					Escribir "La temperatura del día ", dia, " fue de: ", temp_dia
					dia = dia + 1
				Hasta Que dia > 30
				promedio = total / 30
			2:
				Escribir "¿Es año bisiesto? Si = 1, No = 2"
				Leer es_bisiesto
				Si es_bisiesto == 1 Entonces
					Repetir
						temp_dia = Azar(45)
						total = total + temp_dia
						Escribir "La temperatura del día ", dia, " fue de: ", temp_dia
						dia = dia + 1
					Hasta Que dia > 29
					promedio = total / 29
				SiNo
					Repetir
						temp_dia = Azar(45)
						total = total + temp_dia
						Escribir "La temperatura del día ", dia, " fue de: ", temp_dia
						dia = dia + 1
					Hasta Que dia > 28
					promedio = total / 28
				FinSi
		FinSegun
		
		Escribir "La temperatura promedio del mes fue de: ", promedio
		agregar_promedio_en_meses(meses, cont, promedio)
		
		// Reiniciar para el siguiente mes
		dia = 1
		total = 0
		cont = cont + 1
		
	Hasta Que cont > 12
		
		// Ordenamiento por Seleccion (de MAYOR a MENOR)
		Para i = 1 Hasta 11 Hacer
			posMayor = i
			Para j = i + 1 Hasta 12 Hacer
				Si meses[j] > meses[posMayor] Entonces
					posMayor = j
				FinSi
			FinPara
			Si posMayor <> i Entonces
				aux = meses[i]
				meses[i] = meses[posMayor]
				meses[posMayor] = aux
			FinSi
		FinPara
		
		// Imprimir de mayor a menor
		Escribir "Meses ordenados decrecientemente segun las temperaturas:"
		Para i = 1 Hasta 12 Hacer
			Escribir meses[i]
		FinPara
		
FinAlgoritmo
