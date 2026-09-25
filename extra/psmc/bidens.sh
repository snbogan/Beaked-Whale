#!/bin/bash
#SBATCH --job-name=mbiden # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=mbiden.err # error file
#SBATCH --output=mbiden.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

wget -r -l1 -nd -A "*.fastq.gz" ftp://ftp.sra.ebi.ac.uk/vol1/fastq/ERR127/013/ERR12736913/ERR12736913.fastq.gz 
