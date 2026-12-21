import hashlib, json, math, sys

SHA = "402d3fcc3e988daa66f7a6cc2c308f4d15097e91f4195b6e4e0a5b767bd8149c"
with open(sys.argv[1], "rb") as f:
    raw = f.read().rstrip(b"\r\n")
assert hashlib.sha256(raw).hexdigest() == SHA
data = json.loads(raw)
assert data["shift"] == 209
assert [n for n, _ in data["rows"]] == list(range(1, 53))
checked = set()
def prime(p):
    if p in checked:
        return
    assert p >= 2
    if p < 10000:
        assert all(p % d for d in range(2, math.isqrt(p)+1))
    else:
        fs, bases = data["primes"][str(p)]
        fs = list(map(int, fs))
        assert math.prod(fs) == p-1
        assert all(2 <= q < p for q in fs)
        qs = set()
        for q0, a in bases:
            q = int(q0)
            assert q in fs and q not in qs
            qs.add(q)
            prime(q)
            assert pow(a, p-1, p) == 1
            assert math.gcd(pow(a, (p-1)//q, p)-1, p) == 1
        assert qs == set(fs)
    checked.add(p)

fact = 1
for n, fs in data["rows"]:
    fact *= n
    fs = list(map(int, fs))
    assert len(fs) == len(set(fs))
    assert math.prod(fs) == fact+209
    for p in fs:
        prime(p)
assert len(checked) == 480
assert {str(p) for p in checked if p >= 10000} == set(data["primes"])
print("Verified 52 squarefree rows; 480 primes including 283 nonleaf certificates.")
