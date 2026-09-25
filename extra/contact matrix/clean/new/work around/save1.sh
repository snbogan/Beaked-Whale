#!/bin/bash
#SBATCH --job-name=save1 # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=save1.err # error file
#SBATCH --output=save1.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

juicer post -o newprimaryout_JBAT /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/1primaryout_JBAT.review.assembly /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/newprimaryout_JBAT.liftover.agp /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/bw.asm.hic.p_ctg.fa
