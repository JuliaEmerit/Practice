#' dl_wildfinder_data
#' 
#' Dowmnload and creates files from (https://rdatatoolbox.github.io), aims to download the 
#' [WWF WildFinder](https://www.worldwildlife.org/pages/wildfinder-database)
#' database (World Wildlife Fund 2006).
#'
#' @param filename Name of the file as defined on (https://rdatatoolbox.github.io),aims to download the 
#' [WWF WildFinder](https://www.worldwildlife.org/pages/wildfinder-database) 
#' database (World Wildlife Fund 2006).
#' @param path Path where the files are created
#'
#' @return no return
#'
#' @examples dl_wildfinder_data(wildfinder-ecoregions_list.csv)

dl_wildfinder_data <- function (filename, path = here::here("data", "wildfinder")){

base_url <- "https://raw.githubusercontent.com/rdatatoolbox/datarepo/main/data/wildfinder/"
full_url <- paste0(base_url, filename)
dest_file <- file.path(path, filename)
utils::download.file(
  url = full_url,
  destfile = dest_file,
  mode = "wb"
)
  return(invisible(NULL))
}
