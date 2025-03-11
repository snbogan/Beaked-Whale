#!/bin/bash
#SBATCH --job-name=hifi # Name the job hifi to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hifi.err # error file
#SBATCH --output=hifi.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=32 # 32 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

hifiasm -o bw.asm -t 32 --h1 /hb/groups/kelley_training/beaked_whale/Illumina-1444/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq.bz2 --h2 /hb/groups/kelley_training/beaked_whale/Illumina-1444/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq.bz2 /hb/groups/kelley_training/beaked_whale/PBmixRevio1579_2_A01_PHGP_30hours_1-121kbExpressCCSv32hrPE_250pM_Mesoplodon_bc2072_CCSExpress/bw2hifi_reads.fastq.gz 


