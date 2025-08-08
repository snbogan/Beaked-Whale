#!/bin/bash
#SBATCH --job-name=newhap1_yahs # Name the job align to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=newhap1_yahs.err # error file
#SBATCH --output=newhap1_yahs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

#load yahs
module load miniconda3
conda activate /hb/home/etashi/envs/yahs

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results

#yahs script
yahs -a /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted.bam -o /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results
