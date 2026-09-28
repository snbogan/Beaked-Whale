#!/bin/bash
#SBATCH --job-name=hap2 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap2.err # error file
#SBATCH --output=hap2.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

juicer post -o hap2out_JBAT hap2out_JBAT.review.assembly hap2out_JBAT.liftover.agp /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/bw.asm.hic.hap2.p_ctg.fa
