#!/bin/bash
#SBATCH --job-name=hap1hic.sh # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1hic.err # error file
#SBATCH --output=hap1hic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=15GB # memory limit of 15 GB

module load miniconda3
conda activate /hb/home/etashi/envs/yahs

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/hic/out

# Define input and output files
out_JBAT=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/hap1out_JBAT.txt         # Input alignment file
output_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/hic/out/hap1out_JBAT.hic.part  # Temporary output file
log_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/hap1out_JBAT.log          # Log file
jar=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicer_tools.jar

# Run the juicer_tools pre command
java -jar -Xmx32G $jar pre $out_JBAT $output_file <(cat $log_file  | grep PRE_C_SIZE | awk '{print $2" "$3}')) 

mv $output_file hap1out_JBAT.hic
