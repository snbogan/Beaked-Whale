#!/bin/bash
#SBATCH --job-name=iqtree # Name the job iqtree to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=iq.err # error file
#SBATCH --output=iq.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem= 1GB # memory limit of 1 GB

mkdir /hb/groups/kelley_training/emma/beaked_whale/bwnewiqtree/output
iqtree -s /hb/groups/kelley_training/emma/beaked_whale/bwphylo/protein/.fasta -B 10000
