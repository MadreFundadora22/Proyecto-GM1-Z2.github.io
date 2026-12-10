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

Código utilizado para seleccionar las variables a tener en cuenta

``` default
library(dplyr)

datos <- read.csv("fish_data.csv")

datos_cortados <- datos |> 
  select(average_length.inches.., average_weight.inches.., habitat, ph_of_water, life_span)

write.csv(datos_cortados, "datos_cortados.csv", row.names = FALSE)
```

A partir de aquí trabajamos con los datos y variables seleccionadas

# Materiales y métodos

# Resultados

# Conclusión

# Referencias bibliográficas

Para elaborar este informe se ha utilizado el software R \[@R-base\] y
los paquetes *dplyr* \[@R-dplyr\], *ggplot2* \[@R-ggplot2\] y *knitr*
\[@R-knitr\].

## Análisis de lifespan respecto al habitat

Primero, se tuvo que leer el csv “datos-cortados.csv” para acto seguido
poner los datos que tenían tipo caracter (chr) a otro tipo que nos
permitirá darle categorías: factor (fct)

``` r
datos_cortados <- read.csv("C:\\Users\\Francisco Bolívar\\Desktop\\Proyecto-GM1-Z2\\datos_cortados.csv")
```

``` r
datos_cortados |> 
  mutate(habitat = as.factor(habitat)) |> 
  glimpse()
```

    ## Rows: 2,000
    ## Columns: 5
    ## $ average_length.inches.. <dbl> 14.69, 1.32, 14.23, 2.54, 13.10, 15.20, 16.17,…
    ## $ average_weight.inches.. <dbl> 5.87, 3.86, 12.09, 3.20, 9.81, 8.99, 5.08, 13.…
    ## $ habitat                 <fct> ponds, idlewater, lakes, rivers, lakes, lakes,…
    ## $ ph_of_water             <dbl> 6.2, 6.8, 7.9, 6.7, 7.8, 7.8, 6.3, 6.7, 7.6, 6…
    ## $ life_span               <dbl> 10.9, 5.2, 25.3, 16.4, 3.2, 21.6, 10.9, 23.1, …

‘Habitat’ tendría que ir en el eje X ya que se trata de una variable
categórica, por lo que ‘Lifespan’ (una variable cuantitativa continua)
se pondrá en el eje Y. Esto en el caso del gráfico elegido (boxplot)

Se utiliza el boxplot y la estadística descriptiva por grupo como una
forma visual y resumen para iniciar con el análisis estadístico. En
estas se pueden ver el tamaño de muestra, las medianas, la dispersión en
los rangos intercuartílicos y los valores atípicos de la esperanza de
vida en cada uno de los distintos hábitats.

``` r
datos_cortados |> 
  group_by(habitat) |> 
  summarise(N = n()) |> 
  mutate(percent = scales::percent(N / sum(N)))
```

    ## # A tibble: 5 × 3
    ##   habitat              N percent
    ##   <chr>            <int> <chr>  
    ## 1 idlewater          385 19.25% 
    ## 2 lakes              418 20.90% 
    ## 3 ponds              406 20.30% 
    ## 4 rivers             395 19.75% 
    ## 5 slowmovingwaters   396 19.80%

``` r
datos_cortados |> 
  ggplot(aes(x = habitat, y = life_span, color = habitat)) +
  geom_boxplot(show.legend = TRUE, outliers = TRUE) +
  labs(title = "Life span distribution", x = "", y = "")
```

![](index_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->

``` r
datos_cortados |> 
  select(habitat, life_span) |>
  summary()
```

    ##       habitat       life_span    
    ##  Length   :2000   Min.   : 1.00  
    ##  N.unique :   5   1st Qu.: 7.80  
    ##  N.blank  :   0   Median :14.40  
    ##  Min.nchar:   5   Mean   :14.37  
    ##  Max.nchar:  16   3rd Qu.:20.90  
    ##                   Max.   :28.00

``` r
datos_cortados |> 
  group_by(habitat) |> 
  summarise(
    n = n(),
    media = mean(life_span, na.rm = TRUE),
    sd = sd(life_span, na.rm = TRUE),
    mediana = median(life_span, na.rm = TRUE),
    iqr = IQR(life_span, na.rm = TRUE),
    min = min(life_span, na.rm = TRUE),
    max = max(life_span, na.rm = TRUE))
```

    ## # A tibble: 5 × 8
    ##   habitat              n media    sd mediana   iqr   min   max
    ##   <chr>            <int> <dbl> <dbl>   <dbl> <dbl> <dbl> <dbl>
    ## 1 idlewater          385  13.8  7.68    13.5  13.3   1    28  
    ## 2 lakes              418  14.2  7.87    14.0  13.4   1.1  28  
    ## 3 ponds              406  14.2  7.63    14.8  12.5   1.1  27.9
    ## 4 rivers             395  14.8  7.72    15.2  13     1.1  28  
    ## 5 slowmovingwaters   396  14.8  7.61    15.1  13.3   1.2  28

Hecho este primer análisis, se tendría que elegir entre una prueba
paramétrica o no paramétrica. Para esto, necesitamos primero hacer una
prueba como Shapiro-Wilk, el cual con muestras grandes incluso pequeñas
desviaciones pueden dar un p valor \< 0,05)

``` r
by(datos_cortados$life_span, datos_cortados$habitat, shapiro.test)
```

    ## datos_cortados$habitat: idlewater
    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  dd[x, ]
    ## W = 0.95213, p-value = 7.53e-10
    ## 
    ## ------------------------------------------------------------ 
    ## datos_cortados$habitat: lakes
    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  dd[x, ]
    ## W = 0.95459, p-value = 4.782e-10
    ## 
    ## ------------------------------------------------------------ 
    ## datos_cortados$habitat: ponds
    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  dd[x, ]
    ## W = 0.96052, p-value = 5.548e-09
    ## 
    ## ------------------------------------------------------------ 
    ## datos_cortados$habitat: rivers
    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  dd[x, ]
    ## W = 0.95686, p-value = 2.343e-09
    ## 
    ## ------------------------------------------------------------ 
    ## datos_cortados$habitat: slowmovingwaters
    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  dd[x, ]
    ## W = 0.9566, p-value = 2.074e-09

Esta prueba se aplicó en cada categoría de hábitat para comprobar si los
datos seguían una distribución normal.

Los p-valores han resultado inferiores a 0,05 debido a la alta
sensibilidad de la prueba a muestras de gran tamaño, pero los
estadísticos W cercanos a 1 nos indican que hay una distribución
simétrica. De forma visual, se puede ver en la simetría del boxplot.

Acto seguido, se realizó la prueba de homogeneidad de varianzas de
Levene para verificar que la varianza de la esperanza de vida sea
similar en todos los hábitats.

``` r
leveneTest(life_span ~ habitat, data = datos_cortados)
```

    ## Warning in leveneTest.default(y = y, group = group, ...): group coerced to
    ## factor.

    ## Levene's Test for Homogeneity of Variance (center = median)
    ##         Df F value Pr(>F)
    ## group    4  0.2689 0.8981
    ##       1995

El resultado muestra que no existen diferencias significativas entre las
varianzas de los grupos ya que el pvalor es 0.8981.

Después, tras comprobar la homocedasticidad y contar con un tamaño de
muestra elevado, se utiliza un modelo ANOVA para contrastar la hipótesis
nula de que la esperanza de vida es igual en todos los hábitats frente a
la alternativa, de que al menos un grupo difiere.

``` r
modelo_anova <- aov(life_span ~ habitat, data = datos_cortados)
summary(modelo_anova)
```

    ##               Df Sum Sq Mean Sq F value Pr(>F)
    ## habitat        4    277   69.17   1.165  0.324
    ## Residuals   1995 118427   59.36

El modelo indicó que la variabilidad entre hábitats es atribuible al
azar, no a un efecto real del entorno.
