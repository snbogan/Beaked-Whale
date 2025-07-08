#!/bin/bash
#SBATCH --job-name=sort_remove_generate # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=sort_remove_generate.err # error file
#SBATCH --output=sort_remove_generate.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=22 # 22 CPUS per job
#SBATCH --mem=120GB # memory limit of 120 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/tempdir
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/sorted
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/stats
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/dedup
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/mapped
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/unsorted
mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation


#define paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/tempdir
h2=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/hap1_parsed.pairsam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/sorted/hap1sorted.pairsam
h4=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/hap2_parsed.pairsam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/sorted/hap2sorted.pairsam
h6=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/stats/hap1stats.txt
h7=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/dedup/hap1dedup.pairsam
h8=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/stats/hap2stats.txt
h9=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/dedup/hap2dedup.pairsam
h10=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/mapped/hap1mapped.pairs
h11=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/unsorted/hap1unsorted.bam
h12=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/mapped/hap2mapped.pairs
h13=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/unsorted/hap2unsorted.bam
h14=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/results/hap1_scaffolds_final.fa
h15=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.sam
h16=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/results/hap2_results_scaffolds_final.fa
h17=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/samfile/bwhap2.sam
h18=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/hap1_parsed.pairsam
h19=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/valid_ligation/hap2_parsed.pairsam

#valid ligations
#hap1
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path $h14 $h15 > $h18
#hap2
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path $h16 $h17 > $h19


#sort pairsam file 
#hap1
pairtools sort --nproc 16 --tmpdir=$h1 $h2 > $h3
#hap2
pairtools sort --nproc 16 --tmpdir=$h1 $h4 > $h5


#removing pcr duplicates
#hap1 
pairtools dedup --nproc-in 8 --nproc-out 8 --mark-dups --output-stats $h6 --output $h7 $h3
#hap2
pairtools dedup --nproc-in 8 --nproc-out 8 --mark-dups --output-stats $h8 --output $h9 $h5

#generate .pairs and bam files 
#hap1
pairtools split --nproc-in 8 --nproc-out 8 --output-pairs $h10 --output-sam $h11 $h7
#hap2
pairtools split --nproc-in 8 --nproc-out 8 --output-pairs $h12 --output-sam $h13 $h9









