#!/bin/bash
#SBATCH --job-name=kmcbw # Name the job kmcbw to the queue 
#SBATCH --time=0-02:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=kmcbw.out # output file
#SBATCH --error=kmcbw.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=60GB # memory limit of 60 GB

mkdir -p /hb/home/etashi/bwkmc/kmc_temp 

kmc -k21 -t40 -m128 -ci1 -cs10000 /hb/groups/kelley_training/beaked_whale/PBmixRevio1579_2_A01_PHGP_30hours_1-121kbExpressCCSv32hrPE_250pM_Mesoplodon_bc2072_CCSExpress/m84053_240607_205216_s1.hifi_reads.bc2072.fastq.gz kmc /hb/home/etashi/bwkmc/kmc_temp/
