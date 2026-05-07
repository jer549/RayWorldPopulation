library(testthat)

test_that("invalid country gives error", {

  expect_error(CountryPopulation("Narnia"))

})
