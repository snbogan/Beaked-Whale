#!/bin/bash
#SBATCH --job-name=bw2fastqctrim # Name the job bwfastqc to the queue 
#SBATCH --time=0-20:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bw2fastqctrim.out # output file
#SBATCH --error=bw2fastqctrim.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load fastqc/0.12.1

fastqc -t 2 -o /hb/groups/kelley_training/emma/beaked_whale/bwfastqc /hb/groups/kelley_training/emma/beaked_whale/bwtrimmedpolyatail/bw2hifi_reads.trimmedpolya.fastq.gz
