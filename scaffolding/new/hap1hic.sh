#!/bin/bash
#SBATCH --job-name=hap1hic # Name the job to the queue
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
conda activate /hb/home/etashi/envs

#define paths
alignments_sorted=alignments_sorted.txt
scaffold_sizes=scaffolds_final.chrom.sizes
output_file=out.hic.part

#generate Hi-C contact matrix
java -jar -Xmx32G juicer_tools.1.9.9_jcuda.0.8.jar pre $alignments_sorted $output_file $scaffold_sizes

#rename the output file
mv $output_file hap1.hic

