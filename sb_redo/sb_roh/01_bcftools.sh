#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_bcftools_m_sbredo
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=01_bcftools_m_sb_redo.out
#SBATCH --error=01_bcftools_m_sb_redo.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32GB

module load samtools
module load bcftools

# Variant calling with all callable sites
bcftools mpileup \
    -Ou \
    -f /hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa \
    -q 30 \
    -Q 30 \
    -a FORMAT/DP \
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.sorted.bam | \
bcftools call \
    -m \
    -Oz \
    -o /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi.raw.m.vcf.gz

# Index the output VCF
bcftools index /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi.raw.m.vcf.gz
