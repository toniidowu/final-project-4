all: report/Analysis.html

report/Analysis.html: report/Analysis.Rmd code/01_load_data.R code/02_table.R code/03_figure.R data/p5v2018.sav
	Rscript -e "rmarkdown::render('report/Analysis.Rmd')"

clean:
	rm -f report/Analysis.html

install:
	Rscript -e "renv::restore()"

# ── Docker targets ─────────────────────────────────────────────────────────────
# NOTE: Uses $$(pwd) not $(pwd) — Make requires $$ for command substitution
# NOTE: References DockerHub image tag so David can pull it automatically (hint #5)

# Mac/Linux
docker_report:
	mkdir -p report
	docker run --rm -v $$(pwd)/report:/output purpleprincess/final-project-4

# Windows Git Bash (requires extra leading slash on mount path)
docker_report_windows:
	mkdir -p report
	docker run --rm -v //$$(pwd)/report:/output purpleprincess/final-project-4