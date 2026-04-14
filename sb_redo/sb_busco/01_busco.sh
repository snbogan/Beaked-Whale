#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=01_bw_busco
#SBATCH --time=5-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=01_bw_busco.err
#SBATCH --output=01_bw_busco.out
#SBATCH --ntasks=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=60GB

module load busco

cd /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/sb_redo

busco -i /hb/groups/kelley_training/emma/beaked_whale/newcleanassemblies/primarygenome00000000.fsa -m genome -o hubbs-busco -c 16
