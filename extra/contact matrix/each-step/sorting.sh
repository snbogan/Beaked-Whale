#!/bin/bash
#SBATCH --job-name=hap1-2sorting # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hapsort.err # error file
#SBATCH --output=hapsort.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths
hap1parsed=/hb/groups/kelley_training/emma/beaked_whale/newcontact/valid-ligations/hap1parsed.pairsam
hap2parsed=/hb/groups/kelley_training/emma/beaked_whale/newcontact/valid-ligations/hap2parsed.pairsam

#hap1
pairtools sort --nproc 4 --tmpdir=/hb/groups/kelley_training/emma/beaked_whale/newcontact/temp/ $hap1parsed > hap1sorted.pairsam
#hap2
pairtools sort --nproc 4 --tmpdir=/hb/groups/kelley_training/emma/beaked_whale/newcontact/temp/ $hap2parsed > hap2sorted.pairsam
