datos <- read.csv("C:/Users/sofib/Desktop/Compu proyecto PEZ/fish_data.csv")

datos_cortados <- datos |> 
  select(average_length.inches.., average_weight.inches.., habitat, ph_of_water, life_span)

write.csv(datos_cortados, "datos_cortados.csv", row.names = FALSE)


#10/12/26

list.files()

variables <- read.csv("datos_cortados.csv") (#para crear un objeto de lso datos completos)
  
peso_y_esperanza <- variables |> dplyr::select(average_weight.inches.., life_span)

boxplot(peso_y_esperanza$average_weight.inches.., main = "outliers en peso")


library(ggplot2)

ggplot(peso_y_esperanza, aes(x = average_weight.inches.., y = life_span)) +
  geom_point(alpha = 0.4, color = "steelblue") +        # Puntos semitransparentes (tienes 2000 filas)
  geom_smooth(method = "lm", color = "darkred") +      # Línea de tendencia (regresión lineal)
  labs(
    title = "Relación entre el peso y la esperanza de vida",
    x = "Peso promedio",
    y = "Esperanza de vida (años)"
  ) +
  theme_minimal()

cor.test(peso_y_esperanza$average_weight.inches.., peso_y_esperanza$life_span, method = "pearson")
