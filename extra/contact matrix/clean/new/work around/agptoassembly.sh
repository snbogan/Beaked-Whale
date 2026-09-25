#!/bin/bash
#SBATCH --job-name=agptoassembly # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=agpta.err # error file
#SBATCH --output=agpta.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB


python3 agp2assembly.py /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/primaryout_JBAT.FINAL.agp newestprimary.assembly
