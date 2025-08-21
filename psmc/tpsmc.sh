#!/bin/bash
#SBATCH --job-name=tpsmc # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=tpsmc.err # error file
#SBATCH --output=tpsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB


#Clone and build Beta-PSMC
git clone https://github.com/ChenHuaLab/Beta-PSMC
cd Beta-PSMC
make

#Load psmc module (if your cluster uses modules)
module load psmc

#Convert fastq to psmcfa
fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/trunc.fq > trunc.psmcfa

# 4. Split the psmcfa for bootstrapping
splitfa trunc.psmcfa > trunc_split.psmcfa

# 5. Run the main PSMC on the original file
psmc -N25 -t15 -r5 -p "1+1+1+1+25*2+4+6" -o trunc.psmc trunc.psmcfa

# 6. Run 25 bootstrap replicates using Beta-PSMC
for i in {1..25}; do
  echo "Running bootstrap $i"
  ./beta-psmc -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" \
    -o round-$i.psmc trunc_split.psmcfa
done
