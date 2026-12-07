#!/bin/bash
#SBATCH --job-name=dpsmc_nox # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=dpsmc_nox.err # error file
#SBATCH --output=dpsmc_nox.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

module load miniconda3
conda activate /hb/home/etashi/envs/psmc

fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/consensusfq/dens.fq > dens.psmcfa

#Input: includes the X
PSMCFA="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/dens.psmcfa"

#Scaffolds to remove (lcl|scaffold_7, lcl|scaffold_22)
EXCLUDE="x_scaffolds.txt"

#Outputs
NOX="dens_nox.psmcfa"
SPLIT="dens_nox_split.psmcfa"
OUT="dens_nox"

#1. Remove X-linked scaffolds
awk 'NR==FNR{x[">"$1];next} /^>/{keep=!($1 in x)} keep' "$EXCLUDE" "$PSMCFA" > "$NOX"

#2. Check
echo "X scaffolds remaining: $(grep -cwFf "$EXCLUDE" "$NOX")"
echo "Scaffolds before: $(grep -c '>' "$PSMCFA")  after: $(grep -c '>' "$NOX")"

#3. Split for bootstrapping
splitfa "$NOX" > "$SPLIT"
