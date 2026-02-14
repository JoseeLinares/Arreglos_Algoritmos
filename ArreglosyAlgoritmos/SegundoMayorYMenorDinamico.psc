Algoritmo SegundoMayorYMenorDinamico
    // 1. Le pedimos al usuario el tamaño del arreglo
    Escribir "Ingrese la cantidad de números que va a evaluar (ejemplo: 5):"
    Leer cantidad
	
    // Creamos el arreglo con el tamaño exacto que el usuario pidió
    Dimension arreglo[cantidad]
	
    // 2. Ciclo para que el usuario llene el arreglo
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        Escribir "Ingrese el número para la posición ", i, ":"
        Leer arreglo[i]
    FinPara
	
    // 3. Inicialización con valores extremos (simulando infinito)
    max1 <- -999999
    max2 <- -999999
    min1 <- 999999
    min2 <- 999999
	
    // 4. Recorremos el arreglo UNA SOLA VEZ para buscar los segundos puestos
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        X <- arreglo[i] 
		
        // --- Lógica para los Mayores ---
        Si X > max1 Entonces
            max2 <- max1
            max1 <- X
        SiNo
            Si X > max2 Y X <> max1 Entonces
                max2 <- X
            FinSi
        FinSi
		
        // --- Lógica para los Menores ---
        Si X < min1 Entonces
            min2 <- min1
            min1 <- X
        SiNo
            Si X < min2 Y X <> min1 Entonces
                min2 <- X
            FinSi
        FinSi
    FinPara
	
    // 5. Mostramos los resultados finales
    Escribir "---------------------------------------"
    Escribir "El segundo número MAYOR es: ", max2
    Escribir "El segundo número MENOR es: ", min2
	
FinAlgoritmo