#!/bin/bash
#SBATCH --job-name=downloadfastq # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=downloadfastq.err # error file
#SBATCH --output=downloadfastq.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB
#SBATCH --array=1-4

module load miniconda3
conda activate /hb/home/etashi/envs/sratools

# Get the SRA ID from the list
sra_id=$(sed -n "${SLURM_ARRAY_TASK_ID}p" sra-id.txt)

# output dir
mkdir -p fastq_files/$sra_id

# Run fasterq-dump
fasterq-dump "$sra_id" --split-files --threads 8 --temp fastq_files/tmp_$sra_id --outdir fastq_files/$sra_id
