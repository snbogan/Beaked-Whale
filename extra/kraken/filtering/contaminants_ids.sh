#!/bin/bash
#SBATCH --job-name=contids # Name the job bwjellyfish19 to the queue
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=contids.out # output file
#SBATCH --error=contids.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

contaminant_fasta=/hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/hubbsi_primary-contaminants-v1.0.a1.fa
out_ids=/hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/contam_ids.txt

mkdir -p logs

# Extract header IDs; keep only token before first whitespace
grep '^>' "${contaminant_fasta}" | sed 's/^>//' | awk '{print $1}' | sort -u > "${out_ids}"

