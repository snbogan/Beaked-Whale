#!/bin/bash
#SBATCH --job-name=txt # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=txt.err # error file
#SBATCH --output=txt.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

module load psmc
module load miniconda3
conda activate /hb/home/etashi/envs/gnuplot

hubbs=/hb/home/etashi/lab/beaked_whale/bwpsmc/1psmc/hubbs/hubbs_allrounds.psmc
bidens=/hb/home/etashi/lab/beaked_whale/bwpsmc/1psmc/bidens/bidens_allrounds.psmc
mirus=/hb/home/etashi/lab/beaked_whale/bwpsmc/1psmc/mirus/mirus_allrounds.psmc

psmc_plot.pl -u 1.12e-8 -g 22.5 $GT -R -p $hubbs hubbs.combined.psmc
psmc_plot.pl -u 1.12e-8 -g 22.5 $GT -R -p $bidens bidens.combined.psmc
psmc_plot.pl -u 1.12e-8 -g 22.5 $GT -R -p $mirus mirus.combined.psmc


