#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO
from Bio.Alphabet import IUPAC
from Bio.Seq import Seq
from Bio.Seq import translate
from Bio.SeqRecord import SeqRecord

src_filename = "mc.fasta"
faa_filename = "aa.fasta"
input_handle  = open(src_filename, "r")
output_handle = open(faa_filename, "w")

codonTableID = 1

i = 0
for seq_record in SeqIO.parse(input_handle, "fasta", alphabet=IUPAC.ambiguous_dna)&nbsp:
    i = i + 1

    if i&nbsp% 100 == 0&nbsp:
        print("Entry&nbsp%d:&nbsp%s"&nbsp% (i, seq_record.name))
   
    try:
        proteinRecord = SeqRecord(seq_record.seq.translate(cds="false", to_stop="false", table=codonTableID), seq_record.name)
        proteinRecord.description = seq_record.description
        
        SeqIO.write(proteinRecord, output_handle, "fasta")
           
    except Exception as inst:
        print("Error translating&nbsp%s,&nbsp%s"&nbsp% (seq_record.name, inst.args[0]))

        proteinRecord = SeqRecord(translate(seq_record.seq, codonTableID), seq_record.name)
        proteinRecord.description = seq_record.description + " (translation warning: " + inst.args[0] + ")"
        
        SeqIO.write(proteinRecord, output_handle, "fasta")
        
        pass

output_handle.close()
input_handle.close()
