#!/bin/bash
#SBATCH --job-name=bamtobin # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=bamtobin.err # error file
#SBATCH --output=bamtobin.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB


module load java/8u151

mkdir /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/hap1

#define 
jar=/hb/home/etashi/envs/juicertools/juicer_tools_1.22.01.jar
bam=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/sort_align/bwhap1.sorted.bam
output=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/hap1


java -jar $jar dump -t 4 -r 10000 -p prefix $bam $output
