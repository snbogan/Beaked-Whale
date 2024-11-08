#!/bin/bash
#SBATCH --job-name=mitohifitest2 # Name the job bwfastqc to the queue 
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=mitohifitest2.out # output file
#SBATCH --error=mitohifitest2.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=12GB # memory limit of 12 GB

singularity exec mitohifi.sif mitohifi.py -r /hb/groups/kelley_training/emma/beaked_whale/bwmitohifi/mitohifitest/ilDeiPorc1.reads.100.fa -f NC_057303.1.fasta -g NC_057303.1.gb -t 4 -o 5  
