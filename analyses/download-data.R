## Destination path ----
path <- here::here("data", "wildfinder")

## Create destination directory ----
dir.create(path, showWarnings = FALSE, recursive = TRUE)


dl_wildfinder_data("wildfinder-ecoregions_list.csv")
dl_wildfinder_data("wildfinder-ecoregions_species.csv")
dl_wildfinder_data("wildfinder-mammals_list.csv")
