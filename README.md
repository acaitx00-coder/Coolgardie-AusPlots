# Coolgardie vegetation monitoring

[Read the illustrated report](./index.html) · [Plot results](./results/plot_summary.csv) · [Taxon cover ranking](./results/taxon_cover.csv)

How much does the choice of field method affect recorded plant richness? In 30 Western Australian plots, the median paired difference between voucher and point-intercept richness was 19 taxa. The leading taxon by mean cover was recorded in just eight plots. The report uses paired observations and cover estimates to design a repeat survey.

## Reproduce the analysis

Extract the project first. In RStudio open index.Rmd, install rmarkdown and knitr if needed, and click **Knit to HTML**. From R in the project root, run:

```r
rmarkdown::render("index.Rmd")
```

For the numerical results alone, run `source("R/analyse.R")` in base R from the root. No API account or internet access is required once the software is installed. The supplied HTML was built using R 4.5.0, knitr 1.51 and Pandoc 3.1.11.1. The plots are embedded in the HTML.

## Data

Guerin G, Sparrow B, Tokmakoff A, Smyth A, Leitch E, Baruch Z and Lowe A (2016). *Ausplots Rangelands supplementary dataset*, version 1. Terrestrial Ecosystem Research Network. [DOI](https://doi.org/10.4227/05/57C92730DBC06). [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Inputs in data/ are unmodified national files. R/analyse.R filters the Western Australian Coolgardie visits, joins the site and cover tables, checks richness and exports the derived results.

| Archived input | Download |
|---|---|
| Site and visit characteristics, coordinates and richness | [Site table CSV](https://shared.tern.org.au/attachment/f94d3dd5-2e19-4bde-8393-352557c3ba96/AusPlots_sites_enviro_stats_table.csv) |
| Taxon cover as percentages, one row per visit | [Cover matrix CSV](https://shared.tern.org.au/attachment/f94d3dd5-2e19-4bde-8393-352557c3ba96/AusPlots_percent_cover_matrix.csv) |

## GitHub Pages

Put index.html, index.Rmd, README.md, R/, data/ and results/ directly in the repository root. In Settings → Pages, select Deploy from a branch → main → / (root). Open the published Pages URL to read the report. The two CSV links inside the report use relative paths to results/.
