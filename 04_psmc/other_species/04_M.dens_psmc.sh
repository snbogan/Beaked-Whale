#!/bin/bash
#SBATCH --job-name=dpsmc_nox # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=dpsmc_nox.err # error file
#SBATCH --output=dpsmc_nox.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

module load miniconda3
conda activate /hb/home/etashi/envs/psmc

#psmc 
for i in {1..25}; do
  echo "Running bootstrap $i"
  psmc -N25 -t15 -r5 -b \
    -p "1+1+1+1+25*2+4+6" \
    -o appu_psmc.round-$i.psmc /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/nox/dens_nox.psmcfa &
  
  # Run 4 bootstraps in parallel
  if (( i % 4 == 0 )); then
    wait
  fi
done

wait
