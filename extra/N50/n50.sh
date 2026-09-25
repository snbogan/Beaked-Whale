#!/bin/bash
#SBATCH --job-name=n50 # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=n50.err # error file
#SBATCH --output=n50.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3 
conda activate /hb/home/etashi/envs/assembly-stats

assembly-stats /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fasta/bw.asm.hic.p_ctg.fa -t 
