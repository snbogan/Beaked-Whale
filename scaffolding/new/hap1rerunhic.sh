#!/bin/bash
#SBATCH --job-name=hap1rerunhic # Name the job to the queue
#SBATCH --time=0-05:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1rr.err # error file
#SBATCH --output=hap1rr.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=15GB # memory limit of 15 GB

module load miniconda3
conda activate /hb/home/etashi/envs/juicertools

# Define input and output files
agp_file="out_JBAT.FINAL.agp"          # The AGP file containing scaffold information
hic_output="out_JBAT.FINAL.hic.part"   # Temporary output Hi-C file (before renaming)
log_file="out_JBAT.log"                # Log file that contains assembly size info
assembly_size_file="scaffolds_final.chrom.sizes"  # Chromosome size file
jar=/hb/home/etashi/envs/juicertools/juicer_tools.3.0.0.jar

# Run juicer_tools pre command to generate Hi-C contact map
java -jar -Xmx32G $jar pre $agp_file $hic_output <(cat $log_file | grep PRE_C_SIZE | awk '{print $2" "$3}') 

# Rename the output Hi-C contact map file to the final version
mv $hic_output hap1.FINAL.hic

# Print completion message
echo "Juicer pre command completed. Output written to out_JBAT.FINAL.hic"
