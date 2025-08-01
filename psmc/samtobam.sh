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

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles

#define paths 
bidenss=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/biden.sam
bidensb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/bidens.bam
appus=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/appu.sam
appub=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/appu.bam
miruss=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/mirus.sam
mirusb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/mirus.bam
truncs=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/trunc.sam
truncb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/trunc.bam

#bidens
samtools view -b $bidenss > $bidensb

#appulatus 
samtools view -b $appus > $appub

#mirus
samtools view -b $miruss > $mirusb

#trunc
samtools view -b $truncs > $truncb
