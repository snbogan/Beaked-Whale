#!/bin/bash
#SBATCH --job-name=hapgenerate # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hapgenerate.err # error file
#SBATCH --output=hapgenerate.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths
hap1deduppairsam=/hb/groups/kelley_training/emma/beaked_whale/newcontact/dedup/hap1dedup.pairsam
hap2deduppairsam=/hb/groups/kelley_training/emma/beaked_whale/newcontact/dedup/hap2dedup.pairsam

#hap1
pairtools split --nproc-in 4 --nproc-out 4 --output-pairs hap1mapped.pairs --output-sam hap1unsorted.bam $hap1deduppairsam
#hap2
pairtools split --nproc-in 4 --nproc-out 4 --output-pairs hap2mapped.pairs --output-sam hap2unsorted.bam $hap2deduppairsam
