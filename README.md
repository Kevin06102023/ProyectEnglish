# Proyecto Final de Estadística Descriptiva

Este repositorio contiene el proyecto final de la materia de Estadística Descriptiva, realizado por Kevin. El proyecto incluye el código en R para realizar diferentes análisis estadísticos como histogramas, diagramas de Pareto, y gráficos circulares, aplicados a un conjunto de datos de clientes.

## Contenido

- **`Proyecto Final Kevin estadística descriptiva.R`**: Código en R que realiza el análisis estadístico completo.
- **Imágenes generadas de los gráficos**: Los gráficos se guardarán automáticamente al ejecutar el script.

## Cómo Ejecutar el Proyecto

Para generar los gráficos y realizar el análisis, sigue estos pasos:

### 1. Instalar R y RStudio
   - **R**: Descárgalo desde [CRAN](https://cran.r-project.org/).
   - **RStudio**: Descárgalo desde [RStudio Download](https://www.rstudio.com/products/rstudio/download/).

### 2. Instalar las Bibliotecas Necesarias
   Abre el archivo `.R` en RStudio y asegúrate de tener instaladas las siguientes bibliotecas. Puedes instalarlas ejecutando el siguiente código en la consola de R:

   ```r
   install.packages("readr")
   install.packages("readxl")
   install.packages("modeest")
   install.packages("dplyr")
   install.packages("stats")
   install.packages("plotrix")
   install.packages("ggplot2")

# Ejemplo de guardar un histograma
ggsave("histograma.png", plot = last_plot(), width = 8, height = 6)

# Ejemplo de guardar un gráfico de Pareto
ggsave("grafico_pareto.png", plot = last_plot(), width = 8, height = 6)


Datos_clientes <- read_delim("C:\\Users\\LENOVO I3\\OneDrive\\Escritorio\\datos_clientes_empresa_nuevo.csv", delim = ";")
print(head(Datos_clientes))
View(Datos_clientes)


ggplot(Datos_clientes, aes(x = Ingresos, fill = Ubicación)) +
  geom_histogram(binwidth = 5000, alpha = 0.7, position = "dodge") +
  labs(title = "Distribución de Ingresos por Ubicación", x = "Ingresos", y = "Frecuencia") +
  theme_minimal()

# Graficar el diagrama de Pareto
ggplot(datos_pareto, aes(x = reorder(Ubicación, -frecuencia), y = frecuencia)) +
  geom_bar(stat = "identity", fill = "skyblue") +
  geom_line(aes(y = frecuencia_acumulada, group = 1, color = "Frecuencia acumulada")) +
  scale_y_continuous(sec.axis = sec_axis(~ . / sum(datos_pareto$frecuencia) * 100, name = "Porcentaje Acumulado")) +
  labs(x = "Ubicación", y = "Frecuencia", title = "Diagrama de Pareto por Ubicación") +
  theme_minimal()

Autor
Kevin - Proyecto de Estadística Descriptiva - Año 2024