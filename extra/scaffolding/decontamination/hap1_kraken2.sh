#!/bin/bash
#SBATCH --job-name=hap1_kraken2 # Name the job align to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_kraken2.err # error file
#SBATCH --output=hap1_kraken2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/kraken2

kraken2 \
  --db kraken2_contaminants_db \
  --threads 10 \
  --memory-mapping \
  --output kraken2-hap1.stdout.txt \
  --report kraken2-hap1.report.txt \
  --classified-out hap1-contaminants.fa \
  --use-names \
  hap1_scaffolds_final.fa 
