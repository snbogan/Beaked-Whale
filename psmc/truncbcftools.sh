#!/bin/bash
#SBATCH --job-name=truncbcftools # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=tbcftools.err # error file
#SBATCH --output=tbcftools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

truncfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Tursiops_truncatus_genome_data/ncbi_dataset/data/GCA_011762595.2/GCA_011762595.2_mTurTru1.mat.Y_genomic.fna
truncbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/bamfiles/sorted/trunc.sorted.bam
truncfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/newtrunc.fq

#truncatus
bcftools mpileup -Q 30 -q 30 -Ou -f $truncfna \
$truncbam | bcftools call -c -Ov | /hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $truncfq
