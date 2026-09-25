#!/bin/bash
#SBATCH --job-name=psmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=psmc.err # error file
#SBATCH --output=psmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB
#SBATCH --array=1-4

git clone https://github.com/ChenHuaLab/Beta-PSMC

cd Beta-PSMC

make

module load psmc

INPUT_LIST=psmc_inputs.txt

FASTQ=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $INPUT_LIST)

BASENAME=$(basename "$FASTQ" .fq.gz)


fq2psmcfa -q20 "$FASTQ" > "${BASENAME}.psmcfa"
splitfa "${BASENAME}.psmcfa" > "${BASENAME}_split.psmcfa"
psmc -N25 -t15 -r5 -p "1+1+1+1+25*2+4+6" -o "${BASENAME}.psmc" "${BASENAME}.psmcfa"

for i in {1..25}; do
    beta-psmc -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" \
      -o "${BASENAME}_round-${i}.psmc" "${BASENAME}_split.psmcfa"
done
