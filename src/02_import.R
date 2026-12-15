install.packages("readr")
library(aws.s3)

bucket_name <- "id3183"
file_path <- "Diffusion/Projet/Imput/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

str(loto_raw)
