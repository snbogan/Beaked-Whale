#!/bin/bash
#SBATCH --job-name=plot # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=plot.err # error file
#SBATCH --output=plot.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

MU=1.12E-8
GEN=21.5

# make plots from the .psmc results
psmc_plot.pl -u $MU -g $GEN appu   appu.fq.psmc
psmc_plot.pl -u $MU -g $GEN bidens bidens.fq.psmc
psmc_plot.pl -u $MU -g $GEN mirus  mirus.fq.psmc
psmc_plot.pl -u $MU -g $GEN trunc  trunc.fq.psmc
