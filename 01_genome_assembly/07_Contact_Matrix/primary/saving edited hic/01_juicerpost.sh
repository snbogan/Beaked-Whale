#!/bin/bash
#SBATCH --job-name=primary # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primary.err # error file
#SBATCH --output=primary.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

juicer post -o primaryout_JBAT 1primaryout_JBAT.review.assembly primaryout_JBAT.liftover.agp /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/bw.asm.hic.p_ctg.fa
