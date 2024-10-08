#!/bin/bash
#SBATCH --job-name=bwfasta # Name the job bwfastqc to the queue 
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bwfasta.out # output file
#SBATCH --error=bwfasta.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

seqtk seq -a bw2hifi_reads.fastq.gz > bw2_hifi_reads.fasta
