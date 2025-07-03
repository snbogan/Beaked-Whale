#!/bin/bash
#SBATCH --job-name=hap1andhap2sort # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=ap1andhap2sort.err # error file
#SBATCH --output=ap1andhap2sort.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=18 # 18 CPUS per job
#SBATCH --mem=80GB # memory limit of 80 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools

h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/tempdir
h2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/valid_ligation/hap1_parsed.pairsam
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/sorted/hap1sorted.pairsam
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/valid_ligation/hap2_parsed.pairsam
h5=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/sorted/hap2sorted.pairsam

#sort pairsam file 
#hap1
pairtools sort --nproc 16 --tmpdir=$h1 $h2 > $h3
#hap2
pairtools sort --nproc 16 --tmpdir=$h1 $h4 > $h5
