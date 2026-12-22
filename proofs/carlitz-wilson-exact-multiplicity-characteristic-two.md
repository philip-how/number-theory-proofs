# Exact multiplicity of the Wilson supercongruence in characteristic two

Let `q=2^f` and `F_d` be the product of all nonzero polynomials in `F_q[t]` of degree less than d. For a monic irreducible `P∈F_q[t]` of degree `d≥2`, put
```
r = max { i≥1 : every exponent in the support of P is 0 or 1 modulo 2^i }.
```
This maximum is finite because d≥2.

**Theorem.** The exact multiplicity is
```
v_P(F_d+1) = 2^r−1  if 1≤r≤f,
             q+1    if r>f.
```
In particular, over `F_2` every Wilson prime of degree at least two has **exact** multiplicity three, without exception. For every `F_q` of characteristic two the bound `q+1` is attained by infinitely many monic irreducibles. Here `F_d=(-1)^d C_(q^d-1)` with `C_n` the Carlitz factorial, so the same valuations describe its fixed unit shift in characteristic two. No implication for integer factorials is asserted.

## First correction in the local expansion

Write `[j]=t^(q^j)-t`. The standard Carlitz product formula is
```
F_d = -product_(1≤j<d) (1-[d]/[j]).
```
For example, use `C_(q^d-1)=product_(1≤j<d)[j]^(q^(d-j)-1)` and `[j]^(q^(d-j))=[d]-[d-j]`.

Let β be a root of P, and put `u=t-β`, `S(u)=P(β+u)/u`, `L=S(0)=P'(β)`, and `A_j=β^(q^j)-β` for `1≤j<d`. All these constants in denominators are nonzero by separability and degree d. Then
```
[j] = A_j-u+u^(q^j),       [d] = -u+u^(q^d).
```
The factor `1-[d]/[j]`, divided by `A_j/(A_j-u)`, is exactly
```
1 - u^(q^j+1)/(A_j(A_j-u+u^(q^j)))
  - (A_j-u)u^(q^d)/(A_j(A_j-u+u^(q^j))).
```
Since `q^d≥q+2`, only j=1 contributes a correction below order `q+2`. Also `product_j A_j/(A_j-u)=L/S(u)` by the factorization of P over its residue field. Therefore
```
F_d(β+u)+1 =
    1-L/S(u) + (L/S(u))u^(q+1)/A_1²   (mod u^(q+2)).
```
The order in u of a polynomial over `F_q` at β is its valuation at P.

By Lucas's binomial congruence, the first nonzero Hasse derivative of P after `P'` has index `2^r`: every exponent has lower r binary bits all zero except possibly bit 0, and at least one exponent has bit r set. The nonzero derivative of index `2^r` cannot vanish at β since its degree is below d. Hence `ord_u(S(u)-L)=2^r-1`. If `r≤f`, that order is below `q+1` and determines the exact valuation. If `r>f` and `q≥4`, its order is above `q+1` and the first correction determines the exact valuation. This also works for `q=2,r≥3`.

## The potential cancellation over F₂

The remaining case is `q=2,r=2`. The terms of order `q+1=3` can occur in both parts of the expansion. Their cancellation would give
```
P divides R = (t²+t)² P^[4] + P',
```
where `P^[4]` is the fourth Hasse derivative. Since `deg R≤d` and the only nonzero scalar in `F_2` is 1, cancellation would force `R=0` or `R=P`.

Split the support by residues modulo eight, writing
```
P = A(t⁸) + t B(t⁸) + t⁴ C(t⁸) + t⁵ D(t⁸).
```
Then `P'=B+t⁴D` and `P^[4]=C+tD`, where the polynomial arguments `t⁸` are suppressed. Therefore
```
R = B + t² C + t³ D + t⁴(C+D) + t⁵ D.
```
In either `R=0` or `R=P), coefficients in residues 2 and 3 modulo eight force `C=D=0`, contradicting `r=2`. Thus the order-three coefficient cannot cancel.

## Infinitely many maximizers

If `q≥4), let a generate `F_q^*` and take any prime ℓ dividing `q−1` (necessarily odd). For every positive integer j divisible by `2^f`, put `s=ℓ^j`. Then `s≡1 mod 2^(f+1)`. A root β of `t^s-a` has multiplicative order with ℓ-adic valuation `v_ℓ(q−1)+j`. If β belongs to `F_(q^k)`, the lifting-the-exponent identity `v_ℓ(q^k−1)=v_ℓ(q−1)+v_ℓ(k)` forces `s|k`. Therefore this binomial of degree s is irreducible, and `r≥f+1`, so its Wilson multiplicity is exactly `q+1`.

For `q=2`, use the infinite Wilson family `t^(4s)+t^s+1`, `s=5^j`, from Thakur, Theorem 2.10. Indeed the irreducible `t⁴+t+1` has roots whose order divides 15 but not 3, so for a root β of the composed polynomial, the same valuation argument at ℓ=5 and `ord_5(2)=4` forces its degree to be at least `4s`. Every exponent is 0 or 1 modulo four.

## Attribution and independent check

[Thakur, *Differential characterization of Wilson primes for F_q[t]*, Algebra & Number Theory 7 (2013), §§2.9–2.12](https://doi.org/10.2140/ant.2013.7.1841) gives the Wilson-prime differential criterion, the characteristic-two lower bound of three, the infinite `F_2` family above, and exact multiplicity three for the initial quartic. [Giraudin, *The exact multiplicity of the Wilson supercongruence in F_q[T]* (2026 preprint)](https://hexagonmath.org/2611.00076v1) gives the analogous formula for odd characteristic; the proof here treats characteristic two, including the exceptional same-order correction over `F_2`.

An independent direct modular calculation of the Carlitz recurrence checked all 224 monic irreducibles over `F_2` of degrees 2–10 and all 290 over `F_4` of degrees 2–5. It also checks `t^9+a` over `F_4` for a generator a, with exact valuation five. These checks are supplementary; the proof is not a finite test.
