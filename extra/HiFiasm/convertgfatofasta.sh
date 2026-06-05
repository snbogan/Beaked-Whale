#!/bin/bash
#SBATCH --job-name=convertgfa # Name the job align to the queue 
#SBATCH --time=0-01:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=convertgfa.err # error file
#SBATCH --output=convertgfa.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

awk '/^S/{print ">"$2;print $3}' /hb/groups/kelley_training/emma/beaked_whale/bwhifiasm/output/bw.asm.hic.p_ctg.gfa > bw.asm.hic.p_ctg2.gfa
