#!/usr/bin/env python3
"""Exact modular checks accompanying the arbitrary native-rank ray saturation note.

No factorization of the enormous higher tower values is asserted. The checks
evaluate their normalized cyclotomic products in the required p-adic windows.
Run with Python 3.8+; no dependencies.
"""
def factors(n):
    out = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            out[d] = out.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def mobius_divisors(n):
    # Yield (a, mu(n/a)) only for nonzero coefficients.
    result = [(n, 1)]
    for ell in factors(n):
        result += [(a // ell, -mu) for a, mu in result[:]]
    return result


def vp(x, p):
    assert x != 0
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def assert_order(u, p, order):
    assert factors(p) == {p: 1}
    assert pow(u, order, p) == 1
    assert all(pow(u, order // ell, p) != 1 for ell in factors(order))


def A_derivative(B, N, p, L):
    mod = p**L
    zeta = pow(B, p**(L - 1), mod)
    assert pow(zeta, N, mod) == 1
    A = N * pow(2, -1, mod)
    for a, mu in mobius_divisors(N):
        if a == N:
            continue
        y = pow(zeta, a, mod)
        A += mu * a * y * pow(y - 1, -1, mod)
    return A % mod


def normalized_layer(B, N, p, h, k, L):
    """Phi_(N*p^k)(B)/p modulo p^L, with valuations removed exactly."""
    mod = p**L
    out = 1
    for a, mu in mobius_divisors(N):
        def unit_part(j):
            depth = h + j if a == N else 0
            big_mod = p**(L + depth)
            x = (pow(B, a * p**j, big_mod) - 1) % big_mod
            assert x % p**depth == 0
            u = x // p**depth
            assert u % p
            return u
        ratio = unit_part(k) * pow(unit_part(k - 1), -1, mod) % mod
        out = out * pow(ratio, mu, mod) % mod
    return out


def lift_root(p, D, r, L):
    """Lift r^2=-D from mod p to mod p^L."""
    assert (r*r + D) % p == 0 and r % p
    mod = p
    for _ in range(1, L):
        r += mod * ((-(r*r + D) // mod) * pow(2*r, -1, p) % p)
        mod *= p
        assert (r*r + D) % mod == 0
    return r


def conjugate_layer(zbar, d, p, k, L):
    mod = p**L
    out = 1
    for a, mu in mobius_divisors(d):
        num = (pow(zbar, a*p**k, mod) - 1) % mod
        den = (pow(zbar, a*p**(k-1), mod) - 1) % mod
        assert num % p and den % p
        out = out * pow(num * pow(den, -1, mod) % mod, mu, mod) % mod
    return out


def unit_log(u, p, L):
    """Usual log_p(u) modulo p^L, via its principal (p-1)st power."""
    mod = p**L
    x = (pow(u, p - 1, mod) - 1) % mod
    if x == 0:
        return 0
    lx = 0
    for j in range(1, 2*L + 1):
        v = vp(j, p)
        term = x**j
        assert term % p**v == 0
        part = term // p**v * pow(j // p**v, -1, mod) % mod
        lx += part if j % 2 else -part
    return lx * pow(p - 1, -1, mod) % mod


def check_anchor(p, N, h, s, d, D, r, a, b, t, expected_q, expected_tame,
                 min_k, max_k):
    assert N == 2**(s+1)*d
    assert_order(2, p, N)
    assert vp(pow(2, N//2, p**(h+1)) + 1, p) == h
    assert a*a + D*b*b == p and (a + b*r) % p == 0
    zscale = 1 if s == 0 else 2**(2**(s-1))
    assert pow(zscale*r, d, p) == 1
    r2 = lift_root(p, D, r, 2)
    barpi = (a-b*r2) % p**2
    qdigit = ((pow(barpi, p-1, p**2)-1)//p) % p
    assert qdigit == expected_q != 0
    assert_order(barpi % p, p, expected_tame)
    assert vp(A_derivative(2, N, p, t+1), p) == t
    for k in range(min_k, max_k+1):
        L = k+h+t+3
        mod = p**L
        rL = lift_root(p, D, r, L)
        zbar = -zscale*rL % mod
        barpi = (a-b*rL) % mod
        num = normalized_layer(2, N, p, h, k, L)
        lhs = (pow(num, p-1, mod)-1) % mod
        assert vp(lhs, p) == h+k-1+t
        phi = conjugate_layer(zbar,d,p,k,L)
        assert phi % p**(h+k-1) == 1
        if h+k-1 > 1:
            anti_aggregate = phi * pow(barpi,-1,mod) % mod
            ln = unit_log(num,p,L)
            la = unit_log(anti_aggregate,p,L)
            assert vp(la,p) == 1
            assert vp((ln-2*la)%mod,p) == 1
            # The actual weighted aggregate vectors in adjacent layers have
            # determinant of exact depth h+k+t (their two norm depths differ by 1).
            num2 = normalized_layer(2,N,p,h,k+1,L)
            phi2 = conjugate_layer(zbar,d,p,k+1,L)
            ln2 = unit_log(num2,p,L)
            la2 = unit_log(phi2*pow(barpi,-1,mod)%mod,p,L)
            det = (ln*(ln2-2*la2)-ln2*(ln-2*la))%mod
            assert vp(det,p) == h+k+t
    print(f"p={p}, rank={N}, h={h}, t={t}, angular digit={qdigit}: passed levels {min_k}..{max_k}")


def main():
    # p=3 and p=5 ordinary anchors, p=1093 exact repeated anchor.
    check_anchor(3,2,1,0,1,2,1,1,-1,0,2,2,2,20)
    check_anchor(5,4,1,1,1,1,3,1,-2,0,2,4,2,20)
    check_anchor(1093,364,2,1,91,1,563,-33,2,0,205,364,2,20)
    assert A_derivative(2,364,1093,1) == 463
    assert pow(2,182,1093**3)+1 == 101*1093**2
    # A genuine nonunit first derivative at rank ten, p=11.
    assert_order(2,11,10)
    assert A_derivative(2,10,11,2) == 77
    for k in range(1,21):
        L = k+4
        u = normalized_layer(2,10,11,1,k,L)
        assert vp((pow(u,10,11**L)-1)%(11**L),11) == k+1
    print("p=11, rank=10, t=1: passed levels 1..20")
    print("All exact modular checks passed.")


if __name__ == "__main__":
    main()
