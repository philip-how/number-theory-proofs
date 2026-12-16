"""Recompute the finite ordinary-square mass for 2**(j*j)+3.

Python 3; no external dependencies. All reported bounds use upward integer
rounding. The asymptotic tail is proved in the associated Markdown note.
"""
from math import isqrt

LIMIT = 4_000_000
SCALE = 10**18
spf = [0]*(LIMIT+1)
for q in range(2, isqrt(LIMIT)+1):
    if not spf[q]:
        for n in range(q*q, LIMIT+1, q):
            if not spf[n]:
                spf[n] = q

def factors(n):
    while n > 1:
        q = spf[n] or n
        h = 0
        while n % q == 0:
            n //= q
            h += 1
        yield q, h

def order(p):
    d = p-1
    for q, _ in factors(p-1):
        while d % q == 0 and pow(2, d//q, p) == 1:
            d //= q
    return d

def tame_log(p, d):
    B = isqrt(d-1)+1
    table = {}
    x = 1
    for j in range(B):
        table[x] = j
        x = x*2 % p
    step = pow(2, -B, p)
    y = p-3
    for i in range((d+B-1)//B):
        if y in table and i*B+table[y] < d:
            return i*B+table[y]
        y = y*step % p
    raise AssertionError("missing tame log")

def roots_of_square(b, d):
    result = 1
    for q, h in factors(d):
        v = 0
        u = b
        while v < h and u % q == 0:
            u //= q
            v += 1
        if v == h:
            result *= q**(h//2)
            continue
        if v % 2:
            return 0
        t = h-v
        if q == 2:
            c = (1 if t == 1 else
                 (2 if u % 4 == 1 else 0) if t == 2 else
                 (4 if u % 8 == 1 else 0))
        else:
            c = 2 if pow(u, (q-1)//2, q) == 1 else 0
        result *= c*q**(v//2)
        if not result:
            return 0
    return result

count = mass = 0
for p in range(5, LIMIT, 2):
    if spf[p]:
        continue
    d = order(p)
    if pow(-3, d, p) != 1:
        continue
    q2 = (pow(2, p-1, p*p)-1)//p
    if q2 == 0:
        continue
    q3 = (pow(3, p-1, p*p)-1)//p
    t = q3*pow(q2, -1, p) % p
    w = 1 if t == 0 else (2 if pow(t,(p-1)//2,p) == 1 else 0)
    if not w:
        continue
    a = tame_log(p,d)
    n = w*roots_of_square(a,d)
    if not n:
        continue
    count += 1
    mass += (SCALE*n+p*d-1)//(p*d)
assert (count,mass) == (13120,15762558749163756)
print(count,mass)
