count_ursidae <- function (file = ecoregions_merged){
 
  file |> 
    dplyr::group_by(sci_name) |>
    dplyr::count(ecoregion)


}