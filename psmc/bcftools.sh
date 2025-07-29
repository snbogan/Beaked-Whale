#!/bin/bash
#SBATCH --job-name=bcftools # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bcftools.err # error file
#SBATCH --output=bcftools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=40GB # memory limit of 40 GB

module load bcftools

#define paths 
bidensfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_bidens_genome_data/Mesoplodon_bidens_genome_data/ncbi_dataset/data/GCA_964148845.1/GCA_964148845.1_mMesBid2.hap2.1_genomic.fna
bidensbam=
bidensfq= 

mirusfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Mesoplodon_mirus_genome_data/Mesoplodon_mirus_genome_data/ncbi_dataset/data/GCA_964341445.1/GCA_964341445.1_mMesMir1.hap1.1_genomic.fna
mirusbam=
mirusfq=

appufna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Hyperoodon_ampullatus_genome_data/Hyperoodon_ampullatus_genome_data/ncbi_dataset/data/GCA_949752795.1/GCA_949752795.1_mHypAmp2.1_genomic.fna
appubam=
appufq=

truncfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/data/genomes/Tursiops_truncatus_genome_data/ncbi_dataset/data/GCA_011762595.2/GCA_011762595.2_mTurTru1.mat.Y_genomic.fna
truncbam=
truncfq=

#bidens 
bcftools mpileup -Q 30 -q 30 -Ou -f $bidensfna \
$bidensba, | bcftools call -c -Ov | /hb/software/apps/bcftools/gnu-1.17/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $bidensfq

#mirus
bcftools mpileup -Q 30 -q 30 -Ou -f $mirusfna \
$mirusbam, | bcftools call -c -Ov | /hb/software/apps/bcftools/gnu-1.17/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $mirusfq

#appullatus 
bcftools mpileup -Q 30 -q 30 -Ou -f $appufna \
$appubam, | bcftools call -c -Ov | /hb/software/apps/bcftools/gnu-1.17/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $appufq

#truncatus
bcftools mpileup -Q 30 -q 30 -Ou -f $truncfna \
$truncbam, | bcftools call -c -Ov | /hb/software/apps/bcftools/gnu-1.17/bin/vcfutils.pl vcf2fq \
-d 7 -D 50 -Q 30 > $truncfq
