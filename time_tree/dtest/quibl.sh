#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=quibl
#SBATCH --output=quibl.out
#SBATCH --error=quibl.err
#SBATCH --time=7-00:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=30G
#SBATCH --mail-type=ALL
#SBATCH --mail-user=snbogan@ucsc.edu

# Move to Dsuite repo
cd /hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/output_busco_phylogenomics/gene_trees_single_copy/

# load modules
module load miniconda3
conda activate quibl


# input files
INPUT=/hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/output_busco_phylogenomics/gene_trees_single_copy/quibl_input.txt
SPECIES_TREE=/hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/output_busco_phylogenomics/supermatrix/bw_iqtree_supermatrix.treefile

# output directory
OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/bwbusco/phylo/output_busco_phylogenomics/supermatrix/quibl_results

mkdir -p ${OUTDIR}

echo "Running QuIBL"

python /home/snbogan/QuIBL/QuIBL.py \
${INPUT}

echo "QuIBL finished"

### NOTE ###

# The following code was used to filter the gene trees for all tips and sufficient polytomy number

# python - <<'EOF'
# from ete3 import Tree

# Define expected tip names
# expected_tips = set(['dens-busco', 'bw_scaffold2-busco', 'ampu-busco', 'spermwhale-busco', 'bottledolph-busco', 'mirus-busco', 'bidens-busco'])

# with open('ALL.tree') as f, open('ALL.filtered.tree','w') as out:
#     for line in f:
#         t = Tree(line.strip(), format=1)
#         if set(t.get_leaf_names()) == expected_tips:
#             out.write(line)
# EOF

# python -c "
# from ete3 import Tree
# input_file = 'ALL.filtered.tree'
# output_file = 'ALL.filtered.tree_no_polytomy.txt'
# trees_to_keep = []
# with open(input_file) as f:
#     newick_strings = [line.strip() for line in f if line.strip()]
# for nw in newick_strings:
#     try:
#         t = Tree(nw)
#         t.expand_polytomies()
#        trees_to_keep.append(nw)
#     except Exception:
#         pass
# with open(output_file, 'w') as out:
#     for nw in trees_to_keep:
#         out.write(nw + '\n')
# print(f'Kept {len(trees_to_keep)}/{len(newick_strings)} trees.')
# "


