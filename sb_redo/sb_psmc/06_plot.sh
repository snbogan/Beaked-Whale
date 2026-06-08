#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=hubbs_psmc_plot_sbredo
#SBATCH --time=1-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=hubbs_psmc_plot_sbredo_err/hubbs_sbredo_psmc_plot_out_%A_%a.err
#SBATCH --output=hubbs_psmc_plot_sbredo_out/hubbs_psmc_plot_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=5GB
#SBATCH --array=1-25

module load psmc
module load miniconda3
conda activate gnuplot

PSMC_DIR=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

PSMC_FILE=${PSMC_DIR}/sb_redo_carlhubbsi_psmc.round-${SLURM_ARRAY_TASK_ID}.psmc

OUT_PREFIX=hubbs.round-${SLURM_ARRAY_TASK_ID}

psmc_plot.pl \
    -u 1.12e-8 \
    -g 22.5 \
    $GT \
    -R \
    -p ${OUT_PREFIX} \
    ${PSMC_FILE}
