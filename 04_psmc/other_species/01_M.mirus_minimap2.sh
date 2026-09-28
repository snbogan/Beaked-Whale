#!/bin/bash
#SBATCH --job-name=mirusminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=mminimap2.err # error file
#SBATCH --output=mminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/minimap2

#define paths 
mirusfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_mirus_genome_data/Mesoplodon_mirus_genome_data/ncbi_dataset/data/GCA_964341445.1/GCA_964341445.1_mMesMir1.hap1.1_genomic.fna
mirusfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/ERR13605519.fastq
mirussam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/mirus.sam

#bidens
minimap2 -t 10 -ax map-hifi $mirusfna $mirusfq > $mirussam
