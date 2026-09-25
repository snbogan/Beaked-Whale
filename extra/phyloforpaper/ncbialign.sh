#!/bin/bash
#SBATCH --job-name=align # Name the job to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=align.err # error file
#SBATCH --output=align.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

module load miniconda3
conda activate /hb/home/etashi/envs/mafft

mafft --auto combinedncbi.fasta > alignedncbi.fasta
