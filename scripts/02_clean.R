library(tidyverse)
raw <- read_csv("data/IoT_Electronic_Nose_Challenge.csv")
clean <- raw |>
  distinct() |> # After distinct() we have 150,000 rows 830 Duplicate rows removed
  mutate(
    Meat_Type = na_if(str_to_title(str_trim(Meat_Type)), ""),
    Packaging = na_if(str_to_lower(str_trim(Packaging)), ""),
    Target_Spoilage_Class = na_if(str_to_title(str_trim(Target_Spoilage_Class)), "")
  ) |>
  mutate(
    Packaging = case_when(
      Packaging %in% c("vacuum", "vac", "vacuum-sealed") ~ "Vacuum",
      Packaging %in% c("map", "m.a.p.", "modified_atmosphere") ~ "MAP",
      Packaging %in% c("aerobic", "aerobic-pack", "air") ~ "Aerobic",
      TRUE ~ NA_character_
    )
  )
table(clean$Meat_Type, useNA = "ifany")
table(clean$Packaging, useNA = "ifany")
clean <- clean |>
  mutate(
    Ambient_Temp_C = if_else(Ambient_Temp_C %in% c(-999,999,86),NA_real_,Ambient_Temp_C),
    # we add 86 b/c it has 126 values and we considerd it suspicious
    Ambient_Humidity_Pct = if_else(
      Ambient_Humidity_Pct < 0 | Ambient_Humidity_Pct > 100,
      NA_real_,
      Ambient_Humidity_Pct
    ),
    across(
      starts_with("Sensor_"),
      ~ if_else(.x %in% c(-1, 65535),
                NA_real_,
                as.numeric(.x))
    )
  )
clean <- clean |>
  distinct() |>
  mutate(
    Target_Spoilage_Class = factor(Target_Spoilage_Class,
    levels = c("Fresh", "Acceptable", "Spoiled")),
    Meat_Type = factor(Meat_Type),
    Packaging = factor(Packaging)
  )
clean |> 
      filter(!is.na(Target_Spoilage_Class)) |>
  count(Target_Spoilage_Class) |>
       mutate(percent = round(100 * n / sum(n),1))

summary(clean$Target_TVC_log10)
sum(is.na(clean$Target_TVC_log10)) #Based on this we have  1,112
sum(clean$Target_TVC_log10 < 0 , na.rm = TRUE)
sum(clean$Target_TVC_log10 == 0 , na.rm = TRUE)
sum(clean$Elapsed_Time_Hours < 0 , na.rm = TRUE)
sum(clean$Elapsed_Time_Hours == 0 , na.rm = TRUE)
sum(is.na(clean$Item_ID))
sum(duplicated(clean$Item_ID))
stopifnot(!any(duplicated(clean[c("Item_ID", "Elapsed_Time_Hours")])))

dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
write_csv(clean, "data/processed/iot_nose_clean.csv")
