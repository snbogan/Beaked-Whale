#!/bin/bash
#SBATCH --job-name=fqtopsmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=fqtopsmc.err # error file
#SBATCH --output=fqtopsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/psmc

fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/noconatam/consensusfq/clean.fa > clean.psmcfa

# scaffolds to remove (lcl|scaffold_7, lcl|scaffold_22)
EXCLUDE="x_scaffolds.txt"

#Split the psmcfa for bootstrapping
splitfa clean.psmcfa > clean_split.psmcfa
