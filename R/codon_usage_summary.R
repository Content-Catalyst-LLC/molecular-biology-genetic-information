coding_seq <- "ATGGCCGCCGAACTGATCGTCAAGGGTAAACCCGGGTTTAA"

codons <- substring(coding_seq, seq(1, nchar(coding_seq), 3), seq(3, nchar(coding_seq), 3))
codons <- codons[codons != ""]

tab <- table(codons)
freq <- round(prop.table(tab), 4)

print(tab)
print(freq)
