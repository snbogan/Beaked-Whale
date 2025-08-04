#!/bin/bash
#SBATCH --job-name=agp_maker
#SBATCH --output=agp_maker.out
#SBATCH --error=agp_maker.err
#SBATCH --time=00:10:00
#SBATCH --partition=short
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G

# Load Python if needed (adjust this to match your HPC environment)
# module load python/3.8  # or whatever version you have

# Run the script with input and output
python make_agp_from_fasta.py path/to/your_scaffolded.fasta output/scaffolds.agp
