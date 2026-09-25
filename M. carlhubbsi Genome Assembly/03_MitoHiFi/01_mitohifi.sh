#!/bin/bash
#SBATCH --job-name=bwmitohifi # Name the job bwfastqc to the queue 
#SBATCH --time=0-24:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bwmitohifi.out # output file
#SBATCH --error=bwmitohifi.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --cpus-per-task=12 # 12 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB
#SBATCH --partition=128x24

module load mitohifi

/hb/software/apps/mitohifi/conda3-3.2.2/MitoHiFi/src/mitohifi.py -r /hb/groups/kelley_training/emma/beaked_whale/fastafile/bw2_hifi_reads.fasta -f OK326893.1.fasta -g OK326893.1.gb -t 12 -o 2
