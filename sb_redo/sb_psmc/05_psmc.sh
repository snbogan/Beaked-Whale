#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=04_bw_psmc
#SBATCH --time=10-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=04_bw_psmc.err
#SBATCH --output=04_bw_psmc.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=60GB

# Move to working directory
cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo/

module load miniconda3
conda activate psmc

INPUT_FQ="sb_redo_carlhubbsi_vcf2fq.fq"
PSMCFA="sb_redo_carlhubbsi.psmcfa"
SPLIT="sb_redo_carlhubbsi_split.psmcfa"

# Convert fastq to psmcfa
fq2psmcfa -q20 "$INPUT_FQ" > "$PSMCFA"

# Split for bootstrapping
splitfa "$PSMCFA" > "$SPLIT"

# Max parallel jobs = number of CPUs
MAX_JOBS=4
job_count=0

for i in $(seq 1 25); do
  echo "Running bootstrap $i"

  psmc -N25 -t15 -r5 -b \
    -p "1+1+1+1+25*2+4+6" \
    -o sb_redo_carlhubbsi_psmc.round-$i.psmc "$SPLIT" &

  ((job_count++))

  # If we've hit max parallel jobs, wait for them to finish
  if (( job_count == MAX_JOBS )); then
    wait
    job_count=0
  fi
done

# Wait for any remaining jobs
wait
