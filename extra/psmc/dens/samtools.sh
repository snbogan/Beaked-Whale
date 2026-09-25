#!/bin/bash
#SBATCH --job-name=samtobam # Name the job to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=samtobam.err # error file
#SBATCH --output=samtobam.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load samtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam

#define paths 
denss=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/sam/dens.sam
densb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/dens.bam

#dens
samtools view -b $denss > $densb
