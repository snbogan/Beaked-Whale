#!/bin/bash
#SBATCH --job-name=hap1prep # Name the job to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1prep.err # error file
#SBATCH --output=hap1prep.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=15GB # memory limit of 15 GB

module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

#define paths 
hic_file=hic-to-contigs.bin
agp_file=scaffolds_final.agp
fai_file=contigs.fa.fai
output_file=alignments_sorted.txt

#run juicer pre command, then sort, and remove empty lines
juicer pre -o $output_file $hic_file $agp_file $fai_file | \
sort -k2,2d -k6,6d -T ./ --parallel=8 -S32G | \
awk 'NF' > alignments_sorted.txt.part

#rename the part file to the final output
mv alignments_sorted.txt.part $output_file

