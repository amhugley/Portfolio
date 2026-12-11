elements = [2, 3, 4, 5, 6, 7, 8, 9, 10]
multipliers = [2, 3, 4, 5, 6, 7, 8, 9]
prime = []

for x in elements:
    # We assume it is prime until proven otherwise
    is_composite = False 
    
    for m in multipliers:
        # Only check divisors smaller than the number itself
        if m < x:
            if x % m == 0:
                is_composite = True
                break # Found a divisor, so stop checking
        
    # Only append after checking ALL possible multipliers
    if not is_composite:
        prime.append(x)

print("prime numbers " + str(prime))