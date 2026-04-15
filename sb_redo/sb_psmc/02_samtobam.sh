#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=02_bw_samtobam
#SBATCH --time=1-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=02_bw_samtobam.err
#SBATCH --output=02_bw_samtobam.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=20GB

module load samtools

cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

#define paths 
carls=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.sam
carlb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.bam

#carl hubbs
samtools view -b $carls > $carlb
