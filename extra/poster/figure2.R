#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
  library(stringr)
})

# PANEL OUTLINE THEME (like 1dividers)
panel_border <- theme(
  panel.border = element_rect(color = "black", fill = NA, linewidth = 1)
)


main_files <- list(
  hubbs  = "hubbs.plot.psmc.0.txt",
  bidens = "bidens.plot.psmc.0.txt",
  mirus  = "mirus.plot.psmc.0.txt",
  ampu   = "ampu_R.0.txt",
  dens   = "dens.0.txt"
)

boot_sources <- list(
  hubbs  = list(type = "concat", file    = "hubbs_bootstraps_concat.txt"),
  bidens = list(type = "concat", file    = "bidens_bootstraps_concat.txt"),
  mirus  = list(type = "concat", file    = "mirus_bootstraps_concat.txt"),
  ampu   = list(type = "pattern", pattern = "^ampu_R\\.[0-9]+\\.txt$"),
  dens   = list(type = "pattern", pattern = "^dens\\.[0-9]+\\.txt$")
)

out_pdf <- "newbigtext.pdf"

read_main_2col <- function(path, species) {
  if (!file.exists(path)) stop("Missing main file: ", path)

  read_table(
    path,
    col_names = FALSE,
    col_types = cols(.default = col_double())
  ) %>%
    transmute(
      species = species,
      time_years = X1,
      Ne = X2
    ) %>%
    filter(is.finite(time_years), is.finite(Ne), time_years > 0, Ne > 0)
}

read_concat_with_groups <- function(path, species) {
  if (!file.exists(path)) stop("Missing bootstrap concat file: ", path)

  x <- read_lines(path)
  is_blank <- trimws(x) == ""
  grp <- cumsum(is_blank) + 1

  read_table(
    paste(x[!is_blank], collapse = "\n"),
    col_names = FALSE,
    col_types = cols(.default = col_double())
  ) %>%
    transmute(
      species = species,
      curve_id = paste0("boot_", grp[!is_blank]),
      time_years = X1,
      Ne = X2
    ) %>%
    filter(is.finite(time_years), is.finite(Ne), time_years > 0, Ne > 0)
}

read_bootstrap_pattern <- function(pattern, species) {
  files <- list.files(pattern = pattern) %>% sort()
  files <- files[!grepl("\\.0\\.txt$", files)]

  bind_rows(lapply(files, function(f) {
    id <- str_match(f, "\\.([0-9]+)\\.txt$")[,2]
    read_table(f, col_names = FALSE, col_types = cols(.default = col_double())) %>%
      transmute(
        species = species,
        curve_id = paste0("boot_", id),
        time_years = X1,
        Ne = X2
      ) %>%
      filter(is.finite(time_years), is.finite(Ne), time_years > 0, Ne > 0)
  }))
}

# ---- Load data ----
main_df <- bind_rows(lapply(names(main_files), function(sp) {
  read_main_2col(main_files[[sp]], sp)
}))

boot_df <- bind_rows(lapply(names(boot_sources), function(sp) {
  src <- boot_sources[[sp]]
  if (src$type == "concat") {
    read_concat_with_groups(src$file, sp)
  } else {
    read_bootstrap_pattern(src$pattern, sp)
  }
}))

# Rename species to italic scientific names
rename_species <- c(
  hubbs  = "italic('Mesoplodon carlhubbsi')",
  bidens = "italic('Mesoplodon bidens')",
  mirus  = "italic('Mesoplodon mirus')",
  ampu   = "italic('Hyperoodon ampullatus')",
  dens   = "italic('Mesoplodon densirostris')"
)

main_df$species <- factor(main_df$species, levels = names(rename_species), labels = rename_species)
boot_df$species <- factor(boot_df$species, levels = names(rename_species), labels = rename_species)

# Plot 
p <- ggplot() +
  geom_line(
    data = boot_df,
    aes(x = time_years, y = Ne,
        group = interaction(species, curve_id),
        color = species),
    linewidth = 0.35,
    alpha = 0.18
  ) +
  geom_line(
    data = main_df,
    aes(x = time_years, y = Ne, color = species),
    linewidth = 1.5
  ) +
  scale_x_log10() +
  scale_color_discrete(labels = parse(text = levels(main_df$species))) +
  labs(
    x = expression("Years before present ("*log[10]*" scale)"),
    y = expression("Effective population size ("*x*10^4*")"),
    title = "Historical Effective Population Size of Five Beaked Whale Species (PSMC)"
  ) +
  theme_classic(base_size = 14) +
  theme(
    plot.title  = element_text(size = 35, face = "bold", hjust = 0.1),
    axis.title.x = element_text(size = 30, face = "bold"),
    axis.title.y = element_text(size = 30, face = "bold"),
    axis.text.x  = element_text(size = 25),
    axis.text.y  = element_text(size = 25),
    legend.title = element_text(size = 25),
    legend.text  = element_text(size = 28)
  ) +
  panel_border  

ggsave(out_pdf, p, width = 19, height = 12, units = "in")
message("Saved: ", out_pdf)
