PREDICCIÓN DE LA ESPERANZA DE VIDA DEL PEZ COMETA DORADO
================
Lucia Bolivar PerezMaria Gonzalez MartinSofia Ibarra AndreuMaría Torres
Fernández
2026-12-16

# Introducción

El pez dorado cometa (***Carassius auratus***), también concocido como
Goldfish Cometa, es un pez que se originó en Estados Unidos a partir del
pez dorado común.

Por una parte, se caracteriza por presentar una amplia gama de
coloraciones y un cuerpo alargado con una de cola caudal larga y única.
En cuanto a su tamaño, normalmente crece hasta una longitud de 30
centímetros cuando se encuentra en condiciones óptimas.

Este pez se encuentra en una gran variedad de hábitats desde estanques
hasta ríos lentos y lagos obteniendo su alimento normalmente en el fondo
de estos.

Por otra parte, la diferenciación entre machos y hembras puede abordarse
mediante la observación de características físicas y reproductivas, así
como de determinados comportamientos durante el apareamiento pero a
pesar de esto distinguir entre machos y hembras puede ser un desafío.

Además, con el cuidado adecuado y en condiciones óptimas, pueden vivir
entre 10 y 15 años, y algunos incluso más, superando los 20 o 30 años.
Las condiciones óptimas incluyen:

- Temperatura: 18–22°C
- pH: 6.5–8.0
- Volumen mínimo: 150 ml

<<<<<<< HEAD
Una buena filtración es crucial, ya que los goldfish producen una
cantidad considerable de desechos. Los cambios regulares de agua y un
ciclo de nitrógeno estable son clave para mantener la salud.

Código utilizado para recortar las variables a analizar:

``` default
=======
Debido a estas características, resulta muy interesante estudiar cómo
determinados factores individuales pueden estar relacionados con la
esperanza de vida de esta especie. Por ello, a continuación, se
analizarán diferentes variables.
>>>>>>> dfe3e08a67e46589f29e120f5c3a8b5dca77f0e8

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

<<<<<<< HEAD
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
=======
Para elaborar este informe se ha utilizado el software R ([R Core Team
2026](#ref-R-base)) y los paquetes *dplyr* ([Wickham, François, et al.
2026](#ref-R-dplyr)), *ggplot2* ([<span class="nocase">Wickham, Chang,
et al.</span> 2026](#ref-R-ggplot2)), *knitr* ([Xie 2026](#ref-R-knitr))
y *car* ([Fox et al. 2026](#ref-R-car)).
>>>>>>> dfe3e08a67e46589f29e120f5c3a8b5dca77f0e8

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

## pH

Antes de entrar en las comparaciones, conviene observar cómo se comporta
el pH del agua `ph_of_water` en el conjunto de datos analizado
`datos_cortados`.

Presenta:

- Un valor mínimo de 6.
- Un valor máximo de 8.
- Una media de 7.01.
- Una mediana de 7 (con una desviación típica de 0.58).

Esto nos da una referencia base de en qué rango de pH se mueven los
registros antes de comprobar si guarda relación con la esperanza de vida
o cambia según el hábitat.

### Relación pH con hábitat

Para analizar la relación entre el pH del agua y el hábitat tenemos en
cuenta que son dos tipos de variables diferentes.

- pH (ph_of_water): variable cuantitativa.
- Hábitat (habitat): variable cualitativa.

Por tanto, aquí no utilizariamos una correlación de Pearson ya que lo
que queremos comprobar es si el pH del agua cambia dependiendo del tipo
de hábitat.

**Hipótesis**

- H0 (hipótesis nula): No existen diferencias estadísticamente
  significativas en el pH del agua entre los distintos tipos de hábitat.

- H1 (hipótesis alternativa): Existen diferencias estadísticamente
  significativas en el pH del agua entre al menos dos tipos de hábitat.

#### Metodología pH y habitat

Se utiliza un gráfico de violín para comparar la distribución de los
valores de pH en los diferentes hábitats. Este gráfico permite observar
la concentración y dispersión de los datos en cada tipo de hábitat.

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/grafico-pH-habitat-1.png" alt="Figura 1. Distribución del pH del agua según el tipo de hábitat." width="60%" />
<p class="caption">

Figura 1. Distribución del pH del agua según el tipo de hábitat.
</p>

</div>

Al contar con varios tipos de hábitat, se aplicó la prueba no
paramétrica de **Kruskal-Wallis**, que permite comparar el pH entre
varios grupos:

``` r
testkruskal <- kruskal.test(ph_of_water ~ habitat, data = datos_cortados)
```

Se obtuvo un valor de chi^2 de 2.3104 y un valor p de 0.6789. Dado que
el valor p es superior a 0,05, no se rechaza la hipótesis nula. Por
tanto, no se encontraron diferencias estadísticamente significativas en
los valores de pH entre los distintos hábitats.

### Relación pH con la esperanza de vida

Dado que tanto el pH del agua como la esperanza de vida son variables
cuantitativas continuas, se empleó la correlación de Pearson y un modelo
de regresión lineal simple para evaluar la dirección, intensidad y
significación de una posible relación lineal entre ambas.

**Hipótesis**

- H0 (hipótesis nula): No existe una correlación estadísticamente
  sigificativa entre el pH del agua y la esperanza de vida de los peces
  Goldfish cometa.

- H1 (hipótesis alternativa): Existe una correlación estadísticamente
  significativa entre el pH del agua y la esperanza de vida de los peces
  Goldfish cometa.

#### Metodología pH y vida

En primer lugar, se realizó un análisis de correlación de **Pearson**
para estudiar la dirección y la intensidad de la relación lineal entre
el pH del agua y la esperanza de vida.

``` r
datos_cortados |>
  summarize(Total_casos = n(),
            correlacion = cor(ph_of_water, life_span))
```

    ##   Total_casos correlacion
    ## 1        2000 -0.03791255

El análisis de correlación de Pearson obtuvo un coeficiente de -0.0379,
lo que indica una asociación lineal negativa entre el pH del agua y la
esperanza de vida de los peces Goldfish Cometa. Por tanto, los
resultados muestran que ambas variables presentan una relación lineal
muy débil.

Posteriormente, se elaboró un diagrama de dispersión para representar
ambas variables, incorporando una recta de regresión lineal y su
intervalo de confianza.

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/grafico-ph-vida-1.png" alt="Figura 2. Relación entre el pH del agua y la esperanza de vida del pez cometa." width="60%" />
<p class="caption">

Figura 2. Relación entre el pH del agua y la esperanza de vida del pez
cometa.
</p>

</div>

Finalmente, se ajustó un modelo de regresión lineal para estudiar la
relación entre el pH y la esperanza de vida, obteniendo el coeficiente
de determinación (R²) y la significación estadística de la pendiente.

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

El modelo de regresión lineal presentó una pendiente negativa de
-0.5059, con un valor de significación de 0.0901. Al ser superior al
nivel de significación establecido (α = 0,05), la relación no resultó
estadísticamente significativa y por ello no se rechaza la hipótesis
nula (H0).

Además, R² es 0.0014 lo que indica que el pH explica aproximadamente el
0.14 % de la variabilidad observada en la esperanza de vida.

### Relación pH con la longitud

Dado que tanto el pH del agua como la longitud son variables
cuantitativas continuas, se volvió a emplear la correlación de Pearson y
un modelo de regresión lineal simple.

**Hipótesis**

- H0 (hipótesis nula): No existe una correlación estadísticamente
  sigificativa entre el pH del agua y la longitud de los peces Goldfish
  cometa.

- H1 (hipótesis alternativa): Existe una correlación estadísticamente
  significativa entre el pH del agua y la longitud de los peces Goldfish
  cometa.

#### Metodología pH y logitud

En primer lugar, se realizó un análisis de correlación de **Pearson**.

``` r
datos_cortados |>
  summarize(Total_casos = n(),
            correlacion = cor(ph_of_water, average_length.inches..))
```

    ##   Total_casos correlacion
    ## 1        2000 -0.01824922

El análisis de correlación de Pearson obtuvo un coeficiente de -0.0182,
lo que indica una asociación lineal negativa entre el pH del agua y la
esperanza de vida de los peces Goldfish Cometa. Por tanto, los
resultados muestran que ambas variables presentan una relación lineal
muy débil.

Posteriormente, se elaboró un diagrama de dispersión para representar
ambas variables, incorporando una recta de regresión lineal y su
intervalo de confianza.

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/grafico-ph-lg-1.png" alt="Figura 3. Relación entre el pH del agua y la longitud del pez cometa." width="60%" />
<p class="caption">

Figura 3. Relación entre el pH del agua y la longitud del pez cometa.
</p>

</div>

Finalmente, se ajustó un modelo de regresión lineal para estudiar la
relación entre el pH y la esperanza de vida, obteniendo el coeficiente
de determinación (R²) y la significación estadística de la pendiente.

``` r
modelo2 <- lm(average_length.inches.. ~ ph_of_water , data = datos_cortados)
summary(modelo2)
```

    ## 
    ## Call:
    ## lm(formula = average_length.inches.. ~ ph_of_water, data = datos_cortados)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -9.6719 -4.6879  0.1716  4.5962  9.5299 
    ## 
    ## Coefficients:
    ##             Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)  11.7811     1.5053   7.826 8.09e-15 ***
    ## ph_of_water  -0.1745     0.2139  -0.816    0.415    
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 5.522 on 1998 degrees of freedom
    ## Multiple R-squared:  0.000333,   Adjusted R-squared:  -0.0001673 
    ## F-statistic: 0.6656 on 1 and 1998 DF,  p-value: 0.4147

El modelo de regresión lineal presentó una pendiente negativa de
-0.1745, con un valor de significación de 0.4147. Al ser superior al
nivel de significación establecido (α = 0,05), la relación no resultó
estadísticamente significativa y por ello no se rechaza la hipótesis
nula (H0).

Además, R² es 3^{-4} lo que indica que el pH explica aproximadamente el
0.03 % de la variabilidad observada en la esperanza de vida.

# Conclusión

# Referencias bibliográficas

# Información de la sesión

A continuación se muestra la información de la sesión de R utilizada
para generar el documento.

    ## R version 4.6.2 (2026-10-29 ucrt)
    ## Platform: x86_64-w64-mingw32/x64
    ## Running under: Windows 11 x64 (build 26300)
    ## 
    ## Matrix products: default
    ##   LAPACK version 3.12.1
    ## 
    ## locale:
    ## [1] LC_COLLATE=Spanish_Spain.utf8  LC_CTYPE=Spanish_Spain.utf8   
    ## [3] LC_MONETARY=Spanish_Spain.utf8 LC_NUMERIC=C                  
    ## [5] LC_TIME=Spanish_Spain.utf8    
    ## 
    ## time zone: Europe/Madrid
    ## tzcode source: internal
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## other attached packages:
    ## [1] car_3.1-5     carData_3.0-6 knitr_1.52    ggplot2_4.0.5 dplyr_1.2.1  
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] Matrix_1.7-6       gtable_0.3.6       compiler_4.6.2     tidyselect_1.2.1  
    ##  [5] splines_4.6.2      scales_1.4.0       yaml_2.3.12        fastmap_1.2.0     
    ##  [9] lattice_0.23-1     R6_2.6.1           labeling_0.4.3     generics_0.1.4    
    ## [13] Formula_1.2-6      tibble_3.3.1       pillar_1.11.1      RColorBrewer_1.1-3
    ## [17] rlang_1.3.0        xfun_0.63          S7_1.0.1           cli_3.6.6         
    ## [21] withr_3.0.3        magrittr_2.0.5     mgcv_1.9-4         digest_0.6.39     
    ## [25] grid_4.6.2         rstudioapi_0.19.0  lifecycle_1.0.5    nlme_3.1-171      
    ## [29] vctrs_0.7.3        evaluate_1.0.5     glue_1.8.1         farver_2.1.2      
    ## [33] abind_1.4-8        rmarkdown_2.32     tools_4.6.2        pkgconfig_2.0.3   
    ## [37] htmltools_0.5.9

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-R-car" class="csl-entry">

Fox, John, Sanford Weisberg, and Brad Price. 2026. *Car: Companion to
Applied Regression*. <https://github.com/bprice2652/car_repo>.

</div>

<div id="ref-R-base" class="csl-entry">

R Core Team. 2026. *R: A Language and Environment for Statistical
Computing*. R Foundation for Statistical Computing.
<https://doi.org/10.32614/R.manuals>.

</div>

<div id="ref-R-ggplot2" class="csl-entry">

<span class="nocase">Wickham, Hadley, Winston Chang, Lionel Henry, et
al.</span> 2026. *Ggplot2: Create Elegant Data Visualisations Using the
Grammar of Graphics*. <https://ggplot2.tidyverse.org>.

</div>

<div id="ref-R-dplyr" class="csl-entry">

Wickham, Hadley, Romain François, Lionel Henry, Kirill Müller, and Davis
Vaughan. 2026. *Dplyr: A Grammar of Data Manipulation*.
<https://dplyr.tidyverse.org>.

</div>

<div id="ref-R-knitr" class="csl-entry">

Xie, Yihui. 2026. *Knitr: A General-Purpose Package for Dynamic Report
Generation in r*. <https://yihui.org/knitr/>.

</div>

</div>
