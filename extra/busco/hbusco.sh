#!/bin/bash
#SBATCH --job-name=hbusco # Name the job to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hbusco.err # error file
#SBATCH --output=hbusco.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=60GB # memory limit of 60 GB

module load busco/5.4.7

busco -i /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/filtasm/hubbsi_primary-v1.0.a1.clean.fa -m genome -o hubbs-busco -c 16
