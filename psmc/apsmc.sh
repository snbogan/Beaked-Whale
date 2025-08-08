#!/bin/bash
#SBATCH --job-name=psmc.sh # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=-apsmc.err # error file
#SBATCH --output=apsmc.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3 
conda activate /hb/home/etashi/envs/psmc

#create file paths 
appufqgz=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/consensusfq/appu.fq.gz
appupsmcfa=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/psmcfa/appu.psmcfa
appusplitpsmc=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/split/appu_split.psmcfa
appupsmc=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/psmcfile/appu.psmc
appucombinedpsmc=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/psmcfile/combined/appu_combined.psmc

module load miniconda3
conda activate /hb/home/etashi/envs/psmc


fq2psmcfa -q20 $appufqgz > $appupsmcfa

splitfa $appupsmcfa > $appusplitpsmc

psmc -N25 -t15 -r5 -p "1+1+1+1+25*2+4+6" -o $appupsmc $appupsmcfa

#loop to run PSMC 100 times on split files
for i in {1..100}; do
    psmc -N25 -t15 -r5 -b -p "1+1+1+1+25*2+4+6" -o appu-round-${i}.psmc $appusplitpsmc
done

cat appu.psmc appu-round-*.psmc > $appucombinedpsmc
