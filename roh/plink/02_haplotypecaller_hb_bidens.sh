#!/bin/bash
#SBATCH --job-name=02_haplotypecaller_bidens
#SBATCH --time=7-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=02_haplotypecaller_bidens.out
#SBATCH --error=02_haplotypecaller_bidens.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=32GB

module load miniconda3
conda activate gatk4.2.6.1 # This version is compatible w minimap2 alignments

cd /hb/groups/kelley_training/emma/beaked_whale/roh/plink

# Create GATK dictionary if missing
gatk CreateSequenceDictionary \
        -R /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna \
        -O /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.dict

# Run HaplotypeCaller
gatk HaplotypeCaller \
    -R /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna \
    -I /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/bidens/bidens.with_rg.bam \
    -O /hb/groups/kelley_training/emma/beaked_whale/roh/plink/bidens.gatk.vcf
