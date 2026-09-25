#!/bin/bash
#SBATCH --job-name=primarysort # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primarysort.err # error file
#SBATCH --output=primarysort.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=1GB # memory limit of 1GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths
parsed=/hb/groups/kelley_training/emma/beaked_whale/newcontact/valid-ligations/parsed.pairsam

#hap1
pairtools sort --nproc 2 --tmpdir=/hb/groups/kelley_training/emma/beaked_whale/newcontact/temp/ $parsed > sorted.pairsam
