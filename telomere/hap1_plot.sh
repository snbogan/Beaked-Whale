#!/bin/bash
#SBATCH --job-name=hap1tidk_plot # Name the job align to the queue 
#SBATCH --time=5-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1tidk_plot.err # error file
#SBATCH --output=hap1tidk_plot.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load miniconda3
conda activate /hb/home/etashi/envs/tidk

tidk plot --tsv /home/etashi/lab/beaked_whale/telomere/hap1/tidk_results/primary_search_telomeric_repeat_windows.tsv --output hap1_beaked_whale_telomeres --height 120 --width 1000
