#!/bin/bash
#SBATCH --job-name=yahs # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=yahs.err # error file
#SBATCH --output=yahs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

#create a conda environment for yahs

yahs bw.asm.hic.p_ctg.fa bw.bam 
