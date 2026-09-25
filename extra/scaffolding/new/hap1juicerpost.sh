#!/bin/bash
#SBATCH --job-name=newhap1_yahs # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1yahs.err # error file
#SBATCH --output=hap1yahs.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=3 # 3 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

# Define input files and output files
review_assembly="out_JBAT.review.assembly"  # Output assembly file from Juicebox
liftover_agp="out_JBAT.liftover.agp"       # Liftover AGP file
contigs_fasta="contigs.fa"                 # Input FASTA file for contigs
output_prefix="out_JBAT"                   # Prefix for output files

# Run the Juicer post command
java -jar -Xmx32G juicer_tools.1.9.9_jcuda.0.8.jar post -o $output_prefix $review_assembly $liftover_agp $contigs_fasta

