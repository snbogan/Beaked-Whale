#!/bin/bash
#SBATCH --job-name=bidenssamtobam # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bsamtobam.err # error file
#SBATCH --output=bsamtobam.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load samtools

#define paths 
bidenss=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/bidens.sam
bidensb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/bam/bidens.bam

samtools view -b $bidenss > $bidensb
