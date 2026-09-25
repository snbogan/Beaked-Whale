#!/bin/bash
#SBATCH --job-name=bed2fasta # Name the job bed2fasta to the queue 
#SBATCH --time=0-04:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bed2fasta.out # output file
#SBATCH --error=bed2fasta.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

bed2fasta ziphius_cavirostris.bed sequence.fasta
