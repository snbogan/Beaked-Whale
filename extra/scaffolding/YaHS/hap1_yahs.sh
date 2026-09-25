#!/bin/bash
#SBATCH --job-name=hap1_yahs # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_yahs.err # error file
#SBATCH --output=hap1_yahs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=15GB # memory limit of 15 GB

#load yahs
module load miniconda3
conda activate /hb/home/etashi/envs/yahs

#yahs script
yahs bw.asm.hic.hap1.p_ctg.fa bwhap1.sorted.bam -o /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/results/hap1_results
