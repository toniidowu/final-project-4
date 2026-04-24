FROM rocker/tidyverse

# Install system libraries required by packages in renv.lock:
# - zlib1g-dev: required by haven (reads .sav SPSS files)
# - libcurl4-openssl-dev, libssl-dev: required by networking dependencies
# - libxml2-dev: required by xml2 (indirect dependency)
RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    zlib1g-dev

# Set working directory inside container
WORKDIR /project

# Copy ONLY renv infrastructure — NOT renv/library (per hint #12)
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

# Restore all R packages from lockfile
RUN Rscript -e "renv::restore(prompt = FALSE)"

# Copy project source files (code, data, report)
COPY code/ code/
COPY data/ data/
COPY report/ report/

# Re-install pandoc last to avoid PATH issues (per hint #6)
RUN apt-get update && apt-get install -y pandoc

# Render the report into /output when the container runs
CMD Rscript -e "renv::restore(prompt = FALSE)" && \
    Rscript -e "rmarkdown::render('report/Analysis.Rmd', output_dir = '/output')"