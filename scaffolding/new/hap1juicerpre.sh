#!/bin/bash
#SBATCH --job-name=hap1juicerpre # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1jp.err # error file
#SBATCH --output=hap1jp.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=15GB # memory limit of 15 GB


module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

# Define input and output files
hic_file="hic-to-contigs.bin"           # Input Hi-C file in .bin format
agp_file="scaffolds_final.agp"          # Input AGP file
fai_file="contigs.fa.fai"               # Input FASTA index file
output_prefix="out_JBAT"                # Output file prefix

# Run the Juicer pre command with logging
java -jar -Xmx32G juicer_tools.1.9.9_jcuda.0.8.jar pre -a -o $output_prefix $hic_file $agp_file $fai_file > $output_prefix.log 2>&1

