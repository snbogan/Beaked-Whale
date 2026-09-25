#!/bin/bash
#SBATCH --job-name=hap2agp2assembly # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap2.err # error file
#SBATCH --output=hap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

python agp2assembly.py /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/agpfiles/hap2.agp /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/assembly/assemblyfiles/hap2.assembly
