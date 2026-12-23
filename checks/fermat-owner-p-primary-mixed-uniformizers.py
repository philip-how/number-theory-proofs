"""Exact rational-polynomial consistency tests for mixed local radical uniformizers.
Requires SymPy. No local-field package needed.
"""
from sympy import Symbol, Poly, QQ, Matrix, Rational, invert

X = Symbol("x")


def vp(a, p):
    a = Rational(a)
    if not a:
        return 10**6
    n, d = abs(int(a.p)), int(a.q)
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    while d % p == 0:
        d //= p
        v -= 1
    return v


def check(p, j, c):
    n = p**j
    a = p**p * (1 + p*c)
    f = Poly(X**n - a, X, domain=QQ)
    one = Poly(1, X, domain=QQ)

    def red(v):
        return Poly(v, X, domain=QQ).rem(f)

    def power(y, k):
        return red(y.as_expr()**k)

    def mul(a, b):
        return (a*b).rem(f)

    def inv(y):
        return invert(y, f)

    def beta(i):
        return red(X**(p**(j-i)))

    gamma = (beta(1).mul_ground(Rational(1, p)) - one).rem(f)
    depth = 2 if c % p == p-1 else 1
    aa = 1 if depth == 1 else (p+1)//2
    bb = 0 if depth == 1 else 1
    omega = pow(c % p, -1, p)
    leading = (1 + omega) % p if depth == 1 else (-(p-1)//2) % p
    assert leading
    for i in range(2, j+1):
        theta = (mul(beta(i), inv(gamma)).mul_ground(Rational(1, omega)) - one).rem(f)
        gamma_new = power(theta, aa)
        if bb:
            gamma_new = mul(gamma_new, inv(gamma))
        gamma = gamma_new
        omega = omega * pow(leading, -aa, p) % p
        leading = pow(leading, -bb, p)

    # Exact characteristic polynomial of multiplication by gamma_j
    mat = Matrix.zeros(n)
    for col in range(n):
        value = mul(gamma, red(X**col))
        for row in range(n):
            mat[row, col] = value.nth(row)
    poly = Poly(mat.charpoly().as_expr())
    vals = [vp(coefficient, p) for coefficient in poly.all_coeffs()]
    assert len(vals) == n+1 and vals[0] == 0
    eisenstein = vals[-1] == 1 and all(v >= 1 for v in vals[1:-1])
    got = vp(poly.discriminant(), p)
    expected = j*n - (depth-1)*(p**(j-1)-1)
    assert eisenstein and got == expected, (p,j,c,eisenstein,got,expected)
    return got


if __name__ == "__main__":
    cases = [(3,2,1), (3,2,2), (3,3,1), (3,3,2),
             (5,2,1), (5,2,4), (3,2,5), (3,3,5), (7,2,6)]
    for p, j, c in cases:
        print(p, j, c, check(p,j,c))
    print("All nine exact local-Eisenstein tests passed.")
