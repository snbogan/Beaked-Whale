#SBATCH --job-name=psmc_nox # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=psmc_nosx.err # error file
#SBATCH --output=psmc_nox.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=50GB # memory limit of 50 GB

module load miniconda3
conda activate /hb/home/etashi/envs/psmc

fq2psmcfa -q20 /hb/groups/kelley_training/emma/beaked_whale/bwpsmc/noconatam/consensusfq/clean.fa > clean.psmcfa

#Input: includes the sex chromosomes
PSMCFA="/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/noconatam/consensusfq/clean.psmcfa"

#Scaffolds to remove 
EXCLUDE="x_scaffolds.txt"

#Outputs 
NOX="carlhubbsi_nox.psmcfa"
SPLIT="carlhubbsi_nox_split.psmcfa"
OUT="carlhubbsi_nox"

#1. Remove sex scaffolds
awk 'NR==FNR{x[">"$1];next} /^>/{keep=!($1 in x)} keep' "$EXCLUDE" "$PSMCFA" > "$NOX"

#2. Check 
echo "X scaffolds remaining: $(grep -cwFf "$EXCLUDE" "$NOX")"
echo "Scaffolds before: $(grep -c '>' "$PSMCFA")  after: $(grep -c '>' "$NOX")"

#3. Split for bootstrapping
splitfa "$NOX" > "$SPLIT"
