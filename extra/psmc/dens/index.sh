#!/bin/bash
#SBATCH --job-name=idex # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=index.err # error file
#SBATCH --output=index.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load samtools 
module load bwa/0.7.17 

samtools faidx GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
bwa index GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
