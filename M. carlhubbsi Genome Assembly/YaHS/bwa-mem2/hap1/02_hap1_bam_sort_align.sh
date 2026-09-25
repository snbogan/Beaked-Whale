#!/bin/bash
#SBATCH --job-name=hap1_bam_sort_align. # Name the job align to the queue 
#SBATCH --time=0-07:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_bam_sort_align..err # error file
#SBATCH --output=hap1_bam_sort_align..out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=40GB # memory limit of 40 GB

module load samtools

#sort 
samtools sort /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.bam -o /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted.bam

#index 
samtools index /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted.bam
