#!/bin/bash
#SBATCH --job-name=hap1_assembly_stats # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_assembly_stats.err # error file
#SBATCH --output=hap1_assembly_stats.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=6 # 6 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3 
conda activate /hb/home/etashi/envs/assembly-stats

assembly-stats /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/results/hap1_results_scaffolds_final.fa  
