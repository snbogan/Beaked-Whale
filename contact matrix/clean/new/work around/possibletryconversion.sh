#!/bin/bash
#SBATCH --job-name=pconverter # Name the job align to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pconverter.err # error file
#SBATCH --output=pconverter.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=5 # 5 CPUS per job
#SBATCH --mem=25GB # memory limit of 25 GB


python3 /hb/groups/kelley_training/emma/beaked_whale/newcleancontact/possible_way/juicebox_assembly_converter.py -a /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/1primaryout_JBAT.review.assembly -f /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/primaryout_JBAT.FINAL.fa -p newprimary 
