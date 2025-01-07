#!/bin/bash
#SBATCH --job-name=concat # Name the job bwfastqc to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=concat.err # error file
#SBATCH --output=concat.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

module load mafft

mafft /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/bbconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/haconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/ipvconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mbconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mcconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mdconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/meconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mgconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mgrayiconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/mmconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/msvconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/swconcat.fasta /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/zcconcat.fasta > /hb/groups/kelley_training/emma/beaked_whale/bwbed/fasta/all_concatfasta/combined.fasta
