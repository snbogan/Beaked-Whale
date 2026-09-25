#!/bin/bash
#SBATCH --job-name=bwindex_align # Name the job align to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bwindex_align.err # error file
#SBATCH --output=bwindex_align.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=30 # 30 CPUS per job
#SBATCH --mem=200GB # memory limit of 200 GB
#SBATCH --partition=256x44 # request to high memory partition 


#define file paths 
h1=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fasta/bw.asm.hic.p_ctg.fa
h2=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq
h3=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq
#index
bwa-mem2 index -p bw $h1
# align 
bwa-mem2 mem -t 30 bw $h2 $h3 > /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/samfile2/bw2.sam 
