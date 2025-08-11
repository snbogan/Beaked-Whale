#!/bin/bash
#SBATCH --job-name=hap1juicerpre # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1jp.err # error file
#SBATCH --output=hap1jp.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB


module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out

# Define input and output files
hic_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/results.bin
agp_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/results_scaffolds_final.agp
fai_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/results_scaffolds_final.fa.fai
output_prefix=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/hap1out_JBAT
jar=/hb/home/etashi/envs/juicertools/juicer_tools.3.0.0.jar

# Run the Juicer pre command with logging
java -jar -Xmx32G $jar pre -a $hic_file -o $output_prefix $agp_file $fai_file > $output_prefix.log 2>&1

