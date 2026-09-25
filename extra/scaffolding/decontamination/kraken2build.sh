#!/bin/bash
#SBATCH --job-name=kraken2build # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=kraken2build.err # error file
#SBATCH --output=kraken2build.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=240GB # memory limit of 240 GB #get this from kara!!!
#SBATCH --partition=256x44 # requesting high partition node

#download taxonomy
kraken2-build --download-taxonomy --db contaminants

#download library of vertebrate_mammalian 
kraken2-build --download-library viral --db contaminants 
kraken2-build --download-library bacteria --db contaminants 
kraken2-build --download-library nt --db contaminants 

#build database
kraken2-build --build --db contaminants 
