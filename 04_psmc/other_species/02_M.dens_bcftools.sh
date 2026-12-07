#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=dens_psmc
#SBATCH --time=10-00:00:00
#SBATCH --mail-user=etashi@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=dens_psmc.err
#SBATCH --output=dens_psmc.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=5
#SBATCH --mem=60GB

set -euo pipefail

# Load modules
module load bcftools/1.21

# Define paths
densfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/GCF_025265405.1/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
densbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/sorted/dens.sorted.bam
densfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/consensusfq/dens.fq

workdir=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/


bcftools mpileup -Q 30 -q 30 -Ou -f "$densfna" \
  "$densbam" | \
bcftools call -c -Ov | \
/hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
  -d 7 -D 50 -Q 30 > "$densfq"


