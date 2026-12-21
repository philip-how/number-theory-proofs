#!/usr/bin/env python3
"""Exact rational certificate for the constant in factorial-composite-divisor-bound.md."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial

C = F(3, 5)

@lru_cache(None)
def composition_factorials(k, m):
    if k == 1:
        return factorial(m)
    return sum(factorial(a)*composition_factorials(k-1, m-a)
               for a in range(m+1))

def simplex_upper(k):
    return (k+C)/factorial(k)*sum(
        (-1)**m*C**(m+k-1)*composition_factorials(k,m)/factorial(m+k-1)
        for m in range(17)
    )

# ln(8/5) = 2*atanh(3/13); positive series with geometric tail.
y = F(3, 13)
log_upper = 2*sum(y**(2*j+1)/ (2*j+1) for j in range(12))
log_upper += 2*y**25/(25*(1-y*y))

def crude(k):
    return (k+C)*C**(k-1)/(factorial(k)*factorial(k-1)*(1+C))

# For k >= 7, both (k+1+C)/(k+C) and 1/(k(k+1)) decrease.
assert (8+C)/(7+C)*C/(7*8) < F(1, 50)
tail_upper = crude(7)*F(50, 49)
upper = log_upper+sum(simplex_upper(k) for k in range(3,7))+tail_upper
assert upper < F(269,500)
assert upper < F(537961,1000000)
print("Certified limsup constant < 0.538 (rational upper bound", float(upper), ")")
