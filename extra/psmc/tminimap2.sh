#!/bin/bash
#SBATCH --job-name=tuncatusminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=tminimap2.err # error file
#SBATCH --output=tminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/minimap2

#define paths 
truncfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Tursiops_truncatus_genome_data/ncbi_dataset/data/GCA_011762595.2/GCA_011762595.2_mTurTru1.mat.Y_genomic.fna
truncfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/fastq_files/SRR25750760/SRR25750760.fastq
truncsam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/trunc.sam

#bidens
minimap2 -t 10 -ax map-hifi $truncfna $truncfq > $truncsam
