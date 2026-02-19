#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_bcftools_c
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=01_bcftools_c_out/01_bcftools_c_%A_%a.out
#SBATCH --error=01_bcftools_c_err/01_bcftools_c_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32GB
#SBATCH --array=1-5

module load samtools
module load bcftools

# Inputs per species
BAMS=(
    ""
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/bamfiles/sorted/hubbs.sorted.bam
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/appu.sorted.bam
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/bidens.sorted.bam
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/mirus.sorted.bam
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/sorted/dens.sorted.bam
)

REFS=(
    ""
    /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_mirus_genome_data/Mesoplodon_mirus_genome_data/ncbi_dataset/data/GCA_964341445.1/GCA_964341445.1_mMesMir1.hap1.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/GCF_025265405.1/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
)

SAMPLES=(
    ""
    hubbs
    appu
    bidens
    mirus
    dens
)

# Select inputs for task
IDX=${SLURM_ARRAY_TASK_ID}
BAM=${BAMS[$IDX]}
REF=${REFS[$IDX]}
SAMPLE=${SAMPLES[$IDX]}

OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh

# Index BAM
samtools index ${BAM}

# Variant calling with consensus caller (-c)
bcftools mpileup \
    -Ou \
    -f ${REF} \
    -q 30 \
    -Q 30 \
    ${BAM} | \
bcftools call \
    -c \
    -Ov \
    -o ${OUTDIR}/${SAMPLE}.raw.vcf.gz

bcftools index ${OUTDIR}/${SAMPLE}.raw.vcf.gz
