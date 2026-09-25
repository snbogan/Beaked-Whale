#!/bin/bash
#SBATCH --job-name=sradownl # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=sra.err # error file
#SBATCH --output=sra.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

ACCESSIONS="
ERR14379134
ERR12737296
ERR1331698
ERR1331695
SRR25888830
"

mkdir -p fasta

for ACC in $ACCESSIONS
do
  prefetch $ACC
  fastq-dump --fasta 0 $ACC -O fasta
done
