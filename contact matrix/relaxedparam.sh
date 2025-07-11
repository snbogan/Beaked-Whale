#!/bin/bash
#SBATCH --job-name=sort_remove_generate # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=sort-remove_generate.err # error file
#SBATCH --output=sort-remove_generate.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/new/

#define paths
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.sam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/bw.asm.hic.hap2.p_ctg.fa
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/samfile/bwhap2.sam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/new/hap1_parsed.pairsam
h6=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/new/hap2_parsed.pairsam


#valid ligations
#hap1
pairtools parse --min-mapq 10 --walks-policy 1unique --max-inter-align-gap 100 --nproc-in 10 --nproc-out 10 --chroms-path $h1 $h2 > $h5
#hap2
pairtools parse --min-mapq 10 --walks-policy 1unique --max-inter-align-gap 100 --nproc-in 10 --nproc-out 10 --chroms-path $h3 $h4 > $h6



