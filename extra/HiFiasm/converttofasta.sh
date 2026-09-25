#!/bin/bash
#SBATCH --job-name=converttofasta # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=converttofasta.err # error file
#SBATCH --output=converttofasta.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

awk '/^S/{print ">"$2"\n"$3}' /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/output/bw.asm.hic.p_ctg.gfa | fold > bw.asm.hic.p_ctg.fa
