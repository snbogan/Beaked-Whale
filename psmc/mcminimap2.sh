#!/bin/bash
#SBATCH --job-name=mcminimap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=mcminimap2.err # error file
#SBATCH --output=mcminimap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=10 # 10 CPUS per job
#SBATCH --mem=40GB # memory limit of 40 GB

module load minimap2/2.17

#define paths 
hubbsfna=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa
hubbsfq=
hubbssam=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/samfile2/bw2.sam

#bidens
minimap2 -ax map-hifi $hubbsfna $hubbsfq > $hubbssam
