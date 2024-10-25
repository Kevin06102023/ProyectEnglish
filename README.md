# Análisis Estadístico de Ingresos por Ubicación

Este proyecto utiliza R para realizar un análisis estadístico de datos de ingresos, visualizando resultados a través de gráficos como histogramas, boxplots y diagramas de Pareto.

## Descripción General

Este proyecto fue desarrollado como parte de un análisis para visualizar y comprender la distribución de ingresos en diferentes ubicaciones. Utilizando R, se calcularon medidas estadísticas claves como la media, mediana, moda, desviación estándar y rango. Además, se generaron visualizaciones para representar gráficamente los resultados.

## Características Principales

- Cálculo de medidas de tendencia central: media, mediana, moda.
- Cálculo de medidas de dispersión: varianza, desviación estándar, rango.
- Visualización de datos a través de gráficos: histogramas, boxplots, diagramas de Pareto y gráficos circulares.

## Requisitos Previos

Asegúrate de tener instalados los siguientes paquetes en R antes de ejecutar el código:

install.packages("readr")
install.packages("readxl")
install.packages("modeest")
install.packages("dplyr")
install.packages("stats")
install.packages("plotrix")
install.packages("ggplot2")
Instalación
Clona el repositorio:

git clone https://github.com/Kevin06102023/Proyecto-final-estad-stistica-descriptiva.git

Cómo Usar
Carga los paquetes necesarios usando el script load_packages.R.
Ejecuta el script principal analisis_ingresos.R para cargar los datos y generar las visualizaciones.
Los gráficos se generarán y se guardarán automáticamente en la carpeta resultados.
Ejemplos de Uso
Histograma de Ingresos por Ubicación: Histograma
Diagrama de Pareto: Diagrama de Pareto
Proceso y Logros del Proyecto
Durante el desarrollo de este proyecto, se llevaron a cabo varias etapas clave para garantizar un análisis exhaustivo y visualización efectiva de los datos de ingresos. A continuación, se describen los pasos y logros más importantes:

Definición de Objetivos: Se establecieron los objetivos del análisis, que incluyeron la comprensión de la distribución de ingresos por ubicación y la identificación de tendencias relevantes.

Recolección de Datos: Se obtuvo un conjunto de datos de clientes que incluía información sobre ingresos y ubicaciones, el cual fue guardado en formato CSV.

Limpieza y Preparación de Datos: Se realizó un proceso de limpieza para manejar valores nulos y asegurar la calidad de los datos. Esto incluyó la verificación de columnas específicas y la eliminación de entradas incompletas.

Análisis Estadístico: Se calcularon medidas de tendencia central (media, mediana, moda) y medidas de dispersión (varianza, desviación estándar, rango) para comprender mejor la variabilidad y las características de los ingresos por ubicación.

Visualización de Datos: Se generaron diferentes tipos de gráficos (histogramas, boxplots, diagramas de Pareto y gráficos circulares) para ilustrar los hallazgos de manera clara y accesible. Estos gráficos ayudan a visualizar la distribución y las tendencias de los ingresos en diferentes ubicaciones.

Generación de Resultados: Los resultados se documentaron y organizaron, lo que permitió una interpretación más sencilla de los datos. Los gráficos se guardaron automáticamente en una carpeta dedicada para facilitar su acceso y revisión.

Conclusiones: Se elaboraron conclusiones basadas en el análisis realizado, lo que proporcionó una visión más clara sobre la situación de los ingresos por ubicación y posibles áreas de mejora.

Código Utilizado en R
A continuación se presenta un resumen del código utilizado para calcular las medidas estadísticas y generar los gráficos en el proyecto.

Cálculo de Medidas Estadísticas
Para calcular la media, mediana y moda de los ingresos por ubicación, se utilizó el siguiente código:

library(dplyr)
library(modeest)

# Calcular medidas de tendencia central y dispersión por ubicación
medidas_estadisticas <- datos %>%
  group_by(Ubicación) %>%
  summarise(
    media_ingresos = mean(Ingresos, na.rm = TRUE),
    mediana_ingresos = median(Ingresos, na.rm = TRUE),
    moda_ingresos = mfv(Ingresos)[1],  # Tomar solo una moda si hay múltiples
    varianza_ingresos = var(Ingresos, na.rm = TRUE),
    desviacion_std_ingresos = sd(Ingresos, na.rm = TRUE),
    rango_ingresos = max(Ingresos, na.rm = TRUE) - min(Ingresos, na.rm = TRUE)
  )

print(medidas_estadisticas)
Generación de Gráficos
Boxplot de Ingresos por Ubicación
El siguiente código genera un boxplot que muestra la distribución de ingresos por ubicación, junto con la media y la moda:

library(ggplot2)

# Crear boxplot de ingresos por ubicación y agregar puntos de media y moda
ggplot(datos, aes(x = Ubicación, y = Ingresos, fill = Ubicación)) +
  geom_boxplot(alpha = 0.7) +
  stat_summary(fun = mean, geom = "point", shape = 4, size = 3, color = "red") + # Agregar media
  geom_point(data = moda_por_ubicacion, aes(x = Ubicación, y = moda_ingresos), 
             shape = 17, color = "blue", size = 3) + # Agregar moda
  labs(title = "Boxplot de Ingresos por Ubicación con Media y Moda Indicadas", 
       x = "Ubicación", 
       y = "Ingresos") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
Histograma de Ingresos por Ubicación
Para visualizar la distribución de ingresos por ubicación, se utilizó el siguiente código:

# Crear histograma de ingresos por ubicación
ggplot(datos, aes(x = Ingresos, fill = Ubicación)) +
  geom_histogram(binwidth = 5000, alpha = 0.7, position = "dodge") +
  labs(title = "Distribución de Ingresos por Ubicación", x = "Ingresos", y = "Frecuencia") +
  theme_minimal()
Diagrama de Pareto
El código a continuación genera un diagrama de Pareto basado en la frecuencia de ubicaciones:

# Crear tabla de frecuencias por ubicación
datos_pareto <- datos %>%
  group_by(Ubicación) %>% 
  summarise(frecuencia = n()) %>%
  arrange(desc(frecuencia)) %>%
  mutate(frecuencia_acumulada = cumsum(frecuencia),
         porcentaje_acumulado = cumsum(frecuencia) / sum(frecuencia) * 100)

# Graficar el diagrama de Pareto
ggplot(datos_pareto, aes(x = reorder(Ubicación, -frecuencia), y = frecuencia)) +
  geom_bar(stat = "identity", fill = "skyblue") +
  geom_line(aes(y = frecuencia_acumulada, group = 1, color = "Frecuencia acumulada")) +
  scale_y_continuous(sec.axis = sec_axis(~ . / sum(datos_pareto$frecuencia) * 100, name = "Porcentaje Acumulado")) +
  labs(x = "Ubicación", y = "Frecuencia", title = "Diagrama de Pareto por Ubicación") +
  theme_minimal()
Contribuciones
Las contribuciones son bienvenidas. Por favor, sigue los pasos habituales de GitHub para clonar el repositorio, crear una nueva rama para tus cambios, y enviar un pull request.

Contacto
Para preguntas o sugerencias, por favor contacta a: kevin.jaramillo@itq.edu.ec

Autor
Kevin - Proyecto de Estadística Descriptiva - Año 2024