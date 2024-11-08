#!/bin/bash
#SBATCH --job-name=bw2cutadapt # Name the job bwfastqc to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bw2cutadapt.out # output file
#SBATCH --error=bw2cutadapt.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

cutadapt -a "A{10}N{90}" -o /hb/groups/kelley_training/emma/bwfastqc_results/bwtrimmedpolyatail/bw2hifi_readstrimmedpolya.fastq.gz /hb/groups/kelley_training/beaked_whale/PBmixRevio1579_2_A01_PHGP_30hours_1-121kbExpressCCSv32hrPE_250pM_Mesoplodon_bc2072_CCSExpress/bw2hifi_reads.fastq.gz
