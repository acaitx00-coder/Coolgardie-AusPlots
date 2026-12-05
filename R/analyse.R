# Run from the project root. The tables are matched by plot visit, never row order.
read_source <- function(name) {
  read.csv(file.path("data", name), check.names = FALSE, stringsAsFactors = FALSE)
}
sites <- read_source("AusPlots_sites_enviro_stats_table.csv")
cover <- read_source("AusPlots_percent_cover_matrix.csv")
names(cover)[1] <- "visit"
stopifnot(!anyDuplicated(sites[["Site and visit"]]), !anyDuplicated(cover$visit))
wa <- startsWith(sites[["Site and visit"]], "WA")
region <- substr(sites[["Site and visit"]], 4, 6) == "COO"
sample <- sites[wa & region, ]
plots <- data.frame(
  visit = sample[["Site and visit"]],
  plot = sub("-.*", "", sample[["Site and visit"]]),
  latitude = sample$Latitude, longitude = sample$Longitude,
  vegetation = sample[["Major Vegetation Group"]],
  vouchers = sample[["Species richness_vouchers"]],
  intercepts = sample[["Species richness_intercepts"]]
)
rows <- match(plots$visit, cover$visit)
stopifnot(!anyNA(rows), !anyDuplicated(plots$plot), all(complete.cases(plots)))
matrix_cover <- as.matrix(cover[rows, -1, drop = FALSE])
stopifnot(!anyNA(matrix_cover), all(matrix_cover >= 0 & matrix_cover <= 100),
          all(rowSums(matrix_cover > 0) == plots$intercepts))
matrix_cover <- matrix_cover[, colSums(matrix_cover) > 0, drop = FALSE]
plots$gap <- plots$vouchers - plots$intercepts
taxa <- data.frame(source_label = colnames(matrix_cover),
                   mean_cover_pct = colMeans(matrix_cover),
                   plots_detected = colSums(matrix_cover > 0),
                   max_cover_pct = apply(matrix_cover, 2, max), row.names = NULL)
taxa <- taxa[order(-taxa$mean_cover_pct, taxa$source_label), ]
# Keep source identifiers in the export. Replace dot separators for display only.
taxa$display_name <- gsub("\\.+", " ", taxa$source_label)
dir.create("results", showWarnings = FALSE)
write.csv(plots, "results/plot_summary.csv", row.names = FALSE)
write.csv(taxa, "results/taxon_cover.csv", row.names = FALSE)
