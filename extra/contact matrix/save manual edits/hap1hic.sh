#!/bin/bash
#SBATCH --job-name=hap1hic # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1hic.err # error file
#SBATCH --output=hap1hic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=8 # 8 CPUS per job
#SBATCH --mem=20GB # memory limit of 20 GB

module load miniconda3
conda activate /hb/home/etashi/envs/yahs

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/newhic

# Define input and output files
hic_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/results/results.bin
agp_file=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/hap1out_JBAT.FINAL.agp
fai_file=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa.fai
output_prefix=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/hap1/juicerpre/out/newhap1out_JBAT

# Run the Juicer pre command with logging
juicer pre -a -o $output_prefix $hic_file $agp_file $fai_file > $output_prefix.log 2>&1

