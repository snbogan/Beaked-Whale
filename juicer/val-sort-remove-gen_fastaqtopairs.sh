#!/bin/bash
#SBATCH --job-name=val-sort-remove-gen_fastqtopairs # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=val-sort-remove-gen_fastqtopairs.err # error file
#SBATCH --output=val-sort-remove-gen_fastqtopairs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=30 # 30 CPUS per job
#SBATCH --mem=200GB # memory limit of 200 GB
#SBATCH --partition=256x44 # request to high memory partition

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#valid ligations
#hap1
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path hap1_scaffolds_final.fa hap1_aligned.sam >  hap1_parsed.pairsam
#hap2
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path hap2_results_scaffolds_final.fa hap2_aligned.sam >  hap2_parsed.pairsam

#sorting parisam file 
#hap1
pairtools sort --nproc 10 --tmpdir=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/juicebox/temp hap1_parsed.pairsam > hap1_sorted.pairsam
#hap2
pairtools sort --nproc 10 --tmpdir=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/juicebox/temp hap2_parsed.pairsam > hap2_sorted.pairsam

#remove pcr duplicates 
#hap1 
pairtools dedup --nproc-in 10 --nproc-out 10 --mark-dups --output-stats hap1_stats.txt --output hap1_dedup.pairsam hap1_sorted.pairsam
#hap2
pairtools dedup --nproc-in 10 --nproc-out 10 --mark-dups --output-stats hap2_stats.txt --output hap2_dedup.pairsam hap2_sorted.pairsam

#generate .pairs and bam files
#hap1
pairtools split --nproc-in 10 --nproc-out 10 --output-pairs hap1_mapped.pairs --output-sam hap1_unsorted.bam hap1_dedup.pairsam
#hap2
pairtools split --nproc-in 10 --nproc-out 10 --output-pairs hap2_mapped.pairs --output-sam hap2_unsorted.bam hap2_dedup.pairsam







