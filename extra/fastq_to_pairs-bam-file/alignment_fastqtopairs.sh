#!/bin/bash
#SBATCH --job-name=alignment_fastqtopairs # Name the job align to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=alignment_fastqtopairs.err # error file
#SBATCH --output=alignment_fastqtopairs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB
#SBATCH --partition=256x44 # request to high memory partition

module load miniconda3
conda activate /hb/home/etashi/envs/bwa-mem2

#define paths
h1=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq
h2=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq

#index
#hap1
bwa-mem2 index hap1_scaffolds_final.fa
#hap2
bwa-mem2 index hap2_results_scaffolds_final.fa

#for hap1
bwa-mem2 mem -t 10 hap1_scaffolds_final.fa $h1 $h2 -o hap1_aligned.sam
#for hap2
bwa-mem2 mem -t 10 hap2_results_scaffolds_final.fa $h1 $h2 -o hap2_aligned.sam



