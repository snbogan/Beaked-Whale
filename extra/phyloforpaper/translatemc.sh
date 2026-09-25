#!/bin/bash
#SBATCH --job-name=emboss # Name the job emboss to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=emboss.err # error file
#SBATCH --output=emboss.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB

module load miniconda3
conda activate /hb/home/etashi/envs/emboss

transeq -sequence /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/fasta/themc.fasta -outseq mcaa.fasta -table 2
