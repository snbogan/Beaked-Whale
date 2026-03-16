#!/bin/bash
#SBATCH --job-name=phic # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=phic.err # error file
#SBATCH --output=phic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load java/8u151


# Define input and output files
out_JBAT=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/primaryout_JBAT.txt         
output_file=//hb/groups/kelley_training/emma/beaked_whale/1clean/primaryout_JBAT.hic.part  
log_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/primaryout_JBAT.log      
jar=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicer_tools.jar

# Run the juicer_tools pre command
java -jar -Xmx32G $jar pre $out_JBAT $output_file <(cat $log_file  | grep PRE_C_SIZE | awk '{print $2" "$3}')) 

mv $output_file primaryout_JBAT.hic
