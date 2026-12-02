PREDICCIÓN DE LA ESPERANZA DE VIDA DEL PEZ COMETA DORADO
================
Lucia Bolivar Perez Maria Gonzalez Martin Sofia Ibarra Andreu María
Torres Fernández
2026-12-16

## R Markdown

Código utilizado para seleccionar las variables a tener en cuenta

``` default
library(dplyr)

datos <- read.csv("fish_data.csv")

datos_cortados <- datos |> 
  select(average_length.inches.., average_weight.inches.., habitat, ph_of_water, life_span)

write.csv(datos_cortados, "datos_cortados.csv", row.names = FALSE)
```

A partir de aquí trabajamos con los datos y variables seleccionadas
