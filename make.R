##################################################################
#
#make.R: Fichier d'execution du projet
#
##################################################################
#practice
#Author: Julia Emerit
#Date: 30/11/2026


## Installation des packages manquants ----
pak::local_install_deps()

## Chargement des packages et des fonctions R ----
devtools::load_all()

#create directory
dir.create(here::here("outputs"))
dir.create(here::here("figures"))

#Run project
source (here::here("analyses", "download-data.R"))