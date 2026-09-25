#!/bin/bash
#SBATCH --job-name=hapBUSCOS
#SBATCH --time=10-0:00:00
#SBATCH --mail-user=etashi@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=hapBUSCOS.out
#SBATCH --error=hapBUSCOS.err
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=12G


# Activate BUSCO_phylogenomics conda env
module load miniconda3
conda activate /hb/home/etashi/envs/busco_phylogenetics/

# Go to working directory with busco outputs for each species (remove ziphius)
cd /home/etashi/lab/beaked_whale/bwbusco/new

BUSCO_results=/home/etashi/lab/beaked_whale/bwbusco/new
output_busco_phylogenomics=/home/etashi/lab/beaked_whale/bwbusco/hapout/

