#!/bin/bash
#SBATCH --job-name=combine # Name the job 
#SBATCH --time=0-04:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=combine.out # output file
#SBATCH --error=combine.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

module load seqtk

seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/bbpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">bb_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/bb-prealign.sh
