#!/bin/bash
#SBATCH --job-name=fai # Name the job bwfastqc to the queue 
#SBATCH --time=0-04:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=fai.out # output file
#SBATCH --error=fai.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

module load samtools/1.21

samtools faidx /hb/groups/kelley_training/emma/beaked_whale/bwbed/files/'indopacetus pacificus voucher'/sequence.fasta
