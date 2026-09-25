#!/bin/bash
#SBATCH --job-name=pairs-bamfile # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pairs-bamfile.err # error file
#SBATCH --output=pairs-bamfile.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/dedup/hap1dedup.pairsam
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/dedup/hap2dedup.pairsam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped/hap1mapped.pairs
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/unsorted/hap1unsorted.bam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped/hap2mapped.pairs
h6=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/unsorted/hap2unsorted.bam


#generate .pairs and bam files 
#hap1
pairtools split --nproc-in 8 --nproc-out 8 --output-pairs $h3 --output-sam $h4 $h1
#hap2
pairtools split --nproc-in 8 --nproc-out 8 --output-pairs $h5 --output-sam $h6 $h2
