#!/bin/bash
#SBATCH --job-name=hap1agp # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1agp.err # error file
#SBATCH --output=hap1agp.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB


# Run the script with input and output
python agp.py /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/results/hap1_scaffolds_final.fa /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/assemblyfile/agpfiles/hap1scaffolds.agp
