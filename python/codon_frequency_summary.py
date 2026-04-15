coding_seq = "ATGGCCGCCGAACTGATCGTCAAGGGTAAACCCGGGTTTAA"

codons = [coding_seq[i:i+3] for i in range(0, len(coding_seq), 3) if len(coding_seq[i:i+3]) == 3]

counts = {}
for codon in codons:
    counts[codon] = counts.get(codon, 0) + 1

total = sum(counts.values())
freq = {codon: round(count / total, 4) for codon, count in counts.items()}

print("Codon counts:", counts)
print("Codon frequencies:", freq)
