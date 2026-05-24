Proceso AuditoriaInventario
	
    Definir codigo, nombre Como Caracter;
    Definir stockActual, stockMinimo Como Entero;
    Definir cantidadPedir Como Entero;
    Definir i Como Entero;
	
    Dimension codigo[5];
    Dimension nombre[5];
    Dimension stockActual[5];
    Dimension stockMinimo[5];
	
    // Datos de los artículos
    codigo[0] <- "A101";
    nombre[0] <- "Teclado";
    stockActual[0] <- 5;
    stockMinimo[0] <- 10;
	
    codigo[1] <- "A102";
    nombre[1] <- "Mouse";
    stockActual[1] <- 15;
    stockMinimo[1] <- 10;
	
    codigo[2] <- "A103";
    nombre[2] <- "Monitor";
    stockActual[2] <- 3;
    stockMinimo[2] <- 8;
	
    codigo[3] <- "A104";
    nombre[3] <- "USB";
    stockActual[3] <- 20;
    stockMinimo[3] <- 15;
	
    codigo[4] <- "A105";
    nombre[4] <- "Impresora";
    stockActual[4] <- 2;
    stockMinimo[4] <- 5;
	
    Escribir "====================================";
    Escribir "REPORTE DE REABASTECIMIENTO";
    Escribir "====================================";
	
    Para i <- 0 Hasta 4 Hacer
		
        cantidadPedir <- calcularPedido(stockActual[i], stockMinimo[i]);
		
        Escribir "--------------------------------";
        Escribir "Codigo: ", codigo[i];
        Escribir "Articulo: ", nombre[i];
        Escribir "Stock actual: ", stockActual[i];
        Escribir "Stock minimo: ", stockMinimo[i];
        Escribir "Cantidad a pedir: ", cantidadPedir;
		
    FinPara;
	
    Escribir "====================================";
	
FinProceso


Funcion resultado <- calcularPedido(actual, minimo)
	
    Definir resultado Como Entero;
	
    Si actual < minimo Entonces
        resultado <- minimo - actual;
    Sino
        resultado <- 0;
    FinSi;
	
FinFuncion