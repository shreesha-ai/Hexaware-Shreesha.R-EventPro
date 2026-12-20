
office1 = [101, 103, 105, 108, 110]
office2 = [102, 104, 106, 107, 109]

# Two Pointers
i = 0
j = 0

merged_claims = []

while i < len(office1) and j < len(office2):

    if office1[i] <= office2[j]:
        merged_claims.append(office1[i])
        i += 1
    else:
        merged_claims.append(office2[j])
        j += 1

while i < len(office1):
    merged_claims.append(office1[i])
    i += 1

while j < len(office2):
    merged_claims.append(office2[j])
    j += 1

print("Office 1 Claims:", office1)
print("Office 2 Claims:", office2)
print("Merged Claim List:", merged_claims)
