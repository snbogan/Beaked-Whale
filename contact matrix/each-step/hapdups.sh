#!/bin/bash
#SBATCH --job-name=hapdups # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hapdups.err # error file
#SBATCH --output=hapdups.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths
hap1sortedpairsam=/hb/groups/kelley_training/emma/beaked_whale/newcontact/sort/hap1sorted.pairsam
hap2sortedpairsam=/hb/groups/kelley_training/emma/beaked_whale/newcontact/sort/hap2sorted.pairsam

#hap1
pairtools dedup --nproc-in 4 --nproc-out 4 --mark-dups --output-stats hap1stats.txt --output hap1dedup.pairsam $hap1sortedpairsam
#hap2
pairtools dedup --nproc-in 4 --nproc-out 4 --mark-dups --output-stats hap1stats.txt --output hap2dedup.pairsam $hap2sortedpairsam

