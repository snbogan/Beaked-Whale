#!/bin/bash
#SBATCH --job-name=appulatusminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=aminimap2.err # error file
#SBATCH --output=aminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/minimap2

#define paths 
appufna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
appufq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/ERR10906110.fastq
appusam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/appulatus.sam

#bidens
minimap2 -t 10 -ax map-hifi $appufna $appufq > $appusam
