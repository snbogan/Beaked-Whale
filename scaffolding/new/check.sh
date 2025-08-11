#!/bin/bash
#SBATCH --job-name=check # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=check.err # error file
#SBATCH --output=check.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB


module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

juicer pre results.bin results_scaffolds_final.agp results_scaffolds_final.fa.fai -o test_output
