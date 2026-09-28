#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=02_gff_busco_nocopies
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=2-00:00:00
#SBATCH --array=0-2
#SBATCH --output=02_gff_busco_nocopies_out/02_gff_busco_nocopies_%A_%a.out
#SBATCH --error=02_gff_busco_nocopies_err/02_gff_busco_nocopies_%A_%a.err

module load busco
module load miniconda3
conda activate gffread

cd /groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/

# Assemblies
GENOMES=(
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa"
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/hap1_scaffolds_final00000000.fsa"
    "/hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/hap2_scaffolds_final00000000.fsa"
)

# Liftoff annotations
GFFS=(
    "/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/primarygenome00000000_liftoff_nocopies.gff3_polished"
    "/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/hap1_scaffolds_final00000000_liftoff_nocopies_polished"
    "/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/hap2_scaffolds_final00000000_liftoff_nocopies_polished"
)

GENOME=${GENOMES[$SLURM_ARRAY_TASK_ID]}
GFF=${GFFS[$SLURM_ARRAY_TASK_ID]}

GENOME_NAME=$(basename "${GENOME}" .fsa)

PROTEINS="${GENOME_NAME}_liftoff_proteins.fa"

echo "Running BUSCO on ${GENOME_NAME}"
echo "Genome: ${GENOME}"
echo "Annotation: ${GFF}"

# Extract proteins from the lifted annotation
gffread \
    "${GFF}" \
    -g "${GENOME}" \
    -y "${PROTEINS}"

# Run BUSCO on annotated proteins
busco \
    -i "${PROTEINS}" \
    -m proteins \
    -l cetartiodactyla_odb10 \
    -o "${GENOME_NAME}_annotation_nocopies_busco" \
    -c "${SLURM_CPUS_PER_TASK}"
