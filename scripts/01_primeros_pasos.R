#Tarea 01 Fundamentos de programación para analisis económicos 
#Nombre: Maria José Salinas 
#Fecha: 25-08-2026
#Descripcción. Analizar los datos de los niños nacidos en chile en los años 2003 al 2023
#Fuente de base: https://ourworldindata.org/grapher/children-born-per-woman?tab=table&country=~CHL&tableFilter=selection
#pagina de los datos: ourworldindata

#Paso1.- cargar los datos a R 


library(readr)
datos <- read_csv("~/tarea1-fundamentos/data/raw/children-born-per-woman.csv")
View(datos)

#paso2 revision de los datos de las variables y observaciones 
str(datos)
head(datos)
nrow(datos)
names(datos)

#paso 3 verificar los tipos 

class(datos$Entity) 
class(datos$Code)
class(datos$Year)
class(datos$`Total fertility rate`)

#paso 4 verificar los años correspondiente

min(datos$Year)
max(datos$Year)

# paso 5 Verificar que existan los años 2003 y 2023
datos$Year[1]
datos$Year[nrow(datos)]


# paso 6 Obtener el valor inicial y final

primer_anio <- datos$`Total fertility rate`[1]

ultimo_anio <- datos$`Total fertility rate`[nrow(datos)]

#paso 7 Ver los valores
primer_anio
ultimo_anio


#paso 8 . Calculos a realizar

# Calcular la variación porcentual 

variacion <- (ultimo_anio / primer_anio - 1) * 100

#Verifica el resultado (lo muestra)
variacion 

