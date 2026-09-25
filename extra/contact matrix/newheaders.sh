#!/bin/bash
#SBATCH --job-name=newheaders # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=newheaders.err # error file
#SBATCH --output=newheaders.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

awk 'BEGIN {for (i=1; i<=50; i++) printf "scaffold_%d h1tg%06dl\n", i, i}' > mapping.txt
