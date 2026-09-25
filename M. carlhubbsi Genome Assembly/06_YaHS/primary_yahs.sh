#!/bin/bash
#SBATCH --job-name=yahs_try # Name the job align to the queue 
#SBATCH --time=7-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=yahs_try.err # error file
#SBATCH --output=yahs_try.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=24 # 24 CPUS per job
#SBATCH --mem=120GB # memory limit of 250 GB

#load yahs
module load miniconda3
conda activate /hb/home/etashi/envs/yahs

#yahs script
yahs bw.asm.hic.p_ctg.fa bw2.sorted.bam -o /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2
