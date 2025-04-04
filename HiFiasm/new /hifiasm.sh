#!/bin/bash
#SBATCH --job-name=hifi # Name the job hifi to the queue
#SBATCH --time=7-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hifi.err # error file
#SBATCH --output=hifi.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=32 # 32 CPUS per job
#SBATCH --mem=200GB # memory limit of 200 GB
#SBATCH --partition=256x44 # request to high memory partition

#gzip decompressed .bz2 file
gzip -c /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R1.fastq > /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/gzfile/R1.fastq.gz
gzip -c /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/fastq_files/LBQL_OmniC_NA_NA_ACGGAACA_Mesoplodon_Carlshubbi_OmniC-Mesoplodon_Carlshubbi_OmniC_I1444_L3_R2.fastq > /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/gzfile/R2.fastq.gz

# code for loading a module
module load miniconda3 #load conda
conda activate hifiasm #activate hifiasm environment

#Make your commands easier to read by defining file paths
h1=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/gzfile/R1.fastq.gz
h2=/hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/gzfile/R2.fastq.gz

hifi=/hb/groups/kelley_training/beaked_whale/PBmixRevio1579_2_A01_PHGP_30hours_1-121kbExpressCCSv32hrPE_250pM_Mesoplodon_bc2072_CCSExpress/bw2hifi_reads.fastq.gz

hifiasm -o /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/output/bw.asm -t 32 --h1 $h1 --h2 $h2 $hifi 2> /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/output/hifiasm_log.txt 
