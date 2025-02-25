#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO
from Bio.SeqRecord import SeqRecord

with open('aa.fasta', 'w') as output_handle:
    for record in SeqIO.pars('mc.fasta', 'fasta'):
        protein1 = record.seq.translate(to_stop=True)

        protein_record = SeqRecord(protein1, id=record.id, description='translated')
    
SeqIO.write(protein_record, output_handle, 'fasta')
