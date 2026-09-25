#!/bin/bash
#SBATCH --job-name=dminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=dminimap2.err # error file
#SBATCH --output=dminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/minimap2

#define paths 
densfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/GCF_025265405.1/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
densfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/all_hifi_reads.fastq
denssam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/sam/dens.sam

#bidens
minimap2 -t 10 -ax map-hifi $densfna $densfq > $denssam
