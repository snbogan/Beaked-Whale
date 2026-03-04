#!/bin/bash
#SBATCH --job-name=pairs-to-hic # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=pairs-to-hic.err # error file
#SBATCH --output=pairs-to-hic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=100GB # memory limit of 100 GB

module load java/8u151

mkdir /hb/groups/kelley_training/emma/beaked_whale/cleancontact/hic

#define paths
mappedpairs=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/split/mapped.pairs
jar=/hb/home/etashi/envs/juicertools/juicer_tools_1.22.01.jar
hic=/hb/groups/kelley_training/emma/beaked_whale/cleancontact/hic/contact_map.hic
genome=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/primary.genome

#create contact matrix
java -Xmx1000000m  -Djava.awt.headless=true -jar $jar pre --threads 16 $mappedpairs $hic -g $genome hbw
