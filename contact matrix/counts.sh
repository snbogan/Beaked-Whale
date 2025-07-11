#!/bin/bash
#SBATCH --job-name=counts # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=counts.err # error file
#SBATCH --output=counts.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB

module load samtools 

h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.sam
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/samfile/bwhap2.sam

samtools view -c $h2
samtools view -c $h4
