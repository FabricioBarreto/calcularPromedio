Funcion promedio = calcularPromedio(temp_dia Por Referencia, cant_dias)
    // Declarar variables 
    Definir total Como Real
    Definir i Como Entero
    total = 0
    // Estructura de recorrido 
    Para i = 1 Hasta cant_dias Hacer
        total = total + temp_dia[i]
    FinPara
    // Cálculo del resultado
    promedio = total / cant_dias
FinFuncion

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

Algoritmo temperaturas_meses
		
	// Escribir "Digite el valor del mes con un número entero (Enero = 1, Febrero = 2...., Diciembre = 12)"
	// Leer mes
	
	// Mientras mes < 1 O mes > 12 Hacer
		// Escribir "Error, digite un valor valido (Enero = 1, Febrero = 2...., Diciembre = 12)"
		// Leer mes
	// FinMientras
	
	Dimension meses[12]
	Dimension temp_dia[31]
	Dimension nombre_meses[12]
	nombre_meses[1] = "Enero"
	nombre_meses[2] = "Febrero"
	nombre_meses[3] = "Marzo"
	nombre_meses[4] = "Abril"
	nombre_meses[5] = "Mayo"
	nombre_meses[6] = "Junio"
	nombre_meses[7] = "Julio"
	nombre_meses[8] = "Agosto"
	nombre_meses[9] = "Septiembre"
	nombre_meses[10] = "Octubre"
	nombre_meses[11] = "Noviembre"
	nombre_meses[12] = "Diciembre"
	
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
					temp_dia[dia] = Azar(45)
					Escribir "La temperatura del día ", dia, " fue de: ", temp_dia[dia]
					dia = dia + 1
				Hasta Que dia > 31
				promedio = calcularPromedio(temp_dia, 31)
			4, 6, 9, 11:
				Repetir
					temp_dia[dia] = Azar(45)
					Escribir "La temperatura del día ", dia, " fue de: ", temp_dia[dia]
					dia = dia + 1
				Hasta Que dia > 30
				promedio = calcularPromedio(temp_dia, 30)
			2:
				Escribir "¿Es año bisiesto? Si = 1, No = 2"
				Leer es_bisiesto
				Si es_bisiesto == 1 Entonces
					Repetir
						temp_dia[dia] = Azar(45)
						Escribir "La temperatura del día ", dia, " fue de: ", temp_dia[dia]
						dia = dia + 1
					Hasta Que dia > 29
					promedio = calcularPromedio(temp_dia, 29)
				SiNo
					Repetir
						temp_dia[dia] = Azar(45)
						Escribir "La temperatura del día ", dia, " fue de: ", temp_dia[dia]
						dia = dia + 1
					Hasta Que dia > 28
					promedio = calcularPromedio(temp_dia, 28)
				FinSi
		FinSegun
		
		Escribir "La temperatura promedio del mes fue de: ", Trunc(promedio*100)/100
		agregar_promedio_en_meses(meses, cont, promedio)
		
		// Reiniciar para el siguiente mes
		dia = 1
		total = 0
		cont = cont + 1
		
	Hasta Que cont > 12
		
	// Ordenamiento por Seleccion (de MAYOR a MENOR)
		Definir aux_nombre Como Cadena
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
				// Intercambio de nombres
				aux_nombre = nombre_meses[i]
				nombre_meses[i] = nombre_meses[posMayor]
				nombre_meses[posMayor] = aux_nombre
			FinSi
		FinPara
		
		// Imprimir de mayor a menor
		Escribir "Meses ordenados decrecientemente segun las temperaturas:"
		Para i = 1 Hasta 12 Hacer
			Escribir nombre_meses[i], ": ", Trunc(meses[i]*100)/100
		FinPara
		
FinAlgoritmo
