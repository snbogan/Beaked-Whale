#!/bin/bash
#SBATCH --job-name=bcftools # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bcftools.err # error file
#SBATCH --output=bcftools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load bcftools/1.21

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/consensusfq/

#define paths 
hubbsfna=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa
hubbssbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/bamfiles/sorted/hubbs.sorted.bam
hubbssfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/hubbs/consensusfq/hubbs.fq

#bidens 
bcftools mpileup -Q 30 -q 30 -Ou -f $hubbsfna \
$hubbsba | bcftools call -c -Ov | /hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $hubbsfq

