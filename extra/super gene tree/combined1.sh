#!/bin/bash
#SBATCH --job-name=combined # Name the job combined to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=combined1.err # error file
#SBATCH --output=combined1.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

cat bbconcat.fasta haconcat.fasta ipvconcat.fasta mbconcat.fasta mcconcat.fasta mdconcat.fasta meconcat.fasta mgconcat.fasta mgrayiconcat.fasta mmconcat.fasta msvconcat.fasta swconcat.fasta zcconcat.fasta > combined.fasta
