#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=02_haplotypecaller
#SBATCH --time=7-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=02_haplotypecaller_out/02_haplotypecaller_%A_%a.out
#SBATCH --error=02_haplotypecaller_err/02_haplotypecaller_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32GB
#SBATCH --array=1-5

module load miniconda3
conda activate gatk

# Output directory
OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh/plink

# Species list (index 1–5 matches SLURM_ARRAY_TASK_ID)
SPECIES=( "" hubbs appu bidens mirus dens )

BAMS=(
    ""
    /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/hubbs/hubbs.with_rg.bam
    /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/appu/appu.with_rg.bam
    /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/bidens/bidens.with_rg.bam
    /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/mirus/mirus.with_rg.bam
    /hb/groups/kelley_training/emma/beaked_whale/roh/plink/plink_files/dens/dens.with_rg.bam
)

REFS=(
    ""
    /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_mirus_genome_data/Mesoplodon_mirus_genome_data/ncbi_dataset/data/GCA_964341445.1/GCA_964341445.1_mMesMir1.hap1.1_genomic.fna
    /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/GCF_025265405.1/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
)

# Get BAM and reference for this array
SPECIES_NAME=${SPECIES[$SLURM_ARRAY_TASK_ID]}
BAM=${BAMS[$SLURM_ARRAY_TASK_ID]}
REF=${REFS[$SLURM_ARRAY_TASK_ID]}

WORKDIR=${OUTDIR}/plink_files/${SPECIES_NAME}

# Variant calling with GATK4 HaplotypeCaller
GATK_VCF=${OUTDIR}/${SPECIES_NAME}.gatk.vcf

echo "Running HaplotypeCaller for ${SPECIES_NAME}..."

gatk --java-options "-Xmx4g" HaplotypeCaller \
    -R ${REF} \
    -I ${BAM_WITH_RG} \
    -O ${GATK_VCF}
