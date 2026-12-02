#' merge_julia
#'
#' @param file1 a file I want to merge 
#' @param file2 other file I want to merge 
#' @param file3 Other file I want to merge 
#'
#' @returns no return 
#'
#' @export
#' @examples
merge_julia <- function (file1=mammals_list , file2=ecoregions_species, file3= ecoregions_list){
  ecoregions_merged <- merge(file1, file2, by = "species_id", all=TRUE, no.dups=FALSE)
  ecoregions_merged <- merge(ecoregions_merged, file3, by = "ecoregion_id", all=TRUE, no.dups=FALSE)
  ecoregions_merged <- ecoregions_merged[!is.na(ecoregions_merged$family),]
  return(invisible(NULL))
}

