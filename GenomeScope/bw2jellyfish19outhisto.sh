#!/bin/bash
#SBATCH --job-name=bw2jellyfish19outhisto # Name the job bwjellyfishouthisto to the queue
#SBATCH --time=0-5:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=bw2jelly19histo.out # output file
#SBATCH --error=bw2jelly19histo.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

#load module from hummingbird 
module load jellyfish/2.2.7


jellyfish histo -t 8 bw2jellyfish19output.jf > bw2jellyfish19output.histo
