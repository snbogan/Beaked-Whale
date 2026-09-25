#!/bin/bash
#SBATCH --job-name=cleanminimap # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=cleanminimap.err # error file
#SBATCH --output=cleanminimap.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/minimap2

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/clean

#define paths 
cleanfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/results2_scaffolds_final00000000.fsa
cleanfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bwhifi_reads.fastq
cleansam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/clean/clean.sam

#bidens
minimap2 -t 5 -ax map-hifi $cleanfna $cleanfq > $cleansam
