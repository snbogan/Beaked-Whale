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

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/bamfiles

#define paths 
carls=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/hubbs.sam
carlb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bwpsmc/bamfiles/hubbs.bam

#carl hubbs
samtools view -b $carls > $carlb

