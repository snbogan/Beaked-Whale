#!/bin/bash
#SBATCH --job-name=hap1_juicertools # Name the job align to the queue 
#SBATCH --time=0-10:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1_juicertools.err # error file
#SBATCH --output=hap1_juicertools.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=6 # 6 CPUS per job
#SBATCH --mem=40GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/yahs


java -jar -Xmx32G juicer_tools.1.9.9_jcuda.0.8.jar pre bwhap1_JBAT.txt bwhap1_JBAT.hic.part <(cat bwhap1_JBAT.log  | grep PRE_C_SIZE | awk '{print $2" "$3}') 
