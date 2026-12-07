#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=beaked_whale_psmc_nox
#SBATCH --time=1-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=psmc_nox_err/psmc_nox_%A_%a.err
#SBATCH --output=psmc_nox_out/psmc_nox_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=5GB
#SBATCH --array=1-125

# move to wd
cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/plot_noX

module load psmc
module load miniconda3

conda activate psmc

# Define PSMC directories
declare -A PSMC_DIR

PSMC_DIR[hubbs]="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/noconatam/consensusfq/psmc_nox"
PSMC_DIR[appu]="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/new1psmc/appu/nox"
PSMC_DIR[dens]="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/nox"
PSMC_DIR[mirus]="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newpsmc/mirus/nox"
PSMC_DIR[bidens]="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newpsmc/bidens/nox"

# Map array task IDs to species and bootstrap replicates
SPECIES_INDEX=$(( (SLURM_ARRAY_TASK_ID - 1) / 25 ))
ROUND=$(( (SLURM_ARRAY_TASK_ID - 1) % 25 + 1 ))

SPECIES=(hubbs appu dens mirus bidens)
SPECIES_NAME=${SPECIES[$SPECIES_INDEX]}
DIR=${PSMC_DIR[$SPECIES_NAME]}

# Find the bootstrap file without assuming its prefix
PSMC_FILE=$(find "$DIR" -maxdepth 1 -type f \
    -name "*nox.round-${ROUND}.psmc" -print -quit)

# Stop if the file does not exist
if [[ -z "$PSMC_FILE" ]]; then
    echo "ERROR: No PSMC file found for ${SPECIES_NAME}, round ${ROUND} in ${DIR}"
    exit 1
fi

# Define output prefix using the input filename
BASENAME=$(basename "$PSMC_FILE" .psmc)
OUT_PREFIX="${BASENAME}"

# Plot PSMC output
psmc_plot.pl \
    -u 1.12e-8 \
    -g 22.5 \
    -R \
    -p "$OUT_PREFIX" \
    "$PSMC_FILE"
