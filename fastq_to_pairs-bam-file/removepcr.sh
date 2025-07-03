#!/bin/bash
#SBATCH --job-name=removepcr # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=removepcr.err # error file
#SBATCH --output=removepcr.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=18 # 18 CPUS per job
#SBATCH --mem=80GB # memory limit of 80 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#define paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/stats/hap1stats.txt
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/dedup/hap1dedup.pairsam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/stats/hap2stats.txt
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/dedup/hap2dedup.pairsam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/sorted/hap1sorted.pairsam
h6=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/sorted/hap2sorted.pairsam


#removing pcr duplicates
#hap1 
pairtools dedup --nproc-in 8 --nproc-out 8 --mark-dups --output-stats $h1 --output $h2 $h5
#hap2
pairtools dedup --nproc-in 8 --nproc-out 8 --mark-dups --output-stats $h3 --output $h4 $h6
