#!/bin/bash
#SBATCH --job-name=hap1agpfromfasta # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1.err # error file
#SBATCH --output=hap1.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=5GB # memory limit of 5 GB


mkdir -p /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/agpfiles

python agpfromfasta.py /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/agpfiles/hap1.agp
