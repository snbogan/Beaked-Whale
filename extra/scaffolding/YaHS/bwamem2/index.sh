#!/bin/bash
#SBATCH --job-name=index2 # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=index2.err # error file
#SBATCH --output=index2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=100GB # memory limit of 100 GB


bwa-mem2 index -p bw /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fasta/bw.asm.hic.p_ctg.fa
