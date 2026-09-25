#!/bin/bash
#SBATCH --job-name=primaryjuicerpre # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primaryjp.err # error file
#SBATCH --output=primaryjp.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job # edit
#SBATCH --mem=2GB # memory limit of 2 GB # edit


module load miniconda3
conda activate /hb/home/etashi/envs/yahs

mkdir -p /hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out

# Define input and output files
hic_file=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2.bin
agp_file=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.agp
fai_file=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/bw.asm.hic.p_ctg.fa.fai
output_prefix=/hb/groups/kelley_training/emma/beaked_whale/newscaffolding/primary/juicerpre/out/primaryout_JBAT

# Run the Juicer pre command with logging
juicer pre -a -o $output_prefix $hic_file $agp_file $fai_file > $output_prefix.log 2>&1
