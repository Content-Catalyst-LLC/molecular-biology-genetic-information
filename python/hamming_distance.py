seq1 = "ATGCTAGCTAAC"
seq2 = "ATGCTGGCTATC"

def hamming_distance(a, b):
    return sum(x != y for x, y in zip(a, b))

dist = hamming_distance(seq1, seq2)
p_diff = dist / len(seq1)

print("Hamming distance:", dist)
print("Proportion different:", round(p_diff, 4))
