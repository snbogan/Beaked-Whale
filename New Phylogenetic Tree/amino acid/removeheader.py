#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO

def replace_headers(input_file, output_file, new_header):
    with open(input_file, 'r') as infile, open(output_file, 'w') as outfile:
        for line in infile:
            if line.startswith(">"):
                # Replace header with the new single header
                outfile.write(f"{new_header}\n")
            else:
                # Write sequence lines as they are
                outfile.write(line)

# Example usage:
input_file = 'bbprotein.fasta.txt'   # Input file with original headers
output_file = 'bb.fasta' # Output file with replaced headers
new_header = '>bb'   # New header to replace all existing headers

replace_headers(input_file, output_file, new_header)
