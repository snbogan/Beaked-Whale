#!/bin/bash
#SBATCH --job-name=bw_busco_phy_nt
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=bw_busco_phy_nt.out
#SBATCH --error=bw_busco_phy_nt.err
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=20G

# Activate BUSCO_phylogenomics conda env
module load miniconda3
conda activate /hb/home/snbogan/BUSCO_phylogenomics_supp

# Go to working directory with busco outputs for each species (remove ziphius)
cd /groups/kelley_training/emma/beaked_whale/bwbusco/phylo/busco_results/

# Run pipeline command
python /hb/home/snbogan/BUSCO_phylogenomics/BUSCO_phylogenomics.py \
 -i for_trees -o /hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/output_busco_phy_nt \
 -t 8 --gene_trees_only --nt
