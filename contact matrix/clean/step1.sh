#!/bin/bash
#SBATCH --job-name=primarypairs # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primarypairs.err # error file
#SBATCH --output=primarypairs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=12 # 12 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/parse
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/temp
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/sort
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/stats
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/dedup
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/cleancontact/split


#define paths 
primarygenome=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/results2_scaffolds_final00000000.fsa
alignedsam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/clean/clean.sam
parsedsam=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/parse/primaryparsed.pairsam
temp=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/temp
sortedpair=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/sort/sorted.pairsam
stats=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/sort/stats.txt
dedup=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/dedup/dedup.pairsam
mapped=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/split/mapped.pairs
bam=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/split/unsorted.bam

#hap1
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 8 --nproc-out 8 --chroms-path $primarygenome $alignedsam > $parsedsam

#sort pairsam file 
#hap1
pairtools sort --nproc 16 --tmpdir=$temp $parsedsam > $sortedpair

#removing pcr duplicates
#hap1 
pairtools dedup --nproc-in 8 --nproc-out 8 --mark-dups --output-stats $stats --output $dedup $sortedpair

#generate .pairs and bam files 
#hap1
pairtools split --nproc-in 8 --nproc-out 8 --output-pairs $mapped --output-sam $bam $dedup
