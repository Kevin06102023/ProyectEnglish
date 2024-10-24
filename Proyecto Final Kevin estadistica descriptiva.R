install.packages("readr")
install.packages("readxl")
install.packages("modeest")
install.packages("dplyr")
install.packages("stats")

#MOdelado de datos

install.packages("plotrix")
install.packages("plotrix")

#Carga de paquetes necesarios.

library(readr)
library(dplyr)
library(ggplot2)
library(modeest)
library(stats)
library(ggplot2)
library(plotrix)

# Seleccionar e importar el archivo CSV especificando el separador
Datos_clientes <- read_delim("C:\\Users\\LENOVO I3\\OneDrive\\Escritorio\\datos_clientes_empresa_nuevo.csv", delim = ";")

# Mostrar las primeras filas del dataframe
print(head(Datos_clientes))

# Si quieres ver el dataframe completo en RStudio
View(Datos_clientes)

# Verificar si hay valores nulos en las columnas 'Ingresos' y 'Ubicación'
print(paste("Valores nulos en Ingresos:", sum(is.na(Datos_clientes$Ingresos))))
print(paste("Valores nulos en Ubicación:", sum(is.na(Datos_clientes$Ubicación))))

#Calcular medidas de tendencia central y dispersion por Ubicacion

medidas_estadisticas <- datos %>%
  group_by(Ubicación) %>%
  summarise(
    media_ingresos = mean(Ingresos, na.rm = TRUE),
    mediana_ingresos = median(Ingresos, na.rm = TRUE),
    moda_ingresos = mfv(Ingresos)[1],
    varianza_ingresos = var(Ingresos, na.rm = TRUE),
    desviacion_std_ingresos = sd(Ingresos, na.rm = TRUE),
    rango_ingresos = max(Ingresos, na.rm = TRUE) - min(Ingresos, na.rm = TRUE)
  )

print(medidas_estadisticas)

#Histograma de Ubicación
library(ggplot2)

# Visualizar la distribución de ingresos por ubicación con un histograma
ggplot(Datos_clientes, aes(x = Ingresos, fill = Ubicación)) +
  geom_histogram(binwidth = 500, position = "dodge", alpha = 0.7) +
  labs(title = "Distribución de Ingresos por Ubicación", x = "Ingresos", y = "Frecuencia") +
  theme_minimal()

# Crear boxplot de ingresos por ubicación
ggplot(datos, aes(x = Ubicación, y = Ingresos, fill = Ubicación)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "Boxplot de Ingresos por Ubicación", x = "Ubicación", y = "Ingresos") +
  theme_minimal()

# Calcular frecuencia y frecuencia acumulada para el diagrama de Pareto
frecuencia_ubicacion <- Datos_clientes %>%
  group_by(Ubicación) %>%
  summarise(Frecuencia = n()) %>%
  arrange(desc(Frecuencia)) %>%
  mutate(Frecuencia_Acumulada = cumsum(Frecuencia),
         Porcentaje = Frecuencia / sum(Frecuencia) * 100,
         Porcentaje_Acumulado = cumsum(Porcentaje))

# Crear el diagrama de Pareto
ggplot(frecuencia_ubicacion, aes(x = reorder(Ubicación, -Frecuencia), y = Frecuencia)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  geom_line(aes(y = Frecuencia_Acumulada), group = 1, color = "red", linewidth = 1) +  # Cambiado a linewidth
  geom_point(aes(y = Frecuencia_Acumulada), color = "red", size = 2) +
  geom_text(aes(label = round(Porcentaje_Acumulado, 1)), vjust = -0.5) +
  labs(title = "Diagrama de Pareto de Ingresos por Ubicación",
       x = "Ubicación",
       y = "Frecuencia") +
  scale_y_continuous(sec.axis = sec_axis(~., name = "Frecuencia Acumulada")) +
  theme_minimal()

