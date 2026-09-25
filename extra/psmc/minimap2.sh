#!/bin/bash
#SBATCH --job-name=minimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=minimap2.err # error file
#SBATCH --output=minimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=40GB # memory limit of 40 GB

module load minimap2/2.17

#define paths 
bidensfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
bidensfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/ERR12736913.fastq
bidenssam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/biden.sam

mirusfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_mirus_genome_data/Mesoplodon_mirus_genome_data/ncbi_dataset/data/GCA_964341445.1/GCA_964341445.1_mMesMir1.hap1.1_genomic.fna
mirusfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/ERR13605519.fastq
mirussam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/mirus.sam

appufna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
appufq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/ERR10906110.fastq
appusam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/appu.sam

truncfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Tursiops_truncatus_genome_data/ncbi_dataset/data/GCA_011762595.2/GCA_011762595.2_mTurTru1.mat.Y_genomic.fna
truncfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/wget/minimap2/SRR25750760.fastq
truncsam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/samfiles/trunc.sam

#bidens
minimap2 -ax map-hifi $bidensfna $bidensfq > $bidenssam

#mirus
minimap2 -ax map-hifi $mirusfna $mirusfq > $mirussam

#appullatus 
minimap2 -ax map-hifi $appufna $appufq > $appusam

#truncatus 
minimap2 -ax map-hifi $truncfna $truncfq > $truncsam
