#!/bin/bash
#SBATCH --job-name=datasheet # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=datasheet.err # error file
#SBATCH --output=datasheet.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load java/8u151

java -jar /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicer_tools.jar dump observed KR /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/hic/newprimaryout_JBAT.hic 1 1 BP 100000 chr1_100kb_KR.txt


