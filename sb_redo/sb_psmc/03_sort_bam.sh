#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=03_bw_bam_sort_index
#SBATCH --time=1-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL
#SBATCH --error=03_bam_sort_index.err
#SBATCH --output=03_bam_sort_index.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=20GB

module load samtools

cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

#define paths 
hubbsb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.bam
hubbssorted=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.sorted.bam

#sort 
samtools sort $hubbsb -o $hubbssorted

#index
samtools index $hubbssorted
