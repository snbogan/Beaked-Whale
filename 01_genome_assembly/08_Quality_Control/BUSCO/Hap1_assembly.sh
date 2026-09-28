#!/bin/bash
#SBATCH --job-name=cleanbuscohap1 # Name the job align to the queue 
#SBATCH --time=1-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=cleanbuscohap1.err # error file
#SBATCH --output=cleanbuscohap1.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=24 # 24 CPUS per job
#SBATCH --mem=70GB # memory limit of 70 GB

module load busco/5.4.7

busco -i /home/etashi/lab/beaked_whale/newcleanassemblies/hap1_scaffolds_final00000000.fsa -m genome -o clean-busco -c 24
