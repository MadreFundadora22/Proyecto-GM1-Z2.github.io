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

``` r
datos <- read.csv("fish_data.csv")
```

La siguiente tabla muestra los diez primeros registros del conjunto de
datos `fish_data`

| id | average_length.inches.. | average_weight.inches.. | habitat | ph_of_water | color | Gender | life_span |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| 1 | 14.69 | 5.87 | ponds | 6.2 | Reddish_Orange | FALSE | 10.9 |
| 2 | 1.32 | 3.86 | idlewater | 6.8 | Calico | TRUE | 5.2 |
| 3 | 14.23 | 12.09 | lakes | 7.9 | Reddish_Orange | TRUE | 25.3 |
| 4 | 2.54 | 3.20 | rivers | 6.7 | White | FALSE | 16.4 |
| 5 | 13.10 | 9.81 | lakes | 7.8 | Orange | TRUE | 3.2 |
| 6 | 15.20 | 8.99 | lakes | 7.8 | White | FALSE | 21.6 |
| 7 | 16.17 | 5.08 | ponds | 6.3 | Red_and_Silver | FALSE | 10.9 |
| 8 | 13.74 | 13.01 | rivers | 6.7 | White | FALSE | 23.1 |
| 9 | 13.21 | 5.22 | lakes | 7.6 | Black_and_Orange | FALSE | 5.4 |
| 10 | 19.04 | 15.54 | rivers | 6.7 | Calico | TRUE | 8.6 |

Tabla 1. Primeras diez filas del dataset

Código utilizado para seleccionar las variables a tener en cuenta.

``` r
datos_cortados <- datos |> 
  select(average_length.inches.., average_weight.inches.., habitat, ph_of_water, life_span)

write.csv(datos_cortados, "datos_cortados.csv", row.names = FALSE)
```

A partir de aquí trabajamos con los datos y variables seleccionadas.

# Materiales y métodos

# Resultados

## Relación pH con hábitat

Para analizar la relación entre el pH del agua y el hábitat tenemos en
cuenta que son dos tipos de variables diferentes.

- pH (ph_of_water): variable cuantitativa.
- Hábitat (habitat): variable cualitativa

Por tanto, aquí no utilizariamos una correlación de Pearson ya que lo
que queremos comprobar es si el pH del agua cambia dependiendo del tipo
de hábitat.

### Hipótesis

H0 (hipótesis nula): No existen diferencias estadísticamente
significativas en el pH del agua entre los distintos tipos de hábitat.

H1 (hipótesis alternativa): Existen diferencias estadísticamente
significativas en el pH del agua entre al menos dos tipos de hábitat.

### Metodología pH y habitat

Se utiliza un gráfico de violín para comparar la distribución de los
valores de pH en los diferentes hábitats. Este gráfico permite observar
la concentración y dispersión de los datos en cada grupo.

<img src="index_files/figure-gfm/grafico pH y habitat-1.png" alt="" style="display: block; margin: auto;" />

Al tener varios tipos de hábitat, empezamos utilizando Kruskal-Wallis,
que permite comparar el pH entre varios grupos:

``` r
kruskal.test(ph_of_water ~ habitat, data = datos_cortados)
```

    ## 
    ##  Kruskal-Wallis rank sum test
    ## 
    ## data:  ph_of_water by habitat
    ## Kruskal-Wallis chi-squared = 2.3104, df = 4, p-value = 0.6789

Se obtuvo un valor de (chi^2 = 2,3104) y un valor p = 0,6789.

Dado que el valor p es superior a 0,05, no se rechaza la hipótesis nula.
Por tanto, no se encontraron diferencias estadísticamente significativas
en los valores de pH entre los distintos hábitats.

Como análisis complementario, también se realizó un ANOVA:

``` r
modelo2 <- aov(ph_of_water ~ habitat, data = datos_cortados)
summary(modelo2)
```

    ##               Df Sum Sq Mean Sq F value Pr(>F)
    ## habitat        4    0.8  0.1979   0.593  0.668
    ## Residuals   1995  665.8  0.3337

``` r
shapiro.test(residuals(modelo2))
```

    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  residuals(modelo2)
    ## W = 0.95458, p-value < 2.2e-16

``` r
leveneTest(ph_of_water ~ habitat, data = datos_cortados)
```

    ## Levene's Test for Homogeneity of Variance (center = median)
    ##         Df F value Pr(>F)
    ## group    4  1.2331 0.2947
    ##       1995

Muestra un resultado similar (F = 0,593; p = 0,668), reforzando la
ausencia de diferencias estadísticamente significativas.

## Relación pH con la esperanza de vida

Se va a analizar si existe una relación estadísticamente significativa
entre el pH del agua y la esperanza de vida de los peces Goldfish
Cometa.

### Hipótesis

H0 (hipótesis nula): No existe una correlación estadísticamente
sigificativa entre el pH del agua y la esperanza de vida de los peces
Goldfish cometa.

H1 (hipótesis alternativa): Existe una correlación estadísticamente
significativa entre el pH del agua y la esperanza de vida de los peces
Goldfish cometa.

### Metodología pH y vida

En primer lugar, se realizó un análisis de correlación de Pearson para
estudiar la dirección y la intensidad de la relación lineal entre el pH
del agua y la esperanza de vida.

``` r
datos_cortados |>
  summarize(Total_casos = n(),
            correlacion = cor(ph_of_water, life_span)) |>
  pull(correlacion)
```

    ## [1] -0.03791255

El análisis de correlación de Pearson obtuvo un coeficiente de r =
−0,0379, lo que indica una asociación lineal negativa prácticamente nula
entre el pH del agua y la esperanza de vida de los peces Goldfish
Cometa. Por tanto, los resultados muestran que ambas variables presentan
una relación lineal muy débil.

Posteriormente, se elaboró un diagrama de dispersión para representar
ambas variables, incorporando una recta de regresión lineal y su
intervalo de confianza.

<img src="index_files/figure-gfm/gráfico ph-1.png" alt="" style="display: block; margin: auto;" />

Finalmente, se ajustó un modelo de regresión lineal simple para estudiar
la relación entre el pH y la esperanza de vida, obteniendo el
coeficiente de determinación (R²) y la significación estadística de la
pendiente.

``` r
modelo1 <- lm(life_span ~ ph_of_water , data = datos_cortados)
summary(modelo1)
```

    ## 
    ## Call:
    ## lm(formula = life_span ~ ph_of_water, data = datos_cortados)
    ## 
    ## Residuals:
    ##      Min       1Q   Median       3Q      Max 
    ## -13.6838  -6.5255   0.0697   6.4357  13.9245 
    ## 
    ## Coefficients:
    ##             Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)  17.9206     2.0999   8.534   <2e-16 ***
    ## ph_of_water  -0.5059     0.2983  -1.696   0.0901 .  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 7.702 on 1998 degrees of freedom
    ## Multiple R-squared:  0.001437,   Adjusted R-squared:  0.0009376 
    ## F-statistic: 2.876 on 1 and 1998 DF,  p-value: 0.09007

Se estableció un nivel de significación de 0,05. El análisis de
correlación de Pearson obtuvo un coeficiente de r = −0,0379, indicando
una correlación *negativa* prácticamente nula entre el pH del agua y la
esperanza de vida.

Por otro lado, el modelo de regresión lineal presentó una pendiente
negativa de −0,5059, con un valor de significación de p = 0,0901. Al ser
superior al nivel de significación establecido (α = 0,05), la relación
no resultó estadísticamente significativa.

Además, el coeficiente de determinación (R² = 0,001437) indica que el pH
explica aproximadamente el 0,14 % de la variabilidad observada en la
esperanza de vida.

# Conclusión

# Referencias bibliográficas

Para elaborar este informe se ha utilizado el software R \[@R-base\] y
los paquetes *dplyr* \[@R-dplyr\], *ggplot2* \[@R-ggplot2\] y *knitr*
\[@R-knitr\].
