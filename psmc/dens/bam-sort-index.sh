#!/bin/bash
#SBATCH --job-name=bam_sort_index # Name the job align to the queue 
#SBATCH --time=0-07:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bam_sort_index.err # error file
#SBATCH --output=bam_sort_index.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 10 GB

module load samtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/sorted

#define paths 
denssb=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/dens.bam
denssorted=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/sorted/dens.sorted.bam

#bidens
#sort 
samtools sort $denssb -o $denssorted
#index 
samtools index $denssorted


#sort 
samtools sort $truncb -o $truncsorted
#index 
samtools index $truncsorted 
