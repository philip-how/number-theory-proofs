"""Verify a partial exact factorization of row 119; does not certify squarefreeness."""
import json
import math
import sys

d = json.load(open(sys.argv[1], encoding="utf-8"))
certs = d["certificates"]
verified = set()

def prime(p):
    if p in verified:
        return
    assert p >= 2
    if p < 10000:
        assert all(p % k for k in range(2, math.isqrt(p) + 1))
    else:
        c = certs[str(p)]
        fs = {int(q): e for q, e in c["factors"].items()}
        assert all(e >= 1 for e in fs.values())
        assert math.prod(q**e for q, e in fs.items()) == p - 1
        for q in fs:
            assert q < p
            prime(q)
            a = c["witnesses"][str(q)]
            assert pow(a, p - 1, p) == 1
            assert math.gcd(pow(a, (p - 1)//q, p) - 1, p) == 1
    verified.add(p)

factors = list(map(int, d["known_primes"]))
r = int(d["remaining_composite"])
assert len(set(factors)) == len(factors)
for p in factors:
    prime(p)
    assert r % p != 0
assert math.prod(factors)*r == math.factorial(d["row"]) + int(d["shift"])
assert r > 1 and pow(d["composite_witness"], r-1, r) != 1
print(f"Row {d['row']}: {len(factors)} distinct certified exact-once primes, {len(str(r))}-digit composite remainder. Squarefreeness unresolved.")
