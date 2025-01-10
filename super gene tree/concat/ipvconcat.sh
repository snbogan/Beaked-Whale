#!/bin/bash
#SBATCH --job-name=concat # Name the job bwfastqc to the queue 
#SBATCH --time=0-04:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=concat.out # output file
#SBATCH --error=concat.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

module load seqtk

seqtk seq -A ipv.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">ipv_comb_mitogenes\n" $0}' > ipvconcat.fasta
