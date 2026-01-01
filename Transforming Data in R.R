
library("tidyverse")

star <- starwars
star

view(star)

#filtering
filter(star, species == "Droid")
filter(star, eye_color == "red" | eye_color == "yellow" | eye_color == "orange")

#select
select(star, name, birth_year, homeworld, species, starships)

#mutate
star <- mutate(star, bmi = mass/(height/100)^2)
select(star, name:bmi)

#transmute
star.trans <- transmute(star, bmi2 = mass/(height/100)^2)
star.trans

#arrange
arrange(star, desc(mass))

#grouping and summarising
summarize(star, avg.height = mean(height, na.rm = T))

star.species <- group_by(star, species)
summarize(star.species, avg.height = mean(height, na.rm = T))

#sample
sample_n(star, 10)
sample_frac(star, 0.1)
sample_n(star, 3, replace = TRUE)

#PIPE OPERATOR
star %>%
  group_by(species) %>%
  summarise(count = n(), mass = mean(mass, na.rm = T)) %>%
  filter(count > 1)


