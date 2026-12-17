"""Certify the base-2 all-level ordinary-square avoidance density bounds.

Arithmetic output (no external packages):
    number of retained p <= 50,000,000: 1391614
    upward-rounded reciprocal sum, denominator 10^15: 25282189055240
    certified interval: (0.4832, 0.4891)
The analytic tail used here is proved in the accompanying note.
"""
from array import array
from fractions import Fraction
from math import gcd, isqrt

Y = 50_000_000
SCALE = 10**15
CORE = (3, 5, 17, 257, 65537)
UPPER_PAIRS = (
    (29, 7), (23, 11), (43, 7), (641, 1), (53, 13),
    (113, 7), (127, 7), (89, 11), (47, 23), (59, 29),
    (157, 13), (449, 7), (83, 41), (353, 11), (229, 19),
    (397, 11), (149, 37), (107, 53), (277, 23), (233, 29),
)

spf = array("H", [0]) * (Y // 2 + 1)
for p in range(3, isqrt(Y) + 1, 2):
    if spf[p // 2]:
        continue
    for j in range(p * p, Y + 1, 2 * p):
        if not spf[j // 2]:
            spf[j // 2] = p


def odd_order(p):
    t = p - 1
    order = t
    while t > 1:
        q = 2 if t % 2 == 0 else spf[t // 2] or t
        while t % q == 0:
            t //= q
        while order % q == 0 and pow(2, order // q, p) == 1:
            order //= q
    while order % 2 == 0:
        order //= 2
    return order


for p in CORE:
    assert spf[p // 2] == 0 and odd_order(p) == 1
    assert pow(2, p - 1, p * p) != 1

total = kept = 0
for p in range(3, Y + 1, 2):
    if spf[p // 2] or p in CORE:
        continue
    d = odd_order(p)
    if any(d % q == 0 for q in CORE):
        continue
    h = p * d
    total += (SCALE + h - 1) // h
    kept += 1

assert (kept, total) == (1391614, 25282189055240)
core_probability = Fraction(2**31, 2**32 - 1)
lower = core_probability * (1 - Fraction(total, SCALE)) - Fraction(29, isqrt(Y))
assert lower > Fraction(4832, 10000)

moduli = []
for p, d in UPPER_PAIRS:
    assert spf[p // 2] == 0 and odd_order(p) == d
    assert pow(2, p - 1, p * p) != 1
    assert not any((p * d) % q == 0 for q in CORE)
    moduli.append(p * d)
first = sum(Fraction(1, h) for h in moduli)
second = sum(
    Fraction(gcd(h, k), h * k)
    for j, h in enumerate(moduli)
    for k in moduli[:j]
)
upper = core_probability * (1 - first + second)
assert upper < Fraction(4891, 10000)
print(kept, total, float(lower), float(upper))
