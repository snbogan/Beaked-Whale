#!/bin/bash
#SBATCH --job-name=afilt # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=afilt.err # error file
#SBATCH --output=afilt.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=48GB # memory limit of 48 GB


# Load dependencies
module load blast
module load fastqc
module load miniconda3.9

# L dearborni conversion and adapter removal
bash /hb/groups/kelley_training/emma/beaked_whale/bwgenomescope2.0/otherspecies/hifiadapterfilt.sh \
 # Emma - delete -p and script will run on fastq
-l 44  -m 97 -t 8 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/ERR10906110.fastq

## fastQC
fastqc ERR10906110.filtered.fastq -o afilt.fastqc_trimmed
