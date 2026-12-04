library(tidyverse)
library(dplyr)
breeding<-read.csv("breedingSummary-TTOR1891-20261202.csv")
sites<-read.csv("siteDescriptions-TTOR1891-20261202.csv")
species<-read.csv("speciesSummary-TTOR1891-20261202.csv")

#filtering out years besides 2026
breeding_2026<-breeding %>%
  filter(substr(Date, 1, 4) == "2026")

#species data from 2026
species_2026<-read.csv("species26.csv")

species_2026 <- species_2026[-(1:4), ]
