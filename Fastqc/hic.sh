#!/bin/bash
#SBATCH --job-name=bwr2fastqc # Name the job bwfastqc to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bwr2fastqc.out # output file
#SBATCH --error=bwr2fastqc.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB

module load fastqc/0.12.1


fastqc -t 2 -o //hb/groups/kelley_training/emma/beaked_whale/bwfastqc/bwhic_results /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq
