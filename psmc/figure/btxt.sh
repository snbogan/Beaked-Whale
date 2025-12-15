#!/bin/bash
#SBATCH --job-name=btxt # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=txt.err # error file
#SBATCH --output=txt.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

perl /hb/software/spack/linux-almalinux9-x86_64/gcc-11.4.1/psmc-2016-1-21-es3hiynt5da4vqomfdsrqq2ip3ngteip/bin/utils/psmc_plot.pl -u 1.12e-8 -g 22.5 bidens bidens_allrounds.psmc
