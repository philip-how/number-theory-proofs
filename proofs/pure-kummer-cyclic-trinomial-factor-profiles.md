# Cyclic three-term actual factor profiles in pure Kummer fields

This strengthens the [integral monomial-polynomial obstruction](pure-kummer-fixed-degree-monomial-factor.md) in one direction: a reduced three-term arithmetic progression of exponents modulo the field degree may wrap, so the corresponding polynomial in a monomial need not have integral coefficients. The present proof deals with that wrap, with no coefficient-height restriction.

## Theorem

Fix integers 2≤a<c with gcd(a,c)=1. Let r tend to infinity through primes; θ^r=−c, K=Q(θ), α=a−θ. Suppose γ is a proper integral divisor of α (the integral complement is a nonunit), with positive absolute norm Q coprime to acr. Suppose γ has a reduced integer polynomial representation whose support consists of three distinct exponents forming an arithmetic progression modulo r, and all three coefficients are nonzero.

1. If exponent zero is the middle of the progression (i.e. the support is {r−k,0,k}, 1≤k≤(r−1)/2), no such γ exists for sufficiently large r.
2. For (a,c)=(2,3), if exponent zero is an endpoint of the progression, the only possible prime divisor of Q for sufficiently large r is 7. This conclusion holds for all three-term cyclic progressions: exponent zero must be present, by local divisibility at c below.

The first case holds with |c|>a and either sign of c, though here we state the positive case. No conclusion about arbitrary reduced supports, or about ideal generators that require denominators in the reduced natural power basis, is intended.

## 1. Local evaluation and a uniform fixed-degree estimate

All sufficiently large prime r make T^r+c irreducible: any fixed prime q|c gives a Newton polygon of denominator r when r∤v_q(c). Thus [K:Q]=r. The absolute norm of α is a^r+c. For p|Q the order Z_p[θ] is maximal because the discriminant of T^r+c is supported on rc. Only the simple root θ≡a mod p can contribute to α; its local completion is Q_p. Consequently if p^e||Q then θ≡a mod p^e in that completion. For γ=G(θ), G∈Z[T], this proves Q|G(a). If G(a)=0 then T−a divides G, contradicting properness. In particular Q≤|G(a)|. If G has no constant term then θ divides γ, contradicting the norm coprimality with c. The norm of every integral factor of γ divides Q, and integer content of G must have absolute value 1.

We use the same fixed-degree complex logarithmic form bound as in the antecedent theorem. Precisely if R∈Z[T] has degree at most two, nonzero constant, leading coefficient L, roots β_j and coefficient maximum H, then
```
|N R(θ^k)| ≥ |L|^r ∏_j max(|β_j|^r,c^k)
                         exp(−C_c log(2r) log(2H)),       (1)
```
for 0<k<r. Indeed the conjugates of θ^k are the r roots of T^r−(−c)^k; equality β_j^r=(−c)^k is excluded by degree r>2. In the small disk the complex principal logarithms give a nonzero linear form r log β_j−k log(−c)−2u log(−1), with |u|=O(r); outside it direct triangle bounds suffice. Root heights and principal logarithms are O(log(2H)), field degree at most two, and fixed-degree Baker–Wüstholz or Matveev gives (1). This argument does not require a nonsquare or coprime polynomial R. In particular writing m(R)=log Mahler measure, (1) gives both lower bounds
```
log |N R(θ^k)| ≥ r m(R)−C log(2r) log(2H),
log |N R(θ^k)| ≥ r log|L|+k deg R log c−C log(2r) log(2H).
```
For a quadratic polynomial m(R)≥log H−log 4 and m(R)≥log|R(0)|, directly by elementary symmetric functions and the product of roots. If H is bounded, every loss in these bounds is O(log r), uniformly.

## 2. The middle-zero case, arbitrary coefficients

Write
```
γ=A+B θ^k+C θ^(r−k),   1≤k≤(r−1)/2,
M=max(|A|,|B|,|C|)≥1.
```
With Y=θ^k we have Yγ=R(Y)=BY²+AY−cC. Thus Q=c^(−k)|N R(Y)|. The coefficient maximum H of R satisfies M≤H≤cM. The local evaluation bound is |G(a)|≤3M a^(r−k).

First, using m(R)≥log M−log 4 in (1), we obtain
```
r(log M−log 4)−k log c−O(log r log(2M))
    ≤ log Q ≤ log(3M)+(r−k)log a.
```
Since k≤r and log r=o(r), this forces M≤C_(a,c) for all sufficiently large r, independently of the coefficients. Now use m(R)≥log(c|C|)≥log c and the bounded-coefficient form of (1):
```
log Q ≥ (r−k) log c−O(log r).
```
Because r−k≥r/2 and c>a, this contradicts the local upper bound. The same proof with |c| in norm bounds establishes the signed variant.

## 3. Endpoint-zero case for a=2,c=3, arbitrary coefficients

Choose one orientation of the progression starting from zero, so the support is {0,k,2k mod r}. If 2k<r, this is exactly the integral monomial-polynomial profile of degree two treated in the antecedent theorem. Its only possible nonunit norm factors for sufficiently large prime r are 7, by the antecedent's explicit cyclotomic classification. We now assume r/2<k<r, so s=2k−r is a positive odd integer less than r. Write
```
γ=A+B θ^k+C θ^s,  Y=θ^k,
R(Y)=3A+3BY−CY²=3γ.
```
The coefficient maximum of R lies in [M,3M]. Here Q=3^(−r)|N R(Y)|; the local upper bound is Q≤3M 2^k. As before, (1) and m(R)≥log M−log 4 give
```
r(log M−log 12)−O(log r log(2M)) ≤ log(3M)+k log 2,
```
so M is bounded by an absolute constant for all sufficiently large r.

The two lower bounds from (1) and m(R)≥log|3A| now yield
```
log Q ≥ r log|A|−O(log r),
log Q ≥ r log|C|+(2k−r)log 3−O(log r).       (2)
```
If |A|≥2 or |C|≥2, the first or second bound respectively implies log Q≥r log 2−O(log r). For k≤0.9r this contradicts log Q≤k log 2+O(1). For k>0.9r the second bound in (2), even with |C|=1, gives log Q≥0.8r log 3−O(log r)>r log 2+O(1), another contradiction. Thus |A|=|C|=1.

When AC=1, the two roots of R have opposite real signs, with larger absolute value
```
(3|B|+sqrt(9B²+12))/2 > 3
```
and smaller absolute value <1 (their product has absolute value 3). When AC=−1 but |B|≥2 they have the same real sign, with larger absolute value
```
(3|B|+sqrt(9B²−12))/2 >3
```
and smaller absolute value <1. In either case denote the larger modulus by b>3. All coefficients are already bounded. In the exact resultant formula
```
Q=3^(−r)|C|^r ∏_(j=1)^2 |β_j^r−(−3)^k|,
```
the large-root factor is ≥b^r/2, and the small-root factor is ≥3^k/2 for sufficiently large r, uniformly over the finite coefficient choices. This gives Q≥(b/3)^r 3^k/4, contradicting Q≤3M 2^k.

It remains that AC=−1 and |B|=1. The two roots of R then lie on the circle of radius sqrt(3), with arguments ±π/6 or ±5π/6. Since r>3 is prime, the cosine of r times either such angle is ±sqrt(3)/2. The exact norm formula simplifies to
```
Q=1+3^s±3^((s+1)/2).                         (3)
```
At the local evaluation divisibility, Q divides A+B2^k+C2^s and also 2^r+3. Put X=2^s. Squaring the equation B2^k≡−A−CX mod Q gives
```
−3X≡1−2X+X² mod Q,
X²+X+1≡0 mod Q.                              (4)
```
A further actual-order obstruction makes the remaining range finite. If Q>1, Q is coprime to 6, and (4) gives 2^(3s)≡1 mod Q. Since −3≡2^r mod Q, the group generated by 2 and −3 in (Z/QZ)* has cardinality at most 3s. Among the (floor sqrt(3s)+1)^2 distinct formal exponent pairs (i,j), 0≤i,j≤floor sqrt(3s), two give equal residues. The resulting nonzero vector (u,v) of exponent differences, |u|,|v|≤sqrt(3s), satisfies 2^u(−3)^v≡1 mod Q. Its rational difference from 1 is nonzero by unique prime factorization, and after clearing the denominator its numerator has absolute value at most 2·6^ceil sqrt(3s). Therefore
```
log Q≤log 2+ceil(sqrt(3s)) log 6.
```
For odd s≥3 equation (3) also gives Q≥(2/3)3^s. These bounds are incompatible for s≥101: at s=101, s log 3−log(3/2)>log 2+(sqrt(3s)+1)log 6, and the difference is increasing thereafter by differentiation. The overlap range can be checked by the exact, integer-only code below:
```js
let solutions = [];
for (let s=1n; s<=101n; s+=2n) {
  for (let z of [-1n,1n]) {
    let Q=1n+3n**s+z*3n**((s+1n)/2n), X=2n**s;
    if ((X*X+X+1n)%Q===0n)
      solutions.push([String(s),String(z),String(Q)]);
  }
}
console.log(solutions);
// [ [ '1', '-1', '1' ], [ '1', '1', '7' ] ]
```
Thus the wrapped endpoint case admits only norms 1 and 7. The exact classification is only a necessary condition (the sign and exponent may impose other restrictions); existence for each configuration is not claimed.

## 4. Actual square-owner interpretation

For an actual p^h|2^r+3, p∤6r, let P be the oriented degree-one prime above p. A proposed proper principal integral generator of P^m, 1≤m≤h, is an actual divisor of α. If p≠7 and r is sufficiently large, its reduced integer polynomial cannot be supported on a cyclic three-term arithmetic progression, regardless of coefficient sizes. One- and two-term reduced representations are already excluded by the antecedent (the constant term must be present). This includes the cases where the reduced exponents wrap modulo r, absent from the integral-polynomial hypothesis. It does not exclude arbitrary trinomials: a general three-point support need not be an arithmetic progression. Nor does it prove a prime ideal has a principal class power among the actual depths. No fixed-shift squarefree-infinitude theorem follows.

AI-assisted research note; no independent human or formal verification is claimed.


## 5. Composite exponent, nonunit profiles

The arguments for the middle-zero case and wrapped endpoint case in fact work for all sufficiently large integers n with T^n+c irreducible, provided γ is a nonunit (and its norm is coprime to nac as before). In the +3 case irreducibility is automatic by Eisenstein at 3. The gcd(k,n)=1 restriction can be removed as follows.

More generally, an integral nonunit divisor γ of α=a−θ, with norm coprime to nac, cannot lie in a proper subfield K'⊊K=Q(θ). Take p dividing the absolute norm of γ. Its only possible prime in the support of γ lies over the simple oriented root θ=a; the completion K_P=Q_p. Let P' be its contraction to K'. This gives e(P/P')=f(P/P')=1, since Q_p⊂K'_{P'}⊂K_P=Q_p. As [K:K']>1, the local degree sum over P' ensures a second prime above P'. But γ∈K' and v_P(γ)>0 imply v_P'(γ)>0, so both primes must divide γ, whereas only P can divide α. Contradiction. If gcd(k,n)=g>1, the cyclic progression with zero middle or endpoint lies in the proper subfield Q(θ^g): its degree is at most n/g<n. Thus for nonunit factors the common-divisor case is already impossible.

Assume now gcd(k,n)=1 and replace r by n throughout (1)–(4). The irreducible minimal polynomial of θ^k has degree n, as required for (1), irrespective of compositeness. The middle-zero case still gives a contradiction (if k=n/2 then the support would not have three distinct exponents). In the wrapped endpoint case a=2,c=3, the same norm and coefficient comparisons preceding (3) work unchanged, so again only |A|=|B|=|C|=1 and AC=−1 need consideration. Now s=2k−n is positive and has the same parity as n. The exact norm is
```
Q=1+3^s−2(−1)^k 3^(s/2) cos(nϑ),
ϑ∈{π/6,5π/6}.
```
For n odd and 3∤n this is (3) unchanged. For n odd and 3|n the cosine is zero, giving Q=1+3^s, even and excluded. For n even and 3|n the cosine is ±1, giving Q=(3^(s/2)±1)², again even. For n even and 3∤n the cosine is ±1/2, giving the two possibilities
```
Q=1+3^s±3^(s/2), s even.
```
The divisibility (4) and its group-size consequence still hold: Q|a^n+c and Q|G(a) were proved with only the local coprimality condition, not primeness of n. For the last even-s possibilities, Q≥(2/3)3^s for s≥2, so the same upper bound excludes s≥101. The exact finite check is:
```js
let solutions=[];
for(let s=2n;s<=100n;s+=2n) {
  for(let z of [-1n,1n]) {
    let Q=1n+3n**s+z*3n**(s/2n), X=2n**s;
    if ((X*X+X+1n)%Q===0n)
      solutions.push([String(s),String(z),String(Q)]);
  }
}
console.log(solutions);
// [ [ '2', '-1', '7' ], [ '4', '1', '91' ] ]
```
Finally norm 91 is impossible: Q|2^n+3 would require n≡2 mod3 from 7, but n≡10 mod12 from 13 (2 has order 12 modulo 13 and 2^10≡−3). These residues conflict modulo 3. Thus the wrapped endpoint case for all composite n also has no prime divisor of Q except 7. For +3 the nonwrapped case is covered by the exact all-exponent cyclotomic classification in the [growing-degree polynomial-profile theorem](pure-kummer-growing-degree-polynomial-profile.md), §6, giving again only prime 7. Taken together these exclude any nonunit actual +3 divisor of the stated norm profile on a three-term cyclic arithmetic progression, except powers of 7 in norm, for all sufficiently large exponents n. The conclusion about zero middle is the stronger direct exclusion in §2.

This composite extension remains a restriction on actual principal divisor profiles only.
