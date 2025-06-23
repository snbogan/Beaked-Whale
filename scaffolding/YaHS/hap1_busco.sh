#!/bin/bash
#SBATCH --job-name=hap1_busco # Name the job align to the queue 
#SBATCH --time=1-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_busco.err # error file
#SBATCH --output=hap1_busco.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=24 # 24 CPUS per job
#SBATCH --mem=70GB # memory limit of 70 GB

module load busco/5.4.7

busco -i hap1_results_scaffolds_final.fa -m genome -o bwhap1_scaffold-busco -c 24
