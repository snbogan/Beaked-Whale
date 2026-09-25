#!/bin/bash
#SBATCH --job-name=mmirus # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=mmirus.err # error file
#SBATCH --output=mmirus.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

wget -r -l1 -nd -A "*.fastq.gz" ftp://ftp.sra.ebi.ac.uk/vol1/fastq/ERR136/019/ERR13605519/ERR13605519.fastq.gz   
