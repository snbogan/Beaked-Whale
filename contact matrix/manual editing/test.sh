#!/bin/bash
#SBATCH --job-name=test # Name the job align to the queue 
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=test.err # error file
#SBATCH --output=test.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1 CPUS per job
#SBATCH --mem=1GB # memory limit of 1 GB

awk 'NR==FNR {
        len[$1]=$2;            # map contig -> length from .fai
        next
     }
     /^>/ {
        c=$1; sub(/^>/,"",c);  # contig name
        sid=$2;                 # scaffold ID in your 3-col header
        L=(c in len)?len[c]:$3; # prefer .fai length; fall back to col3
        print ">" c " " L;
        print sid " + " c " 0 " L;
        next
     }
     {print}' /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa.fai /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/assembly/assemblyfiles/hap1.assembly > /hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/newassemblyfile/assembly/assemblyfiles/hap1.fixed.assembly

awk 'NR==FNR {
        len[$1]=$2;            # map contig -> length from .fai
