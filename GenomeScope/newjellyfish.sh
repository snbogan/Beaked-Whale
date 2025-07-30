#!/bin/bash
#SBATCH --job-name=newjellyfish # Name the job bwjellyfish to the queue
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=newjellyfish.out # output file
#SBATCH --error=newjellyfish.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=64GB # memory limit of 64 GB

module load jellyfish/2.2.7

jellyfish count <(zcat /hb/groups/kelley_training/beaked_whale/PBmixRevio1579_2_A01_PHGP_30hours_1-121kbExpressCCSv32hrPE_250pM_Mesoplodon_bc2072_CCSExpress/bw2hifi_reads.fastq.gz) -C -m 19 -s 1000000000 -t 10 -o newjellyfishoutput.jf
