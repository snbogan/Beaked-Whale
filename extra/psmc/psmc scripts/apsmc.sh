#!/bin/bash
#SBATCH --job-name=newapsmc
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --array=1-25
#SBATCH --time=00-10:00:00
#SBATCH --mem=50G
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --output=anewpsmc_%A_%a.out
#SBATCH --error=anewpsmc_%A_%a.err


BIN=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newpsmc/Beta-PSMC/beta-psmc
IN=appu_split.psmcfa
OUT=appu.round-${SLURM_ARRAY_TASK_ID}.psmc

$BIN -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" -o "$OUT" "$IN"
