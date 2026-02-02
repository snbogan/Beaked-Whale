#!/bin/bash
#SBATCH --job-name=egapx
#SBATCH --mail-type=ALL
#SBATCH --mail-user=etashi@ucsc.edu
#SBATCH --output=egapx.out
#SBATCH --error=egapx.err
#SBATCH --partition=128x24
#SBATCH --time=200:00:00
#SBATCH --mem=5GB
#SBATCH --cpus-per-task=1
#SBATCH --nodes=1
#SBATCH --ntasks=1


module load miniconda3
conda activate /hb/home/etashi/envs/egapx
module load singularity-ce/singularity-ce.4.1.4 nextflow

python3 /hb/groups/kelley_training/lulu/egapx/ui/egapx.py /hb/groups/kelley_training/lulu/egapx/annotated_genomes/Ophthalmolycus_amberensis/input_Ophthalmolycus_amberensis.yaml -e slurm -o Ophthalmolycus_amberensis.out
