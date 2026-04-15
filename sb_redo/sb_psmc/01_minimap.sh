#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_bw_psmc
#SBATCH --time=10-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=01_bw_psmc.err
#SBATCH --output=01_bw_psmc.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=50GB

module load miniconda3
conda activate minimap2.30

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

#define paths
fna=/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa
fq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bwhifi_reads.fastq
sam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.sam

# align hubs reads to decontam + curated primary
minimap2 -t 8 -ax map-hifi $fna $fq > $sam
