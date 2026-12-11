elements = [2,3,4,5,6,7,8,9,10]
multiplier = max(elements)/2
multipliers = [2,3,4,5,6,7,8,9]
isPrime = False

prime = []
print ("elements " + str(elements))

for x in elements:
    print(x)

print ("Max mutiplier " + str(int(multiplier)))

for x in elements:
   isPrime = False
   for m in multipliers:
    if m<x and x%m > 0 : 
      isPrime = True
      break
    else : 
      isPrime = False
    if isPrime == True : prime.append(x)

print("prime numbers " + str(prime))
