#!/bin/bash
#SBATCH --job-name=downloadgenome # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=downloadgenome.err # error file
#SBATCH --output=downloadgenome.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB
#SBATCH --array=1-11

module load miniconda3
conda activate /hb/home/etashi/envs/ncbi

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes

## Get species name from list
species=$(sed -n "${SLURM_ARRAY_TASK_ID}p" species_list.txt)
#Reads the N-th line (based on array task ID) from species_list.txt and stores it in the variable species.
#So task 1 reads line 1, task 2 reads line 2, etc.
safe_name=$(echo "$species" | tr ' ' '_' | tr -d "'")
#Converts spaces in the species name to underscores and removes apostrophes to create a safe filename
## Download genome
datasets download genome taxon "$species" \
  --include genome,cds,protein,seq-report \
  --filename "${safe_name}_genome.zip"
## Make directory for extracted data
mkdir -p "${safe_name}_genome_data"

