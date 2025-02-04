#!/usr/bin/env python 
# encoding: utf-8

from Bio import SeqIO

# Parse the faulty GenBank file
records = SeqIO.parse("final_mitogenome.gb", "genbank")

# Write it out to a new file with the correct format
SeqIO.write(records, "correctred.gb", "genbank")
