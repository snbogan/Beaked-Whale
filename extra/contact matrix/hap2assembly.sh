#!/bin/bash
#SBATCH --job-name=hap1assembly # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1assembly.err # error file
#SBATCH --output=hap1assembly.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=2GB # memory limit of 2 GB

# Run the script with input and output
python assembly.py /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/results/hap2_results_scaffolds_final.cleaned.agp /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/assemblyfile/assembly/corrected_bwhap2.asm.hic.assembly
