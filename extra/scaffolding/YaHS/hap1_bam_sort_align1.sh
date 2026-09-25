#!/bin/bash
#SBATCH --job-name=hap1_bam_sort_align1 # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_bam_sort_align1.err # error file
#SBATCH --output=hap1_bam_sort_align1.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=12 # 12 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load samtools

#sort 
samtools sort /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.bam -o /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted1.bam

#index 
samtools index /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted1.bam
