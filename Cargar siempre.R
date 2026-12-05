datos_cortados <- read.csv("C:\\Users\\Francisco Bolívar\\Desktop\\Proyecto-GM1-Z2\\datos_cortados.csv")
glimpse(datos_cortados)

datos_cortados |> 
  mutate(habitat = as.factor(habitat)) |> 
  glimpse()

