#!/bin/bash
#SBATCH --job-name=bcftools # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bcftools.err # error file
#SBATCH --output=bcftools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=15 # 15 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

module load bcftools/1.21

#define paths 

appufna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
appubam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/appu.sorted.bam
appufq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/appu.fq

#ampullatus 
bcftools mpileup -Q 30 -q 30 -Ou -f $appufna \
$appubam | bcftools call -c -Ov | /hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $appufq
