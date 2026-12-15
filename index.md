PREDICCIÓN DE LA ESPERANZA DE VIDA DEL PEZ COMETA DORADO
================
Lucia Bolivar PerezMaria Gonzalez MartinSofia Ibarra AndreuMaría Torres
Fernández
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

Código utilizado para recortar las variables a analizar:

``` default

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

**Hipótesis nula:** El peso no guarda una relación estadistícamente
significativa con la esperanza de vida

**Hipótesis alternativa:** El peso influye significativamente en la
esperanza de vida

En primer lugar realizamos un boxplot con la intención de comprobar si
hay algún outlier que debamos modificar

``` r
variables <- read.csv("datos_cortados.csv") 
  
peso_y_esperanza <- variables |> dplyr::select(average_weight.inches.., life_span)

boxplot(peso_y_esperanza$average_weight.inches.., main = "outliers en peso")
```

![](index_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

Posteriormente realizamos el gráfico

``` r
library("ggplot2")

ggplot(peso_y_esperanza, aes(x = average_weight.inches.., y = life_span)) +
  geom_point(alpha = 0.4, color = "steelblue") +  
  geom_smooth(method = "lm", color = "darkred") +      
  labs(
    title = "Relación entre el peso y la esperanza de vida",
    x = "Peso promedio",
    y = "Esperanza de vida (años)"
  ) +
  theme_minimal()
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](index_files/figure-gfm/unnamed-chunk-3-1.png)<!-- -->

Estadística de las variables. Al ser dos variables cuantitativas
utilizamos el test de correlación de Pearson.

``` r
cor.test(peso_y_esperanza$average_weight.inches.., peso_y_esperanza$life_span, method = "pearson")
```

    ## 
    ##  Pearson's product-moment correlation
    ## 
    ## data:  peso_y_esperanza$average_weight.inches.. and peso_y_esperanza$life_span
    ## t = 1.5609, df = 1998, p-value = 0.1187
    ## alternative hypothesis: true correlation is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.008944702  0.078610595
    ## sample estimates:
    ##        cor 
    ## 0.03489991

Anális de correlación entre el ***peso y la altura***

Lo que queremos comprobar es que relación tiene \# Resultados

# Conclusión

# Referencias bibliográficas

Para elaborar este informe se ha utilizado el software R \[@R-base\] y
los paquetes *dplyr* \[@R-dplyr\], *ggplot2* \[@R-ggplot2\] y *knitr*
\[@R-knitr\].
