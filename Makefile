all: report/Analysis.html

report/Analysis.html: report/Analysis.Rmd code/01_load_data.R code/02_table.R code/03_figure.R data/p5v2018.sav
	Rscript -e "rmarkdown::render('report/Analysis.Rmd')"

clean:
	rm -f report/Analysis.html
	
install:
	Rscript -e "renv::restore()"