#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=04_het_21
#SBATCH --time=01:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=04_het_21_out/%A_%a.out
#SBATCH --error=04_het_21_err/%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --array=0-4

cd /groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/

# Prefix list
PREFIXES=("hubbs" "appu" "dens" "mirus" "bidens")
PREFIX=${PREFIXES[$SLURM_ARRAY_TASK_ID]}

OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/scaffold21_stats
mkdir -p "$OUTDIR"

echo "Job started: $(date)"
echo "Processing prefix: $PREFIX"

HE="${PREFIX}_manual_he_sites.txt"
HO="${PREFIX}_manual_ho_sites.txt"

# Top 21 scaffold list
CONTIG_LIST="/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/${PREFIX}_21_contigs.txt"

OUT="${OUTDIR}/${PREFIX}_21_scaffold_heterozygosity.txt"

echo "Counting HE sites..."

HE_COUNT=$(
awk '
NR==FNR {keep[$1]; next}
($1 in keep) {count++}
END {print count+0}
' "$CONTIG_LIST" "$HE"
)

echo "Counting HO sites..."

HO_COUNT=$(
awk '
NR==FNR {keep[$1]; next}
($1 in keep) {count++}
END {print count+0}
' "$CONTIG_LIST" "$HO"
)

TOTAL=$((HE_COUNT + HO_COUNT))

if [ "$TOTAL" -gt 0 ]; then
    PROP_HE=$(awk -v he="$HE_COUNT" -v total="$TOTAL" 'BEGIN{printf "%.10f", he/total}')
else
    PROP_HE="NA"
fi

cat > "$OUT" <<EOF
species    he_sites    ho_sites    total_called_sites    proportion_he
$PREFIX    $HE_COUNT    $HO_COUNT    $TOTAL    $PROP_HE
EOF

echo "Results written to $OUT"
echo "HE sites: $HE_COUNT"
echo "HO sites: $HO_COUNT"
echo "Total sites: $TOTAL"
echo "Proportion HE: $PROP_HE"
echo "Job finished: $(date)"
