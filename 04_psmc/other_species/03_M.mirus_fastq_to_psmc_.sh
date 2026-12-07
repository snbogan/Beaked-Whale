#!/bin/bash
#SBATCH --job-name=mpsmc_nox # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=mpsmc_nox.err # error file
#SBATCH --output=mpsmc_nox.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

#Clone and build Beta-PSMC
git clone https://github.com/ChenHuaLab/Beta-PSMC
cd Beta-PSMC
make

#Load psmc module 
module load miniconda3
conda activate /hb/home/etashi/envs/psmc

#Convert fastq to psmcfa
fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/mirus.fq > mirus.psmcfa

#Input: includes the sex chromosomes
PSMCFA="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newpsmc/mirus/mirus.psmcfa"

#Scaffolds to remove sex chromosomes
EXCLUDE="x_scaffolds.txt"

#Outputs 
NOX="mirus_nox.psmcfa"
SPLIT="mirus_nox_split.psmcfa"
OUT="mirus_nox"

#1. Remove sex scaffolds
awk 'NR==FNR{x[">"$1];next} /^>/{keep=!($1 in x)} keep' "$EXCLUDE" "$PSMCFA" > "$NOX"

#2. Check 
echo "X scaffolds remaining: $(grep -cwFf "$EXCLUDE" "$NOX")"
echo "Scaffolds before: $(grep -c '>' "$PSMCFA")  after: $(grep -c '>' "$NOX")"

#3. Split for bootstrapping
splitfa "$NOX" > "$SPLIT"
