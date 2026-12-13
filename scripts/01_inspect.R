getwd()
library(tidyverse)
library(lubridate)
dir.create("data", showWarnings = FALSE)
dir.create("scripts", showWarnings = FALSE)
dir.create("output/plots", recursive = TRUE, showWarnings = FALSE)
dir.create("output/tables", recursive = TRUE, showWarnings = FALSE)
list.files("output")
list.files(recursive = TRUE, include.dirs = TRUE)
list.files("data")
raw <- read_csv("data/IoT_Electronic_Nose_Challenge.csv")
glimpse(raw)
colSums(is.na(raw))
table(colSums(is.na(raw)))
data.frame(Missing_count = colSums(is.na(raw)))
sum(duplicated(raw))
summary(raw)
data.frame(Missing_count = colSums(is.na(raw)))
count(raw,Packaging)
count(raw,Target_Spoilage_Class)
sensors <- select(raw, starts_with("Sensor_"))

issues <- tibble(
  problem = c("Duplicate rows", "Temperature codes",
              "Humidity outside 0-100", "Sensor codes", "Missing cells"),
  count = c(
    sum(duplicated(raw)),
    sum(raw$Ambient_Temp_C %in% c(-999, 999, 86)),
    sum(raw$Ambient_Humidity_Pct < 0 | raw$Ambient_Humidity_Pct > 100, na.rm = TRUE),
    sum(sensors == -1 | sensors == 65535, na.rm = TRUE),
    sum(is.na(raw))
  )
)

issues
write_csv(issues, "output/tables/data_issues.csv")
sum(is.na(raw))
sum(duplicated(raw))
