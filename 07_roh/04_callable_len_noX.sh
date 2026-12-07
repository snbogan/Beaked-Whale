#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=04_callable_length_noX
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=04_callable_length_noX_out/%A_%a.out
#SBATCH --error=04_callable_length_noX_err/%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=60G
#SBATCH --array=0-4

# Move to working directory
cd /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/

# Prefix list
PREFIXES=("hubbs" "appu" "dens" "mirus" "bidens")

# X chromosome scaffold for each species
declare -A X_CHR
X_CHR[bidens]="NC_138163.1"
X_CHR[dens]="NC_082681.1"
X_CHR[appu]="OX457055.1"
X_CHR[mirus]="OZ205419.1"
X_CHR[hubbs]="lcl|scaffold_7"

PREFIX=${PREFIXES[$SLURM_ARRAY_TASK_ID]}
EXCLUDE=${X_CHR[$PREFIX]}

OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sc_roh_manual_noX

echo "Job started: $(date)"
echo "Processing prefix: $PREFIX"
echo "Excluding X chromosome: $EXCLUDE"

HE="${PREFIX}_manual_he_sites.txt"
HO="${PREFIX}_manual_ho_sites.txt"

OUT="${OUTDIR}/${PREFIX}_callable_length.txt"

# Contig list
CONTIG_LIST="/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/${PREFIX}_21_contigs.txt"

# Same criteria previously used for ROH filtering
MIN_CALLED_SITES=50
MAX_GAP=100000        # 100 kb
MIN_DENSITY_BP=50000  # 1 site per 50 kb

mkdir -p "$OUTDIR"

echo "Filtering HE/HO to top 21 contigs, excluding X chromosome..."

# Pre-filter to contigs of interest, excluding X chromosome
awk -v exclude="$EXCLUDE" '
NR==FNR {keep[$1]; next}
($1 in keep) && $1 != exclude
' "$CONTIG_LIST" "$HE" > tmp_21_he_${PREFIX}.all.txt

awk -v exclude="$EXCLUDE" '
NR==FNR {keep[$1]; next}
($1 in keep) && $1 != exclude
' "$CONTIG_LIST" "$HO" > tmp_21_ho_${PREFIX}.all.txt

echo "Calculating callable genome length..."

{
    cat tmp_21_he_${PREFIX}.all.txt
    cat tmp_21_ho_${PREFIX}.all.txt
} \
| awk 'BEGIN{OFS="\t"} {print $1,$2}' \
| sort -k1,1 -k2,2n \
| awk -v min_called="$MIN_CALLED_SITES" \
      -v max_gap="$MAX_GAP" \
      -v min_density="$MIN_DENSITY_BP" '

BEGIN{
    OFS="\t"
    total_bp=0
    in_block=0
}

function evaluate_block(block_len, mean_bp_per_site){
    if(in_block==0)
        return

    block_len = block_end - block_start + 1
    mean_bp_per_site = block_len / called_sites

    if(called_sites >= min_called &&
       max_internal_gap <= max_gap &&
       mean_bp_per_site <= min_density){
        total_bp += block_len
    }
}

{
    scaffold=$1
    pos=$2

    if(in_block==0){
        block_scaffold=scaffold
        block_start=pos
        block_end=pos
        prev_pos=pos
        called_sites=1
        max_internal_gap=0
        in_block=1
    } else {
        gap = pos - prev_pos

        if(scaffold != block_scaffold || gap > max_gap){
            evaluate_block()

            block_scaffold=scaffold
            block_start=pos
            block_end=pos
            prev_pos=pos
            called_sites=1
            max_internal_gap=0
            in_block=1
        } else {
            if(gap > max_internal_gap)
                max_internal_gap=gap

            block_end=pos
            prev_pos=pos
            called_sites++
        }
    }
}

END{
    evaluate_block()
    callable_mb = total_bp / 1000000

    print "species", "callable_bp", "callable_mb"
    print "'"$PREFIX"'", total_bp, callable_mb
}

' > "$OUT"

# Cleanup
rm -f \
    tmp_21_he_${PREFIX}.all.txt \
    tmp_21_ho_${PREFIX}.all.txt

echo "Results written to $OUT"
cat "$OUT"

echo "Job finished: $(date)"
