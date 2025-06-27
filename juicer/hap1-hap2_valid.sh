#!/bin/bash
#SBATCH --job-name=hap1hap2_valid # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1hap2_valid.err # error file
#SBATCH --output=hap1hap2_valid.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#valid ligations
#hap1
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path hap1_scaffolds_final.fa hap1_aligned.sam >  hap1_parsed.pairsam
#hap2
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path hap2_results_scaffolds_final.fa hap2_aligned.sam >  hap2_parsed.pairsam
