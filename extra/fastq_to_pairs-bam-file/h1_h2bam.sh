#!/bin/bash
#SBATCH --job-name=h1_h2bam # Name the job hifi to the queue
#SBATCH --time=7-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=h1_h2bam.err # error file
#SBATCH --output=h1_h2bam.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=15 # 15 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB

module load samtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped.pt

#define file paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/tempdir/hap1temp.bam
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped.pt/hap1mapped.PT.bam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/unsorted/hap1unsorted.bam
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/tempdir/hap2temp.bam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped.pt/hap2mapped.PT.bam
h6=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/unsorted/hap2unsorted.bam

#hap1
samtools sort -@16 -T $h1 -o $h2 $h3
#hap2
samtools sort -@16 -T $h4 -o $h5 $h6

