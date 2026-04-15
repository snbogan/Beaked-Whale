#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=04_bw_bcftools
#SBATCH --time=10-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=04_bw_bcftools.err
#SBATCH --output=04_bw_bcftools.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=60GB

module load bcftools

cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

#define paths 
hubbsfna=/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa
hubbsbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi.sorted.bam
hubbsfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/sb_redo_carlhubbsi_vcf2fq.fq

#bidens 
bcftools mpileup -Q 30 -q 30 -Ou -f $hubbsfna --threads 8 \
$hubbsbam | bcftools call -c -Ov | /hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $hubbsfq
