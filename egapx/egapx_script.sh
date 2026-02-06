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


module load miniconda3
conda activate /hb/home/etashi/envs/egapx
module load singularity-ce/singularity-ce.4.1.4 nextflow 


export SINGULARITY_CACHEDIR=$HOME/.singularity/cache
export SINGULARITY_TMPDIR=$HOME/.singularity/tmp

# Create those directories
mkdir -p "$SINGULARITY_CACHEDIR" "$SINGULARITY_TMPDIR"

python3  /hb/home/etashi/envs/egapx/egapx/ui/egapx.py /hb/groups/kelley_training/emma/beaked_whale/egapx/egapx_script/cat.yaml -e slurm -o hubbs.out
