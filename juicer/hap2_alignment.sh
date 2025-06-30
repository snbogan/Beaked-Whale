#!/bin/bash
#SBATCH --job-name=hap2_alignment # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap2_alignment.err # error file
#SBATCH --output=hap2_alignment.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=80GB # memory limit of 80 GB

module load miniconda3
conda activate /hb/home/etashi/envs/bwa-mem2

#define path
h1=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq
h2=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq

#index 
bwa-mem2 index hap2_results_scaffolds_final.fa  

#align
bwa-mem2 mem -t 20 hap2_results_scaffolds_final.fa $h1 $h2 -o hap2_aligned1.sh 
