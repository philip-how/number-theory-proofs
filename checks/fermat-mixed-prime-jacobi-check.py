"""Exact checks of mixed-prime signature and the fixed-grid mean identity.

No factorization of primitive quotient M is needed: Jacobi modulo M
equals Jacobi modulo its odd kernel. Finite checks do not prove bounds.
"""
from fractions import Fraction
from math import gcd, prod


def jacobi(a, n):
    assert n > 0 and n & 1
    a %= n
    j = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                j = -j
        a, n = n, a
        if a % 4 == n % 4 == 3:
            j = -j
        a %= n
    return j if n == 1 else 0


def cos_sign(a, b):
    v = a % (2 * b)
    assert 2 * v not in (b, 3 * b)
    return 1 if 2 * v < b or 2 * v > 3 * b else -1


def divisors(primes):
    d = [(1, 1)]
    for p in primes:
        d += [(p * a, -mu) for a, mu in d]
    return d


def step_g(a, b, divs):
    return prod(cos_sign(a * d, b) for d, _ in divs)


def sigma(n, v):
    if n <= 2:
        return 1
    v %= n
    assert v and 2 * v != n
    return 1 if 2 * v < n else -1


def signature(A, divs, v):
    return prod(sigma(2 * (A // d), v) * sigma(A // d, v)
                for d, _ in divs)


def primitive(A, divs):
    numer = prod((1 << (A // d)) + 1 for d, mu in divs if mu == 1)
    denom = prod((1 << (A // d)) + 1 for d, mu in divs if mu == -1)
    assert numer % denom == 0
    return numer // denom


def geom(t, h, modulus):
    z = 0
    for _ in range(t):
        z = (z * h + 1) % modulus
    return z


grids = 0
rows = 0
comparisons = 0
for primes in ((3, 5), (3, 7), (5, 7), (3, 5, 7), (3, 11), (7, 11)):
    P = prod(primes)
    ds = divisors(primes)
    L = 2 * P
    t = L + 1
    mean = Fraction(sum(step_g(2 * k + 1, 2 * L, ds)
                        for k in range(L)), L)
    N = L * t
    exact = Fraction(sum(step_g(2 * k + 1, 2 * N, ds) *
                         step_g(t * (2 * k + 1), 2 * N, ds)
                         for k in range(N)), N)
    assert exact == ((t - 1) * mean * mean + 1) / t, primes
    grids += 1
    for B in (1, 2, 4, 8, primes[0], 2 * primes[0]):
        A = P * B
        if A > 2500:
            continue
        M = primitive(A, ds)
        all_coset = {}
        restricted_actual = restricted_pred = 0
        for m in range(1, 2 * A, 2):
            h = pow(2, m, M)
            z = jacobi(geom(t, h, M), M)
            all_coset[m] = z
            if gcd(m, P) == 1:
                v = pow(m, -1, 2 * A)
                v2 = pow(t * m, -1, 2 * A)
                g = signature(A, ds, v)
                pred = g * signature(A, ds, v2)
                assert jacobi(h - 1, M) == g, (primes, B, m)
                assert z == pred, (primes, B, m)
                restricted_actual += z
                restricted_pred += pred
                comparisons += 2
        inclusion = sum(mu * sum(z for m, z in all_coset.items() if m % d == 0)
                        for d, mu in ds)
        assert restricted_actual == restricted_pred == inclusion
        rows += 1

print(f"PASS {grids} rational grid means, {rows} primitive rows, "
      f"{comparisons} exact symbol/correlation comparisons + all coset sums")
