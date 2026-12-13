# IoT Electronic Nose: Meat Spoilage Analysis

Descriptive analysis in R of an IoT electronic nose dataset: meat types, packaging, temperature, humidity, six gas sensors, TVC and spoilage class.

## How to run
1. Open `IoT_Electronic_Nose_Data_Analysis.Rproj` in RStudio.
2. Run the scripts in `scripts/` in order: `01_inspect.R`, `02_clean.R`, `03_visualization.R`.
3. Knit `analysis_report.Rmd` to build the report.

## Folders
- `data/`: the raw CSV and the cleaned copy
- `scripts/`: inspection, cleaning and plotting code
- `output/`: saved plots and tables

## Data
The raw file has 150,830 rows and 16 columns. After removing 830 exact duplicates, 150,000 rows remain.

## Main findings
- TVC tends to rise with storage time.
- All six sensors read higher for Spoiled meat than.

## Project Overview

This project performs descriptive data analysis on an IoT Electronic Nose dataset.

The analysis explores meat types, packaging methods, environmental conditions, sensor readings, and meat spoilage measurements.

## Objectives

- Clean and prepare the dataset.
- Explore categorical and numerical variables.
- Analyze sensor readings.
- Examine spoilage class distribution.
- Create visualizations.
- Present findings through an R Markdown report.

## Tools and Technologies

- R
- RStudio
- Tidyverse
- ggplot2
- R Markdown
- Git and GitHub

## Project Structure

```text
IoT_Electronic_Nose/
├── data/
|   ├── processed
├── scripts/
|   ├── 01_inspect.R
│   ├── 02_clean.R
│   └── 03_visualization.R
├── output/
│   ├── plots/
│   └── tables/
├── analysis_report.Rmd
└── README.md
```

## Analysis Workflow

1. Data cleaning
2. Descriptive statistics
3. Data visualization
4. R Markdown reporting

## Report

The HTML report contains the analysis, summary tables, and visualizations.

## Author

1,Betre Yosef
2,Dagnachew Sewnet
