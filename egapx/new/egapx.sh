#!/bin/bash
#SBATCH --job-name=egapx # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=egapx.err # error file
#SBATCH --output=egapx.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load nextflow
module load miniconda3
conda activate /hb/home/etashi/envs/python3.11
module load git

python3 /home/etashi/lab/beaked_whale/newegapx/egapx/ui/egapx.py /home/etashi/lab/beaked_whale/newegapx/input.yaml -e slurm -w /home/etashi/lab/beaked_whale/newegapx/ -o /home/etashi/lab/beaked_whale/newegapx/hubbs
