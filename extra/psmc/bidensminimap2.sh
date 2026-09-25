#!/bin/bash
#SBATCH --job-name=bidensminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bminimap2.err # error file
#SBATCH --output=bminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=40GB # memory limit of 40 GB

module load minimap2/2.17

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles

#define paths 
bidensfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
bidensfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/ERR12736913.fastq
bidenssam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newminimap2/newsamfiles/bidens.sam

#bidens
minimap2 -t 10 -ax map-hifi $bidensfna $bidensfq > $bidenssam
