#R for data Science

#------------------------------------------------------
#Capítulo 1: Visualización de datos
https://davidrsch.github.io/r4ds-es/data-visualize.html
#------------------------------------------------------
#Librerías
library(tidyverse); library(ggplot2); library(ggthemes)
#------------------------------------------------------

#Data frame: Variables en las columnas, observaciones en las filas
penguins

#Para visualizar el df:
view(penguins)
glimpse(penguins)


ggplot(data = penguins, mapping = aes(x = flipper_len, y = body_mass))+
  geom_point(aes(shape = species, colour = species), na.rm = TRUE) +            #na.rm elimina los datos a los que les faltan valores
  geom_smooth(method = "lm") +                                                  #El geom smooth, con el método de modelo lineal (lm), permite agregar la línea de tendencia
  scale_color_viridis_d() +                                                     #Esta función permite establecer la paleta de colores
  labs(title = "Masa corporal y longitud de aleta de pingüinos",                #labs permite agregar los nombres de los diferentes textos del gráfico. Con "color = " se cambia el nombre de la leyenda derecha
       subtitle = "Dimensiones para pingüinos Adelia, barbijo y papúa",
       x = "Flipper lenght", 
       y = "Body mass", 
       caption = "“Los datos provienen del paquete palmerpenguins“") +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"),                  #theme permite modificar las características de los textos de los gráficos
        plot.subtitle = element_text(hjust = 0.5),
        axis.title = element_text(size = 12, face = "bold"),
        legend.title = element_text(size = 12, face = "bold"),
        legend.text = element_text(face = "italic"),
        plot.caption = element_text(hjust = 0.5))

#----------
#Ejercicios
ggplot(data = penguins, mapping = aes(x = flipper_len, y = body_mass)) +
  geom_point(aes(colour = bill_dep)) +
  geom_smooth(method = "loess")

?penguins
?geom_smooth

#Otra forma de hacer las graficas, de manera concisa 
ggplot(penguins, aes(x = flipper_len, y = body_mass)) +                         #Se omite el "data" y "mapping"
  geom_point()

penguins |>                                                                     #Se sintetiza con un pipe " |> "
  ggplot(aes(x = flipper_len, y = body_mass)) +
           geom_point()
#----------













#Visualización de distribuciones

#VARIABLE CATEGÓRICA
ggplot(penguins, aes(x = species)) +
  geom_bar()

#Para reordenar las barras en función de las frecuencias: fct_infreq
ggplot(penguins, aes(x = fct_infreq(species))) +
  geom_bar()

?fct_infreq

#Para cambiar el color de las barras... ¿colour o fill?
ggplot(penguins, aes(species)) +
  geom_bar(aes(color = "red"))                                                  #color cambia el margen de las barras

ggplot(penguins, aes(species)) +
  geom_bar(aes(fill = "red"))                                                   #fill cambia el color interno de las barras

#VARIABLE CONTINUA
ggplot(penguins, aes(x = body_mass)) +
  geom_histogram(binwidth = 20)                                                 #binwidth cambia el ancho de las barras


ggplot(penguins, aes(x = body_mass)) +
  geom_histogram(bins= 25)                                                      #bins cambia el número de intervalos 

#Otra forma de visualizar la distribución: geom_density
ggplot(penguins, aes(x = body_mass)) +
  geom_density()


#Visualizando relaciones

#UNA VARIABLE NUMÉRICA Y UNA CATEGÓRICA
ggplot(penguins, aes(x = island, y = body_mass)) +
  geom_boxplot(aes(colour = island)) +                                                              
  geom_point(aes(colour = island),
             position = position_jitterdodge(                                   #Para colocar los puntos sobre los boxplots. Para evitar sobreposición, se usa position_jitterdodge, donde:
               jitter.width = 0.4,                                              #jitter.width: controla dispersión aleatoria de puntos
               dodge.width = 0.8))                                              #dodge.width: controla la separación de los grupos


#DOS VARIABLES CATEGÓRICAS
#Para evidenciar las frecuencias de cada especie por isla
ggplot(penguins, aes(x = island)) +
  geom_bar(aes(fill = species))

#Para evidenciar la proporción de cada especie por isla
ggplot(penguins, aes(x = island, fill = species)) +
  geom_bar(position = "fill") +                                                 #Position = "fill" permite ver las proporciones de las especies en cada isla; por eso, el eje Y cambia de valores
  labs(x = "Isla", 
       y = "Proporción")


#TRES VARIABLES
#En una sola gráfica, siendo difícil de visualizar
ggplot(penguins, aes(x = flipper_len, y = body_mass)) +
  geom_point(aes(colour = species, shape = island))

#Mejor, separar las gráficas en base a una variable con facet_wrap
ggplot(penguins, aes(x = flipper_len, y = body_mass)) +
  geom_point(aes(colour = species)) +
  facet_wrap(~island)

#GUARDAR GRÁFICOS:
#se adiciona al final de un código de ggplot el siguiente comando:
#ggsave(filename = "nombre")
                                                                                 
view(mpg)
glimpse(mpg)



  








