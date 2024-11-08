#!/bin/bash
#SBATCH --job-name=singularity # Name the job bwfastqc to the queue 
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=singularity.out # output file
#SBATCH --error=singularity.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=12GB # memory limit of 12 GB

singularity exec --bind /hb/groups/kelley_training/emma/beaked_whale/bwmitohifi/mitohifising docker://ghcr.io/marcelauliano/mitohifi:master mitohifi.py -h
