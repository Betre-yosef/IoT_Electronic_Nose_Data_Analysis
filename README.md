# IoT Electronic Nose: Meat Spoilage Analysis

Descriptive analysis in R of an IoT electronic nose dataset: meat types, packaging, temperature, humidity, six gas sensors, TVC and spoilage class.

<p align="center">
  <a href="https://htmlpreview.github.io/?https://github.com/Betre-yosef/IoT_Electronic_Nose_Data_Analysis/blob/main/index.html">
    <img src="images/dashboard.png" alt="IoT Electronic Nose dashboard" width="800">
  </a>
  <br>
  <em>Interactive dashboard built with HTML, CSS and JavaScript.
  <a href="https://htmlpreview.github.io/?https://github.com/Betre-yosef/IoT_Electronic_Nose_Data_Analysis/blob/main/index.html">Click here to open the live preview</a>.</em>
</p>

## Overview

This project performs descriptive data analysis on an IoT Electronic Nose dataset. It explores meat types, packaging methods, environmental conditions, sensor readings and meat spoilage measurements, and presents the results in an R Markdown report and an interactive dashboard.

## Data

- The raw file has 150,830 rows and 16 columns. After removing 830 exact duplicates, 150,000 rows remain.
- Data source: add the name or link of the dataset here.

## Main findings

- TVC tends to rise with storage time: the average goes from about 3.5 in the first day to about 7.9 after 300 hours.
- All six sensors read higher for Spoiled meat than for Fresh meat. For example, the median MQ2 reading goes from 168 (Fresh) to 434 (Acceptable) to 931 (Spoiled).
- These are descriptive patterns only.

## How to run

1. Open `IoT_Electronic_Nose_Data_Analysis.Rproj` in RStudio.
2. Run the scripts in `scripts/` in order: `01_inspect.R`, `02_clean.R`, `03_visualization.R`.
3. Knit `analysis_report.Rmd` to build the HTML report.
4. Open `index.html` in a browser to see the dashboard.

## Project structure

```text
IoT_Electronic_Nose_Data_Analysis/
├── data/
│   ├── IoT_Electronic_Nose_Challenge.csv
│   └── processed/
│       └── iot_nose_clean.csv
├── scripts/
│   ├── 01_inspect.R
│   ├── 02_clean.R
│   └── 03_visualization.R
├── output/
│   ├── plots/
│   └── tables/
├── images/
│   └── dashboard.png
├── index.html
├── style.css
├── script.js
├── analysis_report.Rmd
├── analysis_report.html
└── README.md
```

## Objectives

- Clean and prepare the dataset.
- Explore categorical and numerical variables.
- Analyze sensor readings and the spoilage class distribution.
- Create visualizations.
- Present the findings in an R Markdown report and a dashboard.

## Tools and technologies

R, RStudio, Tidyverse, ggplot2, R Markdown, HTML, CSS, JavaScript, Git and GitHub.

## Authors

- Betre Yosef
- Dagnachew Sewnet
