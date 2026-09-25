#!/bin/bash
#SBATCH --job-name=hap1_index_align # Name the job align to the queue 
#SBATCH --time=30-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_index_align.err # error file
#SBATCH --output=hap1_index_align.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=100GB # memory limit of 100 GB

module load miniconda3
conda activate /hb/home/etashi/envs/bwa-mem2

#define file paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/newcleancontact/hap1_scaffolds_final00000000.fsa
h2=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq
h3=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq
#index
bwa-mem2 index $h1
# align 
bwa-mem2 mem $h1 $h2 $h3 > /hb/groups/kelley_training/emma/beaked_whale/newcleancontact/hap1clean.sam
