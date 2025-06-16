#!/bin/bash
#SBATCH --job-name=samtobam # Name the job bwfastqc to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=samtobam.out # output file
#SBATCH --error=samtobam.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=100GB # memory limit of 100 GB

samtools view -S -b bw.sam > bw.bam
