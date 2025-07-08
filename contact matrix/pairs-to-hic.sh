#!/bin/bash
#SBATCH --job-name=pairs-to-hic # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pairs-to-hic.err # error file
#SBATCH --output=pairs-to-hic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/contactmap

#define paths
h1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped/hap1mapped.pairs
h2=/hb/home/etashi/envs/juicertools/juicer_tools_1.22.01.jar
h3=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/contactmap/hap1_contact-map.hic
h4=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/results/hap1_scaffolds_final.fa
h5=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/mapped/hap2mapped.pairs
h6=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/fastq_to_pairs-bam-file/contactmap/hap2_contact-map.hic
h7=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/results/hap2_results_scaffolds_final.fa

#hap1
java -Xmx50m  -Djava.awt.headless=true -jar $h2 pre --threads 16 $h1 $h3 $h4
#hap2
java -Xmx50m  -Djava.awt.headless=true -jar $h2 pre --threads 16 $h5 $h6 $h7
