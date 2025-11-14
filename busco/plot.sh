#!/bin/bash
#SBATCH --job-name=plotbusco # Name the job to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pbusco.err # error file
#SBATCH --output=pbusco.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 60 GB

module load busco #this is the old version of busco so i have to use the generate_plot.py 

generate_plot.py -wd /hb/groups/kelley_training/emma/beaked_whale/bwbusco/results
