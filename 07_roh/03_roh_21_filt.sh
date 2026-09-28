#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=03_roh_21_filt
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=03_roh_21_filt_out/%A_%a.out
#SBATCH --error=03_roh_21_filt_err/%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=60G
#SBATCH --array=0-4

PREFIXES=(
    "hubbs"
    "appu"
    "dens"
    "mirus"
    "bidens"
)

IDX=${SLURM_ARRAY_TASK_ID}
PREFIX=${PREFIXES[$IDX]}
WORKDIR="/hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh"
OUTDIR="${WORKDIR}/sc_roh_manual"
mkdir -p "$OUTDIR"

HE="${WORKDIR}/${PREFIX}_manual_he_sites.txt"
HO="${WORKDIR}/${PREFIX}_manual_ho_sites.txt"
OUT="${OUTDIR}/${PREFIX}_roh_filt_lengths.txt"
CONTIG_LIST="/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/${PREFIX}_21_contigs.txt"

# ROH filtering criteria
MIN_CALLED_SITES=50
MAX_GAP=100000        # 100 kb
MIN_DENSITY_BP=50000  # 1 site per 50 kb

# Clear output
> "$OUT"

echo "Filtering HE/HO for $PREFIX to 21 contigs..."

# Pre-filter once
awk 'NR==FNR {keep[$1]; next} ($1 in keep)' "$CONTIG_LIST" "$HE" > tmp_21_he_${PREFIX}.all.txt
awk 'NR==FNR {keep[$1]; next} ($1 in keep)' "$CONTIG_LIST" "$HO" > tmp_21_ho_${PREFIX}.all.txt

echo "Processing contigs..."

while read -r SCAF; do
    echo "  Processing $SCAF"

    awk -v scaf="$SCAF" 'BEGIN{OFS="\t"} $1==scaf {print $1,$2,"HE"}' \
        tmp_21_he_${PREFIX}.all.txt > tmp_21_he_${PREFIX}.txt

    awk -v scaf="$SCAF" 'BEGIN{OFS="\t"} $1==scaf {print $1,$2,"HO"}' \
        tmp_21_ho_${PREFIX}.all.txt > tmp_21_ho_${PREFIX}.txt

    cat tmp_21_he_${PREFIX}.txt tmp_21_ho_${PREFIX}.txt \
    | sort -k2,2n \
    | awk -v min_called="$MIN_CALLED_SITES" \
          -v max_gap="$MAX_GAP" \
          -v min_density="$MIN_DENSITY_BP" '
    BEGIN{
        OFS="\t"
        in_run=0
    }

    function print_run() {
        if(in_run==1){

            run_len = run_end - run_start + 1
            mean_bp_per_site = run_len / called_sites

            if(called_sites >= min_called &&
               max_internal_gap <= max_gap &&
               mean_bp_per_site <= min_density){

                print run_scaffold,
                      run_start,
                      run_end,
                      run_len,
                      ho_count,
                      called_sites,
                      max_internal_gap,
                      mean_bp_per_site
            }
        }
    }

    {
        scaffold = $1
        pos = $2
        type = $3

        if(type=="HO"){

            if(in_run==0){
                # Start new ROH
                run_scaffold = scaffold
                run_start = pos
                run_end = pos
                prev_ho_pos = pos
                ho_count = 1
                called_sites = 1
                max_internal_gap = 0
                in_run = 1

            } else {
                gap = pos - prev_ho_pos

                if(gap > max_gap){
                    # Gap too large → terminate previous ROH
                    print_run()

                    # Start new ROH
                    run_scaffold = scaffold
                    run_start = pos
                    run_end = pos
                    prev_ho_pos = pos
                    ho_count = 1
                    called_sites = 1
                    max_internal_gap = 0
                    in_run = 1

                } else {
                    # Continue ROH
                    if(gap > max_internal_gap){
                        max_internal_gap = gap
                    }

                    run_end = pos
                    prev_ho_pos = pos
                    ho_count++
                    called_sites++
                }
            }
        }

        if(type=="HE" && in_run==1){
            # HE acts as hard ROH boundary
            print_run()
            in_run=0
        }
    }

    END{
        if(in_run==1){
            print_run()
        }
    }
    ' >> "$OUT"

    rm -f tmp_21_he_${PREFIX}.txt tmp_21_ho_${PREFIX}.txt

done < "$CONTIG_LIST"

# Cleanup
rm -f tmp_21_he_${PREFIX}.all.txt tmp_21_ho_${PREFIX}.all.txt

echo "ROH results written to $OUT for $PREFIX"
echo "Job finished: $(date)"
