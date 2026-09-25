#!/bin/bash
#SBATCH --job-name=contigs # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=contig.err # error file
#SBATCH --output=contig.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load seqkit/2.5.1

seqkit sort -l /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fasta/bw.asm.hic.p_ctg.fa | seqkit head -n 23 > top23_longest_contigs.fasta
