#!/bin/bash
#SBATCH --job-name=check # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=check.err # error file
#SBATCH --output=check.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB


grep "^>" /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/assemblyfile/assembly/bwhap2.asm.hic.assembly | cut -d' ' -f1 | sed 's/^>//' | sort > assembly_contigs.txt
cut -f6 /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/results/hap2_results_scaffolds_final.agp | sort -u > agp_contigs.txt

comm -23 assembly_contigs.txt agp_contigs.txt

cut -f6 /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/results/hap2_results_scaffolds_final.agp | sort -u > agp_contigs.txt
grep "^>" /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/assemblyfile/assembly/bwhap2.asm.hic.assembly | cut -d' ' -f1 | sed 's/^>//' | sort > assembly_contigs.txt

comm -13 assembly_contigs.txt agp_contigs.txt
