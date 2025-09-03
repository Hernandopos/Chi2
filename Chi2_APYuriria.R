#--------------------
# Chi2 
# Agua potable Yuotriria 
# Base de datos "Cómo andamos Guanajuato 2022"
#--------------------

library(tidyverse)
library(readxl)
library(ggcorrplot)

datos <- read_excel("cagto_2022.xlsx", sheet = "Datos_total")

glimpse(datos)

head(datos)
#Filter
yuriria <- datos %>% 
  filter(`Municipio de levantamiento` == "Yuriria")

# Ver las primeras filas
head(yuriria)

# Ver estructura del dataset
str(yuriria)

# Resumen estadístico
summary(yuriria)

# (2) Tabla de frecuencias absolutas
tab <- table(datos$D, datos$G)
tab

chisq.test(tab)

#Porcentajes por FILA ()
# Te dice: dentro de cada partido, cómo se reparte el estado civil

prop_fila <- prop.table(tab, 1) * 100
prop_fila_df <- as.data.frame.matrix(round(prop_fila, 1))
prop_fila_df

#  Porcentajes por COLUMNA ()
# Te dice: dentro de cada estado civil, cómo se reparten los partidos
prop_col <- prop.table(tab, 2) * 100
prop_col_df <- as.data.frame.matrix(round(prop_col, 1))
prop_col_df

