#!/bin/bash
#SBATCH --job-name=cleanpsmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=cleanpsmc.err # error file
#SBATCH --output=cleanpsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

#Clone and build Beta-PSMC 
git clone https://github.com/ChenHuaLab/Beta-PSMC
cd Beta-PSMC
make

module load psmc

#Convert fastq to psmcfa
fq2psmcfa -q20 /home/etashi/lab/beaked_whale/bwpsmc/noconatam/consensusfq/clean.fq > clean.psmcfa

# 4. Split the psmcfa for bootstrapping
splitfa clean.psmcfa > clean_split.psmcfa

# 6. Run 25 bootstrap replicates using Beta-PSMC
for i in {1..25}; do
  echo "Running bootstrap $i"
  ./beta-psmc -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" \
    -o clean.round-$i.psmc clean_split.psmcfa
done
