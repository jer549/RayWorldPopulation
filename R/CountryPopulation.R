#' Country Population Plot
#'
#' @param country_name A string giving the country name
#' @return A ggplot object
#' @export

CountryPopulation <- function(country_name) {

  if (!country_name %in% WorldPopulation$Country) {
    stop("i don't have that country dude")
  }

  WorldPopulation %>%
    filter(Country == country_name) %>%
    ggplot(aes(x = Year, y = Population)) +
    geom_line() +
    labs(
      title = country_name,
      x = "Year",
      y = "Population"
    ) +
    theme_minimal()
}
