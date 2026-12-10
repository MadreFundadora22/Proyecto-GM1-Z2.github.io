PREDICCIÓN DE LA ESPERANZA DE VIDA DEL PEZ COMETA DORADO
================
Lucia Bolivar Perez Maria Gonzalez Martin Sofia Ibarra Andreu María
Torres Fernández
2026-12-16

# Introducción

El Goldfish Cometa (***Carassius auratus***) es un pez de agua dulce con
una amplia gama de coloraciones y con aleta de cola larga y única.
Normalmente crece hasta una longitud de 10–12 pulgadas (25–30 cm) en
cautiverio, aunque en estanques al aire libre con suficiente espacio,
pueden alcanzar hasta 14 pulgadas (35 cm). Con el cuidado adecuado,
pueden vivir de 10 a 15 años, y algunos ejemplares han sido conocidos
por vivir incluso más, superando los 20 años en entornos bien
mantenidos.

Distinguir entre machos y hembras puede ser un desafío (Sirve para
justificar variable que tiene valores perdidos).\
Los Goldfish Cometa prefieren agua fresca y limpia y son más adecuados
para estanques al aire libre o acuarios espaciosos. Su naturaleza
robusta le permite adaptarse a varios entornos, aunque el espacio
adecuado y el agua limpia son esenciales. Las condiciones óptimas
incluyen

- Temperatura: 18–24°C
- pH: 6.5–8.0
- Dureza: Moderada (5–19 dGH)

Una buena filtración es crucial, ya que los goldfish producen una
cantidad considerable de desechos. Los cambios regulares de agua y un
ciclo de nitrógeno estable son clave para mantener la salud.

Codigo utilizado para recortar las variables a analizar:

``` default
library(dplyr)

datos <- read.csv("fish_data.csv")

datos_cortados <- datos |> 
  select(average_length.inches.., average_weight.inches.., habitat, ph_of_water, life_span)

write.csv(datos_cortados, "datos_cortados.csv", row.names = FALSE)
```

# Materiales y métodos

Análisis de la realción entre el ***peso*** y la ***esperanza de vida***

En este caso, se evaluará cómo y en qué proporción afecta el peso a la
esperanza de vida de la especie goldfish cometa. Para ello se
desarrollarán dos hipótesis:

    *Hipótesis nula:* El peso no guarda una relación estadistícamente significativa con la esperanza de vida
    Hipótesis alternativa: El peso influye significativamente en la esperanza de vida

``` r
variables <- read.csv("datos_cortados.csv") 
  
peso_y_esperanza <- variables |> dplyr::select(average_weight.inches.., life_span)

boxplot(peso_y_esperanza$average_weight.inches.., main = "outliers en peso")
```

![](index_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

# Resultados

# Conclusión

# Referencias bibliográficas

Para elaborar este informe se ha utilizado el software R \[@R-base\] y
los paquetes *dplyr* \[@R-dplyr\], *ggplot2* \[@R-ggplot2\] y *knitr*
\[@R-knitr\].
