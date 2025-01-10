#!/bin/bash
#SBATCH --job-name=newiqtree # Name the job newiqtree to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=practice.err # error file
#SBATCH --output=practice.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem= 1 GB # memory limit of 1 GB

iqtree -s /hb/groups/kelley_training/emma/beaked_whale/bwbed/newfasta/all_concat/combined.fasta -B 10000
