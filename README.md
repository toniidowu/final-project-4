# Political Regime Changes Following World War II

**Author:** Toni Idowu  
**Course:** DATA 550

## Overview

This project analyzes global political regime changes during the post-World War II decade (1946 to 1955) using the Polity5 dataset from the Center for Systemic Peace. The report examines whether countries moved toward democracy or authoritarianism in the years following the war.

## Repository Structure

The repository is organized into three main folders. The `data` folder contains the raw Polity5 dataset (`p5v2018.sav`). The `code` folder contains three R scripts that handle data loading, table creation, and figure creation separately. The `report` folder contains the final R Markdown file that sources those scripts and renders the full report.

## How to Generate the Final Report

To generate the final report, open a terminal in the root of the repository and run:

```bash
make
```

This will render `report/Analysis.Rmd` into `report/Analysis.html` using the code scripts and data provided.

## Table and Figure

The code for the required summary statistics table is located in `code/02_table.R`. The code for the required figure showing average polity scores over time is located in `code/03_figure.R`. Both scripts are sourced directly within the R Markdown report.

## Data

The dataset used in this analysis is the Polity5 dataset (`p5v2018.sav`) from the Center for Systemic Peace, which tracks democratic and autocratic governance patterns for countries worldwide from 1800 to 2018. The full dataset is included in the `data` folder of this repository.

## Package Environment
This project uses `renv` to keep track of the R packages needed to run the 
analysis. To install them, run:
```bash
make install
```