#!/bin/bash
#SBATCH --job-name=fastq # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=fastq.err # error file
#SBATCH --output=fastq.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB
#SBATCH --array=1-4

module load miniconda3
conda activate /hb/home/etashi/envs/sratools

# Get the correct ID from the array
sra_id=$(sed -n "${SLURM_ARRAY_TASK_ID}p" sra-id.txt)

# Optional: echo ID for debugging
echo "Processing $sra_id"

# Make output dir
mkdir -p "$sra_id"

# Download and extract fastq
fasterq-dump "$sra_id" --threads 8 --outdir "$sra_id" --skip-technical --split-files --gzip
