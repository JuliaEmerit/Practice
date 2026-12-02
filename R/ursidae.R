#' Ursidae 
#' 
#' keeps only Ursidae in file mammals_list
#'
#' @param file default mammals_list
#'
#' @returns no return
#'
#' @export
#' @examples
ursidae <- function (file = mammals_list) {
  urs <- file[(file$family=="Ursidae" ),]
  return(urs)
}