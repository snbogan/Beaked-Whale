#!/bin/bash
#SBATCH --job-name=assemblyfile # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=assemblyfile.err # error file
#SBATCH --output=assemblyfile.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

awk '/^>/{if(seqlen){print seqlen}; print;seqlen=0;next}{seqlen+=length($0)}END{print seqlen}' hap1_scaffolds_final.fa \
| paste - - \
| sort -k2,2nr \
| cut -f1 \
| awk -f /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/3dna/3d-dna/utils/generate-sorted-assembly-file-from-fasta.awk > hap1.assembly
