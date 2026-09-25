#!/bin/bash
#SBATCH --job-name=bibcftools # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bibcftools.err # error file
#SBATCH --output=bibcftools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load bcftools/1.21

#define paths 
bidensfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
bidensbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/bidens.sorted.bam
bidensfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/bidens.fq


#bidens 
bcftools mpileup -Q 30 -q 30 -Ou -f $bidensfna \
$bidensbam | bcftools call -c -Ov | /hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $bidensfq
