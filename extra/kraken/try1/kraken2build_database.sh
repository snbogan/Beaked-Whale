#!/bin/bash
#SBATCH --job-name=k2build # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=k2b.err # error file
#SBATCH --output=k2b.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=240GB # memory limit of 240 GB
#SBATCH --partition=256x20 # request to high memory partition

module load miniconda3
conda activate /hb/home/etashi/envs/newkraken2

mkdir -p /hb/home/etashi/lab/beaked_whale/kraken2/cont
DB=/hb/home/etashi/lab/beaked_whale/kraken2/cont/whale_contaminants

#download taxonomy
kraken2-build --download-taxonomy --db $DB --threads 20

#download libraries 
kraken2-build --download-library bacteria --db $DB --threads 20
kraken2-build --download-library viral --db $DB --threads 20
kraken2-build --download-library archaea --db $DB --threads 20
kraken2-build --download-library fungi --db $DB --threads 20
kraken2-build --download-library plasmid --db $DB --threads 20
kraken2-build --download-library UniVec_Core --db $DB --threads 20

#build database
kraken2-build --build --db $DB --threads 20
