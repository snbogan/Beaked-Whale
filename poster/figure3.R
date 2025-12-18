#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
  library(stringr)
})

# PANEL OUTLINE THEME (like dividers)
panel_border <- theme(
  panel.border = element_rect(color = "black", fill = NA, linewidth = 1)
)

my_output <- paste("/hb/groups/kelley_training/emma/beaked_whale/bwbusco/results/",
                   "1busco_figure.png", sep="/")

# WIDER IMAGE DIMENSIONS:
my_width <- 12
my_height <- 8
my_unit <- "in"

my_colors <- c("#56B4E9", "#3492C7", "#F0E442", "#F04442")
my_bar_height <- 0.75

# UPDATED TITLE:
my_title <- "Genome Completeness Across Beaked Whale Assemblies"

my_family <- "sans"
my_size_ratio <- 1

# DATA (unchanged numbers)

my_species <- c(
  'ampu-busco','ampu-busco','ampu-busco','ampu-busco',
  'bw_scaffold2-busco','bw_scaffold2-busco','bw_scaffold2-busco','bw_scaffold2-busco',
  'bottledolph-busco','bottledolph-busco','bottledolph-busco','bottledolph-busco',
  'dens-busco','dens-busco','dens-busco','dens-busco',
  'mirus-busco','mirus-busco','mirus-busco','mirus-busco',
  'bidens-busco','bidens-busco','bidens-busco','bidens-busco',
  'spermwhale-busco','spermwhale-busco','spermwhale-busco','spermwhale-busco'
)

my_percentage <- c(92.3, 2.6, 0.9, 4.2,
                   92.4, 2.8, 0.8, 4.0,
                   93.3, 2.2, 1.0, 3.5,
                   92.2, 3.0, 0.9, 3.9,
                   91.9, 3.1, 0.9, 4.1,
                   89.4, 2.9, 0.9, 6.8,
                   90.2, 2.1, 2.0, 5.7)

my_values <- c(12305, 341, 126, 563,
               12324, 380, 107, 524,
               12442, 298, 132, 463,
               12289, 398, 115, 533,
               12259, 419, 125, 532,
               11921, 388, 123, 903,
               12032, 280, 266, 757)

name_map <- c(
  "ampu-busco"        = "Hyperoodon ampullatus",
  "bw_scaffold2-busco" = "Mesoplodon carlhubbsi",
  "bottledolph-busco" = "Tursiops truncatus",
  "dens-busco"        = "Mesoplodon densirostris",
  "mirus-busco"       = "Mesoplodon mirus",
  "bidens-busco"      = "Mesoplodon bidens",
  "spermwhale-busco"  = "Physeter macrocephalus"
)

my_species <- ifelse(my_species %in% names(name_map), name_map[my_species], my_species)

desired_order <- c(
  "Hyperoodon ampullatus",
  "Mesoplodon densirostris",
  "Mesoplodon bidens",
  "Mesoplodon mirus",
  "Mesoplodon carlhubbsi",
  "Tursiops truncatus",
  "Physeter macrocephalus"
)

my_species <- factor(my_species, levels = desired_order)

labsize = 1
if (length(levels(my_species)) > 10){
  labsize = 0.66
}

print("Plotting the figure ...")

category <- c(rep(c("S","D","F","M"), c(1)))
category <- factor(category)
category <- factor(category, levels(category)[c(4,1,2,3)])

df <- data.frame(my_species, my_percentage, my_values, category)

figure <- ggplot() +
  geom_bar(aes(y = my_percentage, x = my_species, fill = category),
           position = position_stack(reverse = TRUE),
           data = df, stat="identity", width=my_bar_height) +
  coord_flip() +
  theme_gray(base_size = 8) +
  scale_y_continuous(labels = c("0","20","40","60","80","100"),
                     breaks = c(0,20,40,60,80,100)) +
  scale_fill_manual(values = my_colors,
                    labels = c(" Complete (C) and single-copy (S)  ",
                               " Complete (C) and duplicated (D)",
                               " Fragmented (F)  ",
                               " Missing (M)")) +
  ggtitle(my_title) +
  xlab("") +
  ylab("\n%BUSCOs") +
  theme(plot.title = element_text(family=my_family, hjust=1,
                                  colour = "black", size = rel(3)*my_size_ratio,
                                  face = "bold")) +
  theme(legend.position="top", legend.title = element_blank()) +
  theme(legend.text = element_text(family=my_family, size = rel(1.2)*my_size_ratio)) +
  theme(panel.background = element_rect(color="#FFFFFF", fill="white")) +
  theme(panel.grid.minor = element_blank()) +
  theme(panel.grid.major = element_blank()) +
  theme(axis.text.y = element_text(family=my_family, colour = "black", size = rel(2)*my_size_ratio, face = "italic")) +
  theme(axis.text.x = element_text(family=my_family, colour = "black", size = rel(1.66)*my_size_ratio)) +
  theme(axis.line = element_line(size=1*my_size_ratio, colour = "black")) +
  theme(axis.ticks.y = element_line(colour="white", size = 0)) +
  theme(axis.ticks.x = element_line(colour="#222222")) +
  theme(axis.ticks.length = unit(0.4, "cm")) +
  theme(axis.title.x = element_text(family=my_family, size=rel(1.2)*my_size_ratio)) +
  guides(fill = guide_legend(override.aes = list(colour = NULL))) +
  guides(fill = guide_legend(nrow=2, byrow=TRUE)) +

  ## ADDED PANEL BORDER
  theme(
    panel.border = element_rect(
      colour = "black",
      fill = NA,
      linewidth = 1
    )
  ) +

  ## ADDED PLOT BORDER
  theme(
    plot.background = element_rect(
      colour = "black",
      fill = "white",
      linewidth = 1
    )
  )

for(i in rev(seq_along(levels(my_species)))) {
  detailed_values <- my_values[my_species == levels(my_species)[i]]
  total_buscos <- sum(detailed_values)

  figure <- figure +
    annotate("text",
             label = paste("C:", detailed_values[1] + detailed_values[2],
                           " [S:", detailed_values[1], ", D:", detailed_values[2],
                           "], F:", detailed_values[3],
                           ", M:", detailed_values[4],
                           ", n:", total_buscos, sep=""),
             y = 3, x = i, size = labsize*4*my_size_ratio,
             colour = "black", hjust = 0, family = my_family)
}

ggsave(figure, file = my_output, width = my_width, height = my_height, unit = my_unit)
print("Done")
