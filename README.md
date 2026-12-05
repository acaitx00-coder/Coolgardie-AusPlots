# Coolgardie vegetation monitoring

[Read the illustrated report](https://acaitx00-coder.github.io/Coolgardie-AusPlots/) · [Plot results](./results/plot_summary.csv) · [Taxon cover ranking](./results/taxon_cover.csv)

I compared voucher inventories and point-intercept surveys in the Coolgardie bioregion. In 30 Western Australian plots, the median paired difference between voucher and point-intercept richness was 19 taxa. The leading taxon by mean cover was recorded in just eight plots. The report uses paired observations and cover estimates to design a repeat survey.

## Reproduce the analysis

From the repository root, run `rmarkdown::render("index.Rmd")` in R. The report uses the archived CSV files in `data/` and writes both summaries to `results/`.

## Data

Guerin G, Sparrow B, Tokmakoff A, Smyth A, Leitch E, Baruch Z and Lowe A (2016). *Ausplots Rangelands supplementary dataset*, version 1. Terrestrial Ecosystem Research Network. [DOI](https://doi.org/10.4227/05/57C92730DBC06). [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Inputs in data/ are unmodified national files. R/analyse.R filters the Western Australian Coolgardie visits, joins the site and cover tables, checks richness and exports the derived results.

| Archived input | Download |
|---|---|
| Site and visit characteristics, coordinates and richness | [Site table CSV](https://shared.tern.org.au/attachment/f94d3dd5-2e19-4bde-8393-352557c3ba96/AusPlots_sites_enviro_stats_table.csv) |
| Taxon cover as percentages, one row per visit | [Cover matrix CSV](https://shared.tern.org.au/attachment/f94d3dd5-2e19-4bde-8393-352557c3ba96/AusPlots_percent_cover_matrix.csv) |
