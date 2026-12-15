#!/usr/bin/env python3
"""Verify exponent-one prime witnesses for 2^n +/- 1, 1 <= n < 1000."""
import json
from pathlib import Path
from flint import fmpz

rows = json.loads(Path(__file__).with_name("dyadic-powerful-witnesses.json").read_text())
exceptions = {("minus", 1): 1, ("plus", 3): 9}
expected = {str(n) for n in range(1, 1000)}
if set(rows) != {"minus", "plus"} or any(set(row) != expected for row in rows.values()):
    raise ValueError("wrong exponents or signs")
covered = 0
proved = set()
for label, sign in (("minus", -1), ("plus", 1)):
    for n in range(1, 1000):
        value = (1 << n) + sign
        entry = rows[label][str(n)]
        if (label, n) in exceptions:
            if entry is not None or value != exceptions[label, n]:
                raise ValueError((label, n, "exception mismatch"))
            continue
        p = int(entry)
        if p <= 1 or value % p != 0 or value % (p * p) == 0:
            raise ValueError((label, n, "not a valuation-one witness", p))
        if p not in proved:
            if not fmpz(p).is_prime():  # Proved primality, not is_probable_prime().
                raise ValueError((label, n, "witness not prime", p))
            proved.add(p)
        covered += 1
print(f"Verified {covered} valuation-one rows with {len(proved)} distinct prime witnesses.")
print("Only powerful rows in the range: 2^1 - 1 = 1 and 2^3 + 1 = 9.")
