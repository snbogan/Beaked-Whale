#!/bin/bash
#SBATCH --job-name=apsmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=apsmc.err # error file
#SBATCH --output=apsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

#Clone and build Beta-PSMC 
git clone https://github.com/ChenHuaLab/Beta-PSMC
cd Beta-PSMC
make

module load psmc

#Convert fastq to psmcfa
fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/appu.fq > appu.psmcfa

#Input includes the x
PSMCFA="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/new1psmc/appu/appu.psmcfa"

#Scaffolds to remove (lcl|scaffold_7, lcl|scaffold_22)
EXCLUDE="x_scaffolds.txt"

#Outputs
NOX="ampu_nox.psmcfa"
SPLIT="ampu_nox_split.psmcfa"
OUT="ampu_nox"

#1. Remove X-linked scaffolds
awk 'NR==FNR{x[">"$1];next} /^>/{keep=!($1 in x)} keep' "$EXCLUDE" "$PSMCFA" > "$NOX"

#2. Check
echo "X scaffolds remaining: $(grep -cwFf "$EXCLUDE" "$NOX")"
echo "Scaffolds before: $(grep -c '>' "$PSMCFA")  after: $(grep -c '>' "$NOX")"

#3. Split for bootstrapping
splitfa "$NOX" > "$SPLIT"
