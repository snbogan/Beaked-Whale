#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(ggpubr)
  library(png)
  library(grid)
  library(ggplot2)
})

##############################
# 1. Read PNG files
##############################

tree_img <- rasterGrob(
  readPNG("/hb/groups/kelley_training/emma/beaked_whale/poster_figure/updateddividerscomb_tree.png"),
  interpolate = TRUE
)

psmc_img <- rasterGrob(
  readPNG("/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/newfigure/newpsmc.png"),
  interpolate = TRUE
)

##############################
# 2. Convert images to ggplot objects
##############################

tree_plot <- ggplot() +
  annotation_custom(tree_img, xmin = -Inf, xmax = Inf, ymin = -Inf, ymax = Inf) +
  theme_void()

psmc_plot <- ggplot() +
  annotation_custom(psmc_img, xmin = -Inf, xmax = Inf, ymin = -Inf, ymax = Inf) +
  theme_void()

##############################
# 3. Arrange with ggarrange (TREE ABOVE PSMC)
##############################

final_plot <- ggarrange(
  tree_plot,
  psmc_plot,
  ncol = 1,
  nrow = 2,
  labels = c("A", "B"),
  label.x = 0,
  label.y = 1,
  hjust = -0.5,
  vjust = 1.5,
  font.label = list(size = 18, face = "bold"),
  align = "v",
  heights = c(1.1, 1)
)

##############################
# 4. Save final figure
##############################

ggsave(
  "FINAL_figure1.png",
  final_plot,
  width = 20,
  height = 14,
  dpi = 600
)

cat("\nSaved: FINAL_tree_above_psmc.png\n")
