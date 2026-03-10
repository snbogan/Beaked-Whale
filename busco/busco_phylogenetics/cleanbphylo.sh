#!/bin/bash
#SBATCH --job-name=cBUSCO_phylogenomics
#SBATCH --time=10-0:00:00
#SBATCH --mail-user=etashi@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=cbuscophylo.out
#SBATCH --error=cbuscophylo.err
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=12G


# Activate BUSCO_phylogenomics conda env
module load miniconda3
conda activate /hb/home/etashi/envs/busco_phylogenetics/

mkdir /hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/clean_output_busco_phylogenomics

# Go to working directory with busco outputs for each species (remove ziphius)
cd /hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/busco_results/newbuscoresults

BUSCO_results=/hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/busco_results/newbuscoresults
output_busco_phylogenomics=/hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/clean_output_busco_phylogenomics

# Run pipeline command
python /hb/groups/kelley_training/emma/beaked_whale/bwbusco/busco_phylogenomics.py \
 -i $BUSCO_results -o $output_busco_phylogenomics -t 8
