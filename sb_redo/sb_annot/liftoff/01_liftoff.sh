#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_liftoff
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=3-00:00:00
#SBATCH --array=0-2
#SBATCH --output=01_liftoff_%A_%a.out
#SBATCH --error=01_liftoff_%A_%a.err

module load minimap2
module load miniconda3
conda activate liftoff

cd /groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/

# Reference files
REF_GENOME=/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
REF_GFF=/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.gff

# Target genomes
TARGET_GENOMES=(
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa"
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/hap1_scaffolds_final00000000.fsa"
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/hap2_scaffolds_final00000000.fsa"
)

TARGET_GENOME=${TARGET_GENOMES[$SLURM_ARRAY_TASK_ID]}

# Derive a name for output files
GENOME_NAME=$(basename "${TARGET_GENOME}" .fsa)

# Output files
TARGET_GFF=${GENOME_NAME}_liftoff_nocopies.gff3
UNMAPPED=${GENOME_NAME}_unmapped_features_nocopies.txt
INTERMEDIATE=${GENOME_NAME}_intermediate_nocopies

echo "Running Liftoff on ${TARGET_GENOME}"

liftoff \
    -g "${REF_GFF}" \
    -o "${TARGET_GFF}" \
    -u "${UNMAPPED}" \
    -p "${SLURM_CPUS_PER_TASK}" \
    -polish \
    -dir "${INTERMEDIATE}" \
    "${TARGET_GENOME}" \
    "${REF_GENOME}"
