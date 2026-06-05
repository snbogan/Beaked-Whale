#!/bin/bash
#SBATCH --job-name=translate # Name the job translate to the queue 
#SBATCH --time=0-1:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=translate.err # error file
#SBATCH --output=translate.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB

module load seqkit/2.5.1

seqkit translate mc.fasta -T 2
