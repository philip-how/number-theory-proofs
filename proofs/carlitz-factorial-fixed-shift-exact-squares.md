# Both squarefree and exact-square rows for fixed Carlitz-factorial shifts

This is a function-field result over `F_3[t]`, not an integer result about `n!+c` or a resolution of Erdős #1102. Write `C_n` for the Carlitz factorial with base 3, and `[k]=t^(3^k)-t`.

**Theorem.** For each of the two fixed shifts `c=+1,-1`, the polynomial `C_n+c` is squarefree for infinitely many n. For each shift, infinitely many other rows admit a monic irreducible divisor of exact valuation two. Explicit rows and divisors:

| Shift | Squarefree rows | Rows with an exact square | Exact square's irreducible base |
|---|---|---|---|
| +1 | `n=3^k`, k≥1 | `n=3^(4s)-1`, `s=5^(6j)`, j≥0 | `t^(4s)+t^s+2` |
| −1 | `n=3^k`, k≥1 | `n=3^(3s)-1`, `s=13^(6j)`, j≥0 | `t^(3s)-t^s-1` |

The construction does not use a pure characteristic-3 power to make bad rows: the indicated valuation is exactly two, not a multiple of three.

## Squarefree rows

Let `D_k` be the product of the monic degree-k polynomials. Equivalently, `D_0=1` and `D_k=[k] D_(k-1)^3`. The degree-k product identity follows, for example, by checking each monic irreducible of degree r: it occurs with total valuation `sum_(1≤j≤k/r) 3^(k-jr)` in either product. For the right-hand identity, expand `D_k=prod_(i=1)^k [i]^(3^(k-i))` and use separability of `[i]` and the fact that the irreducible divides `[i]` iff r divides i.

If `n=sum n_i 3^i` is the ternary expansion, `C_n=prod_i D_i^(n_i)`. In particular, `C_(3^k)=D_k`. Its derivative is `D_k'=-D_(k-1)^3`, supported only on irreducibles dividing `D_k`. Thus `gcd(D_k+c,D_k')=1` for either nonzero constant c.

A larger explicit good family consists of two nonzero digits at `1≤i<j` whose sum is 3 (the digit at position zero is immaterial). Write the lower digit as a. The logarithmic derivative of `C_n` then is
`
C_n'/C_n = -a/[i]+a/[j] = a([i]-[j])/([i][j]).
`
Its zeros away from the denominator divide `[j-i]`, since `[j]-[i]=[j-i]^(3^i)`. Every irreducible factor of `[j-i]` has degree at most j and divides `D_j`. Consequently no irreducible of `C_n+c` can also divide its derivative.

## Local Taylor test, valid over any finite field

For this section let the field have q elements, and use the base-q versions of `[i],D_i,C_n`. If `F_d=(-1)^d C_(q^d-1)`, the digit expansion and recurrence above give
```
C_(q^d-1) = product_(j=1)^(d-1) [j]^(q^(d-j)-1)
F_d = -product_(j=1)^(d-1) (1-[d]/[j]).
```
The second equality uses `[j]^(q^(d-j))=[d]-[d-j]`. This is the standard product `F_d` of all nonzero polynomials of degree less than d; one can also see the sign by grouping all leading coefficients for each degree 0 through d−1. The identities use only rational polynomial equalities.

Let `P` be any monic irreducible of degree d≥2 with root β, and set `u=t-β`, `S(u)=P(β+u)/u`. Since `P` is separable, `S(0)=P'(β)≠0`. Write `β_j=β^(q^j)`. The local series gives, for `1≤j<d`,
```
[j] = β_j-β-u+u^(q^j),
[d] = -u+u^(q^d).
```
Modulo `u^q`, the jth factor `1-[d]/[j]` becomes `(β_j-β)/(β_j-β-u)`. Multiplying over all conjugates other than β gives the exact truncated test
```
F_d(β+u)+1 ≡ (S(u)-S(0))/S(u)  (mod u^q).
```
Hence, with the convention `ord_u(0)=∞`,
```
min(q, v_P(F_d+1)) = min(q, ord_u(S(u)-S(0))).
```
In particular, over `F_3`, if the Taylor coefficient of `u²` in `P(β+u)` is zero and that of `u³` is nonzero, then `v_P(F_d+1)=2`.

## Explicit +1 family

Let `B(t)=t^4+t+2` over `F_3`. It has no root in `F_3`. The three monic irreducible quadratics are `t²+1`, `t²+t+2`, and `t²+2t+2`; the corresponding remainders of B are `t`, `t+1`, and `t+1`. Thus B is irreducible.

A root α lies in `F_(3^4)` and satisfies
```
α^4 = 2α+1,
α^8 = α²+α+1,
α^16 = 2α³+α+2 ≠ 1.
```
Its multiplicative order divides `3^4-1=80` but not 16, so has exact 5-adic valuation one. Put `s=5^(6j)`. A root β of `P(t)=B(t^s)` has `β^s=α` (for some root α of B), so the 5-adic valuation of the multiplicative order of β is `6j+1`. If β belongs to `F_(3^k)`, then `4|k` because `ord_5(3)=4`. For multiples k of 4, LTE gives `v_5(3^k-1)=1+v_5(k/4)`. Accordingly `4s|k`. The degree of P is 4s, and this proves its irreducibility without assuming a compositional irreducibility criterion.

Now `s≡1 mod 9`, so in characteristic 3,
```
(β+u)^s = α + β^(s-1)u + O(u^9).
```
Indeed `s=1+9m` and `(β+u)^(9m)=(β^9+u^9)^m`. From
`B(α+h)=(α³+1)h+α h³+h⁴`, the quadratic coefficient of P at β is zero and its cubic coefficient is nonzero. The Taylor test yields exact valuation two at `F_(4s)+1=C_(3^(4s)-1)+1`.

## Explicit −1 family

The cubic `B(t)=t³-t-1` has no root in `F_3), hence is irreducible. The norm of a root α from `F_27` is 1 and so its order divides 13. As α is not 1, its order is 13. Put `s=13^(6j)` and `P(t)=B(t^s)`. Each root β of P has multiplicative order with 13-adic valuation `6j+1`. As `ord_13(3)=3` and `v_13(3³-1)=1`, LTE gives `3s|k` whenever `β∈F_(3^k)`. Hence P of degree 3s is irreducible. Again `s≡1 mod 9`, and `B(α+h)=h³-h` shows the quadratic coefficient of P at β vanishes and the cubic coefficient does not. The Taylor test gives exact valuation two at `F_(3s)+1=-(C_(3^(3s)-1)-1)`.

## Independent small-row check

A separate modular polynomial calculation of the factorial recurrence, without the Taylor test, gives zero modulo the square of each base irreducible at s=1. The residues modulo its cube are respectively `1+2t^3+t^4+t^5+t^6+t^8+2t^9` at `n=80, c=+1` and `1+2t+t²+t³+t⁴+t⁶` at `n=26, c=-1`, both nonzero.

## Attribution and scope

The Carlitz factorial, function-field Wilson congruence, and construction of infinitely many function-field Wilson primes are established by [Sauerberg, Shu, Thakur and Todd, *Infinitude of Wilson primes for F_q[t]*](https://www.math.union.edu/~toddg/wilson.pdf), particularly §2. Their Theorem 2.10 includes the odd-degree `F_3` family using all exponents `13^j` at square depth at least two. The narrower `13^(6j)` family above is used to certify **exactly** two by the local Taylor identity. The even-degree family yields the other constant shift. These proofs need no distribution hypothesis or integer Wilson-prime result. The local Frobenius calculation has no stated transfer to integer factorials.

The differential characterization and general infinitude of function-field Wilson primes are due to [Thakur, *Differential characterization of Wilson primes for F_q[t]* (2013)](https://doi.org/10.2140/ant.2013.7.1841). The exact odd-characteristic multiplicity in terms of exponent support is in [Giraudin, *The exact multiplicity of the Wilson supercongruence in F_q[T]* (2026 preprint)](https://hexagonmath.org/2611.00076v1). The local Taylor formula above is used only for this self-contained fixed-shift construction; no priority is claimed for the general differential criteria.

[Giraudin’s related elliptic-coordinate-ring preprint](https://hexagonmath.org/2611.01007v1) already uses the same quartic-composition family with substitution exponents `25^k` in its construction, which includes the even-degree family used here. Thus the two-sign statement is best read as a self-contained combination and specialization, not as a claim to new Wilson families.
