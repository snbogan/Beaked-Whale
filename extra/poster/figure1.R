#!/usr/bin/env Rscript

# Load libraries
suppressPackageStartupMessages({
  library(treeio)
  library(ggtree)
  library(dplyr)
  library(ggplot2)
  library(patchwork)
})

panel_border <- theme(
  panel.border = element_rect(color = "black", fill = NA, linewidth = 1)
)

# Read dated tree

tree <- read.beast.newick("bw_dated_tree.nwk")
tree@data$bootstrap <- c(100, 87, 100, 100, 100, NA)


# Build time-scaled tree

p <- ggtree(tree, color = "white")

tree_height <- max(p$data$x)
p$data$time_bp <- tree_height - p$data$x

time_tree_plot <-
  p +
  geom_tree(aes(x = time_bp)) +
  scale_x_reverse(
    limits = c(28, -7),
    breaks = seq(0, 28, by = 4),
    labels = abs
  ) +

  theme_tree2(base_size = 20, base_family = "sans") +
  theme(
    axis.title.x      = element_text(size = 22),
    axis.text.x       = element_text(size = 18),
    axis.line.x       = element_line(linewidth = 1),
    axis.ticks.length = unit(0.2, "cm"),
    axis.ticks.x      = element_line(linewidth = 1),

    axis.title.y      = element_blank(),
    axis.text.y       = element_blank(),
    axis.ticks.y      = element_blank(),
    axis.line.y       = element_blank()
  ) +
  labs(x = "Years before present (mya)") +
  panel_border


# HPD segment draw

if ("0.95HPD" %in% colnames(time_tree_plot$data)) {
  time_tree_plot <-
    time_tree_plot +
    geom_segment(
      aes(
        x    = as.numeric(sapply(`0.95HPD`, `[`, 1)),
        xend = as.numeric(sapply(`0.95HPD`, `[`, 2)),
        y    = y,
        yend = y
      ),
      data = function(x) subset(x, !isTip & !is.null(`0.95HPD`)),
      linewidth = 3,
      color = "gray",
      alpha = 0.75
    )
}

# Labels — stacked

pretty_species_label <- function(x) {

  map <- c(
    "dens-busco"         = "Mesoplodon\ndensirostris",
    "bidens-busco"       = "Mesoplodon\nbidens",
    "mirus-busco"        = "Mesoplodon\nmirus",
    "bw_scaffold2-busco" = "Mesoplodon\ncarlhubbsi",
    "ampu-busco"         = "Hyperoodon\nampullatus",
    "bottledolph-busco"  = "Tursiops\ntruncatus",
    "spermwhale-busco"   = "Physeter\nmacrocephalus"
  )

  res <- map[x]

  missing <- is.na(res)
  if (any(missing)) {
    res[missing] <- gsub("_", " ", x[missing])
  }
  res
}

time_tree_plot <-
  time_tree_plot +
  geom_tiplab(
    offset = 25,
    aes(label = pretty_species_label(label)),
    fontface = "italic",
    size = 6.0
  ) +
  geom_nodelab(
    aes(label = bootstrap, x = time_bp),
    hjust = 1.25,
    nudge_y = 0.25,
    size = 3
  )

# Heterozygosity data

he_df <- data.frame(
  label = c(
    "Mesoplodon_bidens",
    "Mesoplodon_densirostris",
    "Mesoplodon_carlhubbsi",
    "Mesoplodon_mirus",
    "Hyperoodon_ampullatus"
  ),
  estimate = c(0.139, 0.00294, 0.0051, 0.139, 0.0811),
  lower    = c(0, 0.0028, 0.0049, 0, 0.0451),
  upper    = c(0.3336, 0.0031, 0.0052, 0.3117, 0.1171),
  stringsAsFactors = FALSE
)


# GBIF occurrence data

csv_files <- list.files("gbif_data", pattern = "\\.csv$", full.names = TRUE)
if (length(csv_files) == 0) {
  stop("No .csv files found in ./gbif_data")
}

gbif_df <- do.call(
  rbind,
  lapply(csv_files, function(f) {
    x <- read.csv(f, stringsAsFactors = FALSE)
    x$label <- sub("\\.csv$", "", basename(f))
    x
  })
)

gbif_counts <- gbif_df %>%
  count(label, name = "n_occ")


# Order species to tree

tip_order <- rev(
  time_tree_plot$data %>%
    dplyr::filter(isTip) %>%
    arrange(y) %>%
    pull(label)
)

cat("\nTREE TIP LABELS:\n")
print(tip_order)


# Map heterozygosity + occurrence labels

label_map <- c(
  "Mesoplodon_densirostris" = "dens-busco",
  "Mesoplodon_bidens"       = "bidens-busco",
  "Mesoplodon_mirus"        = "mirus-busco",
  "Mesoplodon_carlhubbsi"   = "bw_scaffold2-busco",
  "Hyperoodon_ampullatus"   = "ampu-busco"
)

he_df <- he_df %>% mutate(label = unname(label_map[label]))
gbif_counts <- gbif_counts %>% mutate(label = unname(label_map[label]))

# Occurrence plot

gbif_plot <-
  gbif_counts %>%
  mutate(label = factor(label, levels = tip_order)) %>%
  ggplot(aes(x = n_occ, y = label)) +
  geom_col(fill = "black", width = 0.5) +
  scale_y_discrete(limits = rev(tip_order)) +
  scale_x_continuous(breaks = c(0, 25000, 50000)) +
  labs(x = "Occurrences", y = NULL) +
  theme_classic(base_size = 20, base_family = "sans") +
  theme(
    axis.text.y        = element_blank(),
    axis.ticks.y       = element_blank(),
    axis.line.y        = element_blank(),
    panel.grid.major.y = element_blank()
  ) +
  panel_border

# Heterozygosity plot

he_plot <-
  he_df %>%
  mutate(label = factor(label, levels = tip_order)) %>%
  ggplot(aes(x = estimate, y = label)) +
  geom_errorbar(
    aes(xmin = lower, xmax = upper),
    width = 0.25,
    color = "black"
  ) +
  geom_point(size = 2, color = "black") +
  scale_y_discrete(limits = rev(tip_order)) +
  labs(x = "Heterozygosity", y = NULL) +
  theme_classic(base_size = 20, base_family = "sans") +
  theme(
    axis.text.y        = element_blank(),
    axis.ticks.y       = element_blank(),
    axis.line.y        = element_blank(),
    panel.grid.major.y = element_blank()
  ) +
  panel_border

# Combine + Save

combined_plot <-
  time_tree_plot +
  gbif_plot +
  he_plot +
  plot_layout(widths = c(4, 1, 1))

ggsave("updateddividerscomb_tree.png",
       plot   = combined_plot,
       width  = 14,
       height = 8,
       dpi    = 600)

cat("\nSaved: updateddividerscomb_tree.png\n")
