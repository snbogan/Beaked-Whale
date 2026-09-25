#!/bin/bash
#SBATCH --job-name=newapsmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=newapsmc.err # error file
#SBATCH --output=newapsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB


#Run 25 bootstrap replicates using Beta-PSMC
for i in $(seq 1 25); do
  echo "Running bootstrap $i"
  /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/newpsmc/Beta-PSMC/beta-psmc -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" \
    -o appu.round-$i.psmc appu_split.psmcfa
done
