#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01c_liftoff_hap2_nocopies
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=3-00:00:00
#SBATCH --output=01c_liftoff_hap2_nocopies.out
#SBATCH --error=01c_liftoff_hap2_nocopies.err

module load minimap2
module load miniconda3
conda activate liftoff

cd /groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/

# Run liftoff of hap 2, which previously failed
liftoff \
    -g /groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.gff \
    -o hap2_scaffolds_final00000000_liftoff_nocopies \
    -u hap2_redo_unmapped_nocopies \
    -p "${SLURM_CPUS_PER_TASK}" \
    -polish \
    -dir hap2_redo_intermediates \
    /hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/hap2_scaffolds_final00000000.fsa \
    /hb/groups/kelley_training/emma/beaked_whale/sb_redo/sb_annot/liftoff/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
