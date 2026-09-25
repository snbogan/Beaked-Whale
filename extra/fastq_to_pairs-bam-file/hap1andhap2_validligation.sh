#!/bin/bash
#SBATCH --job-name=hap1andhap2_validligation # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1andhap2_validligation.err # error file
#SBATCH --output=hap1andhap2_validligation.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=22 # 22 CPUS per job
#SBATCH --mem=120GB # memory limit of 120 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

#deine paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/juicebox/hap1_scaffolds_final.fa
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.sam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/juicebox/hap2_results_scaffolds_final.fa
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/samfile/bwhap2.sam

#valid ligations
#hap1
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path $h1 $h2 >  hap1_parsed.pairsam
#hap2
pairtools parse --min-mapq 40 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 10 --nproc-out 10 --chroms-path $h3 $h3 >  hap2_parsed.pairsam
