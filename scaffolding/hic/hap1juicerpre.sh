#!/bin/bash
#SBATCH --job-name=assembly_stats # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=assembly_stats.err # error file
#SBATCH --output=assembly_stats.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=6 # 6 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB 

module load miniconda3
conda activate /hb/home/etashi/envs/yahs 

juicer pre -a -o bwhap1_JBAT bwhap1.bin bwhap1_scaffolds_final.agp bwhap1_contigs.fa.fai >bwhap1_JBAT.log 2>&1
