library(tidyverse)
source("scripts/02_clean.R")
dir.create("output/plots", recursive = TRUE,
           showWarnings = FALSE)
p1 <- clean |>
  filter(!is.na(Meat_Type)) |>
  count(Meat_Type) |>
  ggplot(aes(x = Meat_Type, y = n, fill = Meat_Type)) +
  geom_col() +
  labs(
    title = "Distribution of Meat Types",
    x = "Meat Type",
    y = "Number of Records"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(p1)
ggsave(
  "output/plots/meat_type_distribution.png",
  p1,
  width = 8,
  height = 5,
  dpi = 300
)
p2 <- clean |>
  filter(!is.na(Packaging)) |>
  count(Packaging) |>
  ggplot(aes(x = Packaging, y = n, fill = Packaging)) +
  geom_col() +
  labs(
    title = "Distribution of Packaging Types",
    x = "Packaging Type",
    y = "Number of Records"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(p2)
ggsave(
  "output/plots/packaging_distribution.png",
  p2,
  width = 8,
  height = 5,
  dpi = 300
)
p3 <- clean |>
  filter(!is.na(Target_Spoilage_Class)) |>
  count(Target_Spoilage_Class) |>
  ggplot(aes(x = Target_Spoilage_Class,
             y = n,
             fill = Target_Spoilage_Class)) +
  geom_col() +
  labs(
    title = "Distribution of Spoilage Classes",
    x = "Spoilage Class",
    y = "Number of Records"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(p3)
ggsave(
  "output/plots/spoilage_class_distribution.png",
  p3,
  width = 8,
  height = 5,
  dpi = 300
)
p4 <- ggplot(clean, aes(x = Ambient_Temp_C)) +
  geom_histogram(
    bins = 30,
    fill = "steelblue",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribution of Ambient Temperature",
    x = "Temperature (°C)",
    y = "Frequency"
  ) +
  theme_minimal()

print(p4)
ggsave(
  "output/plots/temperature_distribution.png",
  p4,
  width = 8,
  height = 5,
  dpi = 300
)


p5 <- ggplot(clean, aes(x = Ambient_Humidity_Pct)) +
  geom_histogram(
    bins = 30,
    fill = "darkseagreen",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribution of Ambient Humidity",
    x = "Humidity (%)",
    y = "Frequency"
  ) +
  theme_minimal()

print(p5)
ggsave(
  "output/plots/humidity_distribution.png",
  p5,
  width = 8,
  height = 5,
  dpi = 300
)

sensor_data <- clean |>
  select(starts_with("Sensor_")) |>
  pivot_longer(
    cols = everything(),
    names_to = "Sensor",
    values_to = "Reading"
  )

p6 <- ggplot(sensor_data,
             aes(x = Sensor, y = Reading, fill = Sensor)) +
  geom_boxplot(na.rm = TRUE, outlier.alpha = 0.2) +
  labs(
    title = "Comparison of Sensor Readings",
    x = "Sensor",
    y = "ADC Reading"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

print(p6)
ggsave(
  "output/plots/sensor_comparison.png",
  p6,
  width = 10,
  height = 6,
  dpi = 300
)
p7 <- ggplot(clean, aes(x = Target_TVC_log10)) +
  geom_histogram(
    bins = 30,
    fill = "coral",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribution of Target TVC (log10)",
    x = "Target TVC (log10)",
    y = "Frequency"
  ) +
  theme_minimal()

print(p7)
ggsave(
  "output/plots/tvc_distribution.png",
  p7,
  width = 8,
  height = 5,
  dpi = 300
)
p8 <- ggplot(clean, aes(x = Elapsed_Time_Hours)) +
  geom_histogram(
    bins = 30,
    fill = "mediumpurple",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribution of Elapsed Time",
    x = "Elapsed Time (Hours)",
    y = "Frequency"
  ) +
  theme_minimal()

print(p8)
ggsave(
  "output/plots/elapsed_time_distribution.png",
  p8,
  width = 8,
  height = 5,
  dpi = 300
)
p9 <- ggplot(clean, aes(x = Elapsed_Time_Hours, y = Target_TVC_log10)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(na.rm = TRUE) +
  labs(
    title = "TVC rises with storage time",
    x = "Elapsed time (hours)",
    y = "TVC (log10)",
    caption = "n = 148,888 rows with TVC; 1,112 rows without TVC left out"
  ) +
  theme_minimal()
ggsave("output/plots/tvc_vs_time.png", p9, width = 8, height = 5, dpi = 300)
p10 <- clean |>
  filter(!is.na(Target_Spoilage_Class)) |>
  select(Target_Spoilage_Class, starts_with("Sensor_")) |>
  pivot_longer(-Target_Spoilage_Class, names_to = "Sensor", values_to = "Reading") |>
  ggplot(aes(x = Target_Spoilage_Class, y = Reading)) +
  geom_boxplot(fill = "grey80", outlier.alpha = 0.2, na.rm = TRUE) +
  facet_wrap(~ Sensor, scales = "free_y") +
  labs(
    title = "Sensor readings by spoilage class",
    x = "Spoilage class",
    y = "ADC reading"
  ) +
  theme_minimal()

print(p10)
ggsave("output/plots/sensors_by_class.png", p11, width = 10, height = 6, dpi = 300)
data.frame(
  variable = c("Ambient_Temp_C", "Ambient_Humidity_Pct", "Target_TVC_log10"),
  plotted  = c(sum(!is.na(clean$Ambient_Temp_C)),
               sum(!is.na(clean$Ambient_Humidity_Pct)),
               sum(!is.na(clean$Target_TVC_log10))),
  left_out = c(sum(is.na(clean$Ambient_Temp_C)),
               sum(is.na(clean$Ambient_Humidity_Pct)),
               sum(is.na(clean$Target_TVC_log10)))
)