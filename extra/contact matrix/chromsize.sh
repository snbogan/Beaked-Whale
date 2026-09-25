#!/bin/bash
#SBATCH --job-name=chromsize # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=chromesize.err # error file
#SBATCH --output=chromesize.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB

module load samtools 

samtools faidx hap1_scaffolds_final.fa
cut -f1,2 hap1_scaffolds_final.fa.fai > hap1_scaffolds_final.fa.chrom.sizes
