# Political Regime Changes Following World War II

**Author:** Toni Idowu  
**Course:** DATA 550

---

## Overview

This project analyzes global political regime changes during the post-World War II decade (1946 to 1955) using the Polity5 dataset from the Center for Systemic Peace. The report examines whether countries moved toward democracy or authoritarianism in the years following the war.

---

## Repository Structure

The repository is organized into three main folders. The `data` folder contains the raw Polity5 dataset (`p5v2018.sav`). The `code` folder contains three R scripts that handle data loading, table creation, and figure creation separately. The `report` folder contains the final R Markdown file that sources those scripts and renders the full report.

---

## Docker Image

The pre-built Docker image is publicly available on DockerHub:

**[https://hub.docker.com/r/toniidowu/final-project-4](https://hub.docker.com/r/toniidowu/final-project-4)**

---

## How to Build the Docker Image

From the root of the repository, run:

```bash
docker build -t toniidowu/final-project-4 .
```

This builds the image using the `Dockerfile`, installs all required R packages via `renv`, and prepares the environment to render the report.

---

## How to Generate the Report (Automated via Docker)

No local R installation needed. The image will be pulled automatically from DockerHub.

### Mac/Linux

```bash
make docker_report
```

### Windows (Git Bash)

```bash
make docker_report_windows
```

> **Note:** Windows Git Bash requires an extra leading `/` on the mount path.

Once the container finishes, the compiled `Analysis.html` report will appear in your local `report/` folder.

---

## How to Generate the Report Locally (Without Docker)

```bash
make
```

---

## Table and Figure

The code for the summary statistics table is in `code/02_table.R`. The code for the figure showing average polity scores over time is in `code/03_figure.R`. Both are sourced directly within the R Markdown report.

---

## Data

The dataset used is the Polity5 dataset (`p5v2018.sav`) from the Center for Systemic Peace, which tracks democratic and autocratic governance patterns for countries worldwide from 1800 to 2018. The full dataset is included in the `data` folder.

---

## Package Environment

This project uses `renv` to manage R package dependencies. To install them locally, run:

```bash
make install
```