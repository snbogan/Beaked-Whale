#!/usr/bin/env python
# converts agp format to assembly format (useful for juicebox)
# requires exactly 2 inputs, writes to stdout

from __future__ import print_function

import sys
from collections import defaultdict

def printUsage():
    print("\nagp2assembly.py usage:", end='')
    print("\tagp2assembly.py <input_agp_file> <output_assembly_file>")
    return

def read_from_agp(filename):
    lines = []
    clusters = defaultdict(list)
    seen_contigs = {}  # track contig names to avoid duplicates
    counter = 0
    order = []
    with open(filename) as agp:
        for line in agp:
            if line.startswith("#"):
                continue
            fields = line.strip().split("\t")
            if fields[4] != "W":
                continue
            contig_name = fields[5]
            length = fields[7]
            strand = fields[8]

            if contig_name not in seen_contigs:
                counter += 1
                seen_contigs[contig_name] = counter
                lines.append(f">{contig_name} {counter} {length}\n")
            
            index = seen_contigs[contig_name]
            this_contig = -1 * index if strand == "-" else index

            if fields[0] not in order:
                order.append(fields[0])
            
            clusters[fields[0]].append(str(this_contig))
    return lines, clusters, order
