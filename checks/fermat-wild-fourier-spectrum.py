"""Exact examples for the native wild Fourier incidence spectrum.

These are Teichmuller-lifted bases congruent to 2 modulo p, not newly
discovered base-2 Wieferich primes. The finite check illustrates the
recurrence and the elementary difference-set bound; the 6/11 bound is
proved in the accompanying note by algebraic incidence, not inferred
from numerical data.
"""
from math import isqrt


def prime(q):
    return q >= 2 and all(q % j for j in range(2, isqrt(q) + 1))


def quotient(a, p):
    a %= p*p
    assert a % p
    return (pow(a, p-1, p*p)-1)//p % p


def check(r, n):
    p = r*n+1
    if not prime(p) or pow(2, r, p) != p-1 or pow(2, 2, p) == 1:
        return None
    # r is prime, so the tests give exact order 2r.
    a = pow(2,p,p*p)
    assert quotient(a,p) == 0 and pow(a,r,p*p) == p*p-1
    eta = pow(a,-2,p*p)
    W = [0] + [quotient(1-pow(eta,z,p*p), p) for z in range(1,r)]
    assert W[1:] == W[:0:-1]
    inv_r = pow(r,-1,p)
    # Compute Fourier coefficients by Horner evaluation.
    w = []
    for k in range(r):
        u = pow(eta,-k,p)
        v = 0
        for c in reversed(W):
            v = (v*u+c)%p
        w.append(v*inv_r%p)
    H = [sum(pow(k+r*l,-1,p) for l in range(n))%p for k in range(1,r)]
    assert all(H[k-1] == (w[k-1]-w[k])%p for k in range(1,r))
    K = len(set(w))
    assert K*K*n >= r-1
    assert len(set(H))*n >= r-1
    return K, r, p


if __name__ == "__main__":
    cases = []
    for r in range(5, 250):
        if prime(r):
            for n in range(2, 34, 2):
                ans = check(r,n)
                if ans is not None:
                    cases.append(ans)
    assert cases
    K,r,p=min(cases,key=lambda x:x[0]/x[1])
    print(f"{len(cases)} exact lifted-base cases; smallest distinct fraction {K}/{r} at p={p}")
    print("All wild Fourier recurrences and elementary difference-set checks passed.")
