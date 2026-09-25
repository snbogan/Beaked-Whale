#!/bin/bash
#SBATCH --job-name=epstopdf # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pdf.err # error file
#SBATCH --output=pdf.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB

gs -sDEVICE=pdfwrite -o bidensplot.pdf bidensplot.eps
