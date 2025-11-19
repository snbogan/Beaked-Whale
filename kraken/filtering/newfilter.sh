#!/usr/bin/env bash
#SBATCH --job-name=newfilter # Name the job to the queue
#SBATCH --time=0-5:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=newfilter.out # output file
#SBATCH --error=newfilter.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load seqkit

# --- INPUT FILES ---
cd /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/

ASM_IN=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa # original assembly
CONTAM_IDS=/hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/newcontam.txt # contaminant list
ASM_CLEAN=/hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/filtasm/newhubbsi_primary-v1.0.a1.clean.fa # output cleaned assembly

# --- REMOVE CONTAMINANTS ---
seqkit grep -n -v -f "$CONTAM_IDS" "$ASM_IN" \
  -o "$ASM_CLEAN"

grep -c '^>' /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa
grep -c '^>' /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/filtasm/newhubbsi_primary-v1.0.a1.clean.fa

module load seqkit
seqkit grep -n -v -f /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/newcontam_ids.txt /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa \
  -o /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/filtasm/newhubbsi_primary-v1.0.a1.clean.fa

