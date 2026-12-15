loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date                                            
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

?stringr::str_trim()
loto <- loto |> 
  mutate(jour_de_tirage = str_trim(jour_de_tirage))

loto <- loto|>
  select(
    -contains("second_tirage"),   #supp tous les noms de col ayant second_tirage
    -contains("code"),
    -date_de_forclusion,
    -numero_7,
    -devise,
    -"...50"
  )


str(loto)



aws.s3::s3write_using(
  x = loto,
  FUN = readr::write_delim,
  delim = ";",
  object = "Diffusion/Projet/Imput/loto.csv",
  bucket = bucket_name,
  opts = list("region" = "")
)

