#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_picard
#SBATCH --time=7-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=01_picard_out/01_picard_%A_%a.out
#SBATCH --error=01_picard_err/01_picard_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32GB
#SBATCH --array=1-5

module load miniconda3
conda activate picard

# Output directory
OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh/plink

# Species list (index 1–5 matches SLURM_ARRAY_TASK_ID)
SPECIES=( "" hubbs appu bidens mirus dens )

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

# Get BAM and reference for this job
SPECIES_NAME=${SPECIES[$SLURM_ARRAY_TASK_ID]}
BAM=${BAMS[$SLURM_ARRAY_TASK_ID]}
REF=${REFS[$SLURM_ARRAY_TASK_ID]}

WORKDIR=${OUTDIR}/plink_files/${SPECIES_NAME}

# Create working directory if it doesn't exist
mkdir -p ${WORKDIR}

# STEP 1: Add read groups to BAM file using Picard
BAM_WITH_RG=${WORKDIR}/${SPECIES_NAME}.with_rg.bam

echo "Adding read groups to ${SPECIES_NAME} BAM file..."

picard AddOrReplaceReadGroups \
    I=${BAM} \
    O=${BAM_WITH_RG} \
    RGID=${SPECIES_NAME} \
    RGLB=${SPECIES_NAME} \
    RGPL=ILLUMINA \
    RGPU=${SPECIES_NAME} \
    RGSM=${SPECIES_NAME} \
    SORT_ORDER=coordinate \
    CREATE_INDEX=true

# Check if Picard was successful
if [ $? -ne 0 ]; then
    echo "Error: Picard failed to add read groups"
    exit 1
fi
