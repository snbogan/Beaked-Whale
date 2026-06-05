#!/bin/bash
#SBATCH --job-name=newjellyfishhisto # Name the job to the queue
#SBATCH --time=0-2:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=newjellyfishhisto.out # output file
#SBATCH --error=newjellyfishhisto.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=12 # 12 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

module load jellyfish
jellyfish histo newjellyfishoutput > newjellyfishoutput.histo
# genomsescope result no different from the original bwjellyhisto.sh genomescope
