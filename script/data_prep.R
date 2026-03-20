#dispersal

#species filtering
library(readxl)
species_lalashan <- read_excel("data/dispersal_taiwan/species_list.xlsx")
species_lopeishan <- read_excel("data/dispersal_taiwan/species_list.xlsx", sheet = 3)
species_ht <- read_excel("data/dispersal_taiwan/species_list.xlsx", sheet = 2)

#read chinese dispersal traits db
CSTD_v1_copy <- read_excel("data/dispersal_taiwan/CSTD_v1 copy.xlsx")

lalashan_disp <- CSTD_v1_copy[CSTD_v1_copy$Species_accepted %in% species_lalashan$x,]
length(unique(lalashan_disp$Species_accepted))#11

ht_disp <- CSTD_v1_copy[CSTD_v1_copy$Species_accepted %in% species_ht$...1,]
length(unique(ht_disp$Species_accepted))#15

lopeishan_disp <- CSTD_v1_copy[CSTD_v1_copy$Species_accepted %in% species_lopeishan$學名,]
length(unique(lopeishan_disp$Species_accepted))#18

unique(lopeishan_disp$Species_accepted)
unique(lopeishan_disp$Trait)

