#!/bin/bash
#SBATCH --job-name=prank # Name the job prank to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=prank.out # output file
#SBATCH --error=prank.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

prank -d=combinedND1.fasta -o=alignedND1.fasta -F
