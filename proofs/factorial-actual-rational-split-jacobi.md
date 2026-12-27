# Rational split corridors for actual exterior factors of fixed shifted factorials

## Statements

Fix a positive integer c. For fixed real `0<epsilon<1/6`, all sufficiently large primes p congruent to 1 modulo 3, with `m=(p-1)/3`, satisfy

* `p does not divide (m+h)!+c` for `0 <= h <= (1/3-epsilon) log p / log log p`;
* `p does not divide (m-h)!+c` for `1 <= h <= (1/6-epsilon) log p / log log p`, except possibly when `c=3,h=1` and `4p=1+27M^2` for an integer M.

An exact effective version replaces the displayed logarithmic bounds by the explicit magnitude inequalities in §2. In particular the possible exception has only O(sqrt(X)) primes up to X.

More generally, for either `d=3` or `d=4`, let `N_d(X,H;c)` count pairs (p,n) with `X<=p<=2X`, p prime congruent to 1 modulo d, `m=(p-1)/d`, `|n-m|<=H`, and `p | n!+c`. For `X>=e^2`, `0<=H<=X/10`, the uniform bound is

```
N_d(X,H;c) <<_c sqrt(X) [ H+1 + H^2 log(2+H)/log X ].
```

In particular, if `H=X^(1/4-epsilon)` for any fixed `0<epsilon<1/4`, only `O_c(X^(1-2epsilon))` pairs occur in this corridor. The identical assertion for a prime-power factor of any depth follows automatically. It implies that a density-one set of factorial indices is free of these exterior-prime owners within `|n-(p-1)/d|<=n^(1/4-epsilon)`, with p in either indicated residue class. This is a new restricted corridor; it leaves arbitrary polynomial-size primes and all other prime/row ratios untreated.

## 1. The two classical Jacobi-sum congruences

We give a self-contained derivation. Write `chi(0)=0` and choose a character chi of exact order d on the nonzero residues modulo p. For such a nontrivial character psi, define

```
G(psi) = sum_x psi(x) exp(2 pi i x/p).
J(psi,phi) = sum_x psi(x) phi(1-x).
```

Orthogonality gives `|G(psi)|^2=p`: substitute x=ty in the product with its conjugate, using the inner additive sum p-1 for t=1 and -1 otherwise. If psi, phi and psi phi are nontrivial, expanding `G(psi)G(phi)` and grouping pairs by x+y gives `J(psi,phi)G(psi phi)`; the x+y=0 contribution vanishes by the nontriviality of psi phi. Thus `|J(psi,phi)|=sqrt(p)`.

Choose a primitive root g modulo p and chi(g)=zeta, a primitive d-th root of unity. Put m=(p-1)/d. The map reducing zeta to g^m is a ring homomorphism from Z[zeta] to F_p under which chi(x) reduces to x^m. In F_p, the sum of x^k is -1 for positive k divisible by p-1 and zero otherwise (all exponents below are positive).

**Third split.** Let d=3 and `J=J(chi,chi)=a+b zeta` with a,b integers. Under the specified homomorphism, J reduces to the sum of x^m(1-x)^m, which is zero since its degree is 2m<p-1. The complex conjugate reduces to the sum of x^(2m)(1-x)^(2m). Its only exponent divisible by p-1=3m is 3m, with coefficient `(-1)^m binom(2m,m)`. The prime p is odd and m is even, so `J+conj(J)=-binom(2m,m) mod p`. Put L=2a-b. Since `|J|^2=p`, we have `4p=L^2+3b^2`. In fact J is congruent to -1 modulo 3 in Z[zeta]: for x not 0 or 1, write chi(x)chi(1-x)=zeta^e, with integer e, and expand `zeta^e=1+e(zeta-1)` modulo `(zeta-1)^2`, which generates the same ideal as 3. The sum of the e's is divisible by 3 because the product of all x(1-x), x not 0 or 1, equals 1 modulo p by Wilson. There are p-2 terms, and p-2=-1 mod 3. Consequently a=-1 mod 3 and b=0 mod 3. Writing b=3M gives

```
binom(2m,m) = -L mod p,
4p = L^2 + 27M^2,
L = 1 mod 3,
|L| <= 2 sqrt(p).
```

Wilson also gives `(2m)! m! = (-1)^(m+1)=-1 mod p`; indeed the product from 2m+1 to 3m is (-1)^m m!. Hence

```
L (m!)^3 = 1 mod p.                  (1)
```

**Quarter split.** Let d=4, m=(p-1)/4 and `J=J(chi,chi^2)=a+bi`. Its reduction is the sum of x^m(1-x)^(2m), of degree 3m<p-1, hence zero. Its conjugate reduces to the sum of x^(3m)(1-x)^(2m), with the unique exponent divisible by 4m given by index m in the binomial expansion. Therefore `2a=-(-1)^m binom(2m,m) mod p`, and `a^2+b^2=p`. The Wilson reflection gives `((2m)!)^2=-1 mod p`, because 2m is even. Squaring the binomial congruence yields

```
4a^2 (m!)^4 = -1 mod p,
|a| <= sqrt(p).                     (2)
```

These are the classical congruences of Jacobi (third split) and Gauss (quarter split); see also J. B. Cosgrave and K. Dilcher, *Mod p^3 analogues of theorems of Gauss and Jacobi on binomial coefficients*, Acta Arithmetica 142 (2010), 103–118, https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf .

## 2. Exact two-sided third split

Assume p>c, p congruent to 1 modulo 3, and the offsets below keep all row indices between 1 and p-1. For h>=0 put

```
A_h = product_{j=1}^h (3j-1),         A_0=1.
B_h = product_{j=0}^{h-1} (-3j-1),    B_0=1.
```

Both are coprime to 3. Since m=-1/3 modulo p, if n=m+h and n!=-c modulo p, then m!=-c 3^h/A_h modulo p. Thus (1) implies

```
E_+(h,L) = L c^3 3^(3h) + A_h^3 = 0 mod p.             (3)
```

If n=m-h and n!=-c modulo p, then m!=-c B_h/3^h, hence

```
E_-(h,L) = L c^3 B_h^3 + 3^(3h) = 0 mod p.            (4)
```

The products are invertible modulo p under the stated row conditions since they equal powers of 3 times genuine factorial ratios.

For h=0 both sides give L c^3+1. The integer cannot vanish when c>0: equality forces c=1,L=-1, contradicting L=1 mod 3. For h>=1, E_+ cannot vanish since its first term is divisible by 3 while A_h is a unit modulo 3. If E_- vanishes, its 3-adic valuations imply h=v_3(c), since L=1 mod 3 and B_h is a unit. Write c=3^h c_0 with positive integer c_0 coprime to 3. Then equality is `L c_0^3 B_h^3=-1`, forcing c_0=1 and |B_h|=1. For h>=1 the latter is possible only at h=1, with B_1=-1. Thus the sole zero is c=3,h=1,L=1. In this case p satisfies 4p=1+27M², and the number of candidate primes p<=X is O(sqrt(X)), by simply counting integers |M|<=2 sqrt(X/27).

The exact effective exclusions are as follows. For the plus flank (including h=0), require

```
2 sqrt(p) c^3 3^(3h) + A_h^3 < p.
```

Then (3) must vanish as an integer, which has just been ruled out. For the minus flank, require

```
2 sqrt(p) c^3 |B_h|^3 + 3^(3h) < p.
```

Then (4) must vanish as an integer, forcing only the stated exception. These strict inequalities hold for all sufficiently large p uniformly in the logarithmic ranges of the statement: for k>=1, `|A_k|,|B_k| <= (3k)^k`, and for all 1<=k<=K log p/log log p, `log (3k)^k <= (K+o(1)) log p`. Meanwhile `3^(3k)=p^o(1)` uniformly. The bounds for the plus flank have exponents at most 1/2+o(1) and 1-3epsilon+o(1); the minus flank at most 1-3epsilon+o(1) and o(1). The finitely small h=0 case is immediate. Every cutoff is effective by the displayed exact inequalities.

## 3. Polynomial-width counting for both split types

For d=3, fix p-range [X,2X], `0<=H<=X/10` and an integer h with `0<=h<=H`; pair the plus/minus cases. For all p in the range and sufficiently large X, the row m+-h is between 1 and p-1 (the finitely small cases are covered by the implied constant). There are O(sqrt(X)) possible integers L because |L|<=2 sqrt(2X). Each nonzero E from (3) or (4), for fixed h,L, has

```
log |E| <= C_c [ log X + h log(2+h) ].
```

This follows from the triangle inequality and the product bounds above; when |E|=1 there are simply no prime divisors. The number of distinct primes p in [X,2X] dividing a nonzero integer E is at most `log|E|/log X`, since their product divides |E|. For each such p and fixed h and flank, n is uniquely determined. Summing over L and h gives

```
<<_c sqrt(X) [ H+1 + H^2 log(2+H)/log X ].
```

The exact zero case contributes O(sqrt(X)) independently of H, as proved in §2. Including L values which do not arise from actual Jacobi sums only enlarges the upper bound; the exact-zero treatment used L=1 mod 3.

For d=4, define `A_h=product_{j=1}^h(4j-1)` and `B_h=product_{j=0}^{h-1}(-4j-1)`, with empty products 1. Since m=-1/4 modulo p, the factorial ratio as above gives `m!=-c U/V mod p`, with

```
(U,V)=(4^h,A_h) for n=m+h,
(U,V)=(B_h,4^h) for n=m-h.
```

By (2),

```
E_4(h,a)=4a^2 c^4 U^4+V^4 = 0 mod p.
```

This integer is strictly positive, and it has the same logarithmic bound, now using `|A_h|,|B_h| <= (4h)^h`. There are O(sqrt(X)) possible a. The same prime-divisor count and summation over h complete the quarter split estimate.

For fixed 0<epsilon<1/4, put H=X^(1/4-epsilon), and enlarge constants to cover bounded X. Then the displayed upper bound is O_c(X^(1-2epsilon)); the first term has exponent 3/4-epsilon <= 1-2epsilon. For the density conclusion in row n, look in dyadic prime intervals. If |n-m|<=n^(1/4-epsilon), then for all large n we have p=d n+O_d(n^(1/4-epsilon)), in particular p and n are comparable and the dyadic offset bound can be enlarged by an absolute constant. Summing the geometric power bound over dyadic prime intervals p<=C_d Y for rows n<=Y gives O_c(Y^(1-2epsilon)) exceptional rows. Fixed epsilon dependence is allowed in the constants. This exclusion includes every actual square witness in the two corridors, not merely pairs of owners.

## 4. Sixth split and complementary reflected corridors

The polynomial-width count of the statement extends to each `d in {3,4,6}` and each `rho in {1,d-1}`: replace the center m by `rho m` in the definition of the pair count, still requiring p=1 mod d. All six corridor counts obey the same bound, with constants depending on c and (for the power-bound specialization) epsilon. This section also establishes the analogous first-split count for a **fixed nonzero rational** target, with finitely many exceptional primes dividing its numerator or denominator omitted.

### 4.1. A sixth-split identity with only one bounded trace parameter

Suppose p=1 mod 6, put `u=(p-1)/6`, and let chi have order 6. Use the reduction homomorphism Z[zeta_6] -> F_p with zeta_6 -> g^u and chi(x) -> x^u, as in §1. The ring Z[zeta_6] equals the Eisenstein ring Z[zeta_3], and chi² is the cubic character from §1 with m=2u. Let

```
J_3 = J(chi²,chi²),
J_6 = J(chi,chi³).
```

Both have complex absolute value sqrt(p) by the Gauss-sum argument (chi, chi³, chi⁴, chi² all nontrivial), and both reduce to zero: their reduced polynomials x^(2u)(1-x)^(2u) and x^u(1-x)^(3u) have degree 4u<6u. Both therefore generate the kernel of the chosen reduction homomorphism. Indeed multiplication by either J on the rank-two integer lattice Z[zeta_3] has determinant `Norm(J)=p`, hence its principal ideal has additive index p; the reduction kernel has index p as the map is surjective. Consequently J_6/J_3 is a unit of this ring. Every unit of the Eisenstein ring has norm 1 and is a sixth root of unity (solve `a²-ab+b²=1` for integers a,b). It follows that `J_6^6=J_3^6`, and also the sixth powers of their complex conjugates are equal.

The conjugate of J_6 reduces to the sum of `x^(5u)(1-x)^(3u)`. The only exponent divisible by p-1=6u is 6u, with coefficient `(-1)^u binom(3u,u)`. Therefore `conj(J_6)=-(-1)^u binom(3u,u) mod p`; and because J_3 reduces to zero, its conjugate reduces to the trace L of §1. Taking sixth powers yields

```
binom(3u,u)^6 = L^6 mod p.
```

This identification only claims equality of the sixth powers, not equality of the traces themselves. From (1) at m=2u, we have `L ((2u)!)^3=1 mod p`, whereas Wilson reflection gives `((3u)!)^2=(-1)^(3u+1)=(-1)^(u+1) mod p`. Expanding the sixth power of the binomial and substituting both identities gives

```
L^4 (u!)^6 = (-1)^(u+1) mod p.                       (5)
```

Only the single integer L, with `|L|<=2 sqrt(p)` and `L=1 mod 3`, is needed.

### 4.2. Fixed rational targets and the uniform bound

Take `r/s` a nonzero fixed rational in lowest terms, with signed numerator r and positive denominator s, and suppose p does not divide rs. The target now is `n!=-r/s mod p`. For any d in {3,4,6}, put m=(p-1)/d and use

```
A_h = product_{j=1}^h (dj-1),
B_h = product_{j=0}^{h-1} (-dj-1),
(U,V)=(d^h,A_h) for n=m+h,
(U,V)=(B_h,d^h) for n=m-h.
```

Again h>=0, empty products are 1, and m!=-rU/(sV) mod p. The range H<=X/10, p in [X,2X], keeps the factorial indices between 1 and p-1 for all sufficiently large X, because the smallest central fraction considered is m=(p-1)/6. Clearing denominators in (1), (2), and (5), respectively, gives the three integers divisible by p:

```
d=3: E_3=L r^3 U^3+s^3 V^3,
d=4: E_4=4a^2 r^4 U^4+s^4 V^4,
d=6: E_6=L^4 r^6 U^6-delta s^6 V^6,     delta=(-1)^(m+1).
```

Here a is as in §1, L as in §1 for both d=3 and d=6, and delta can be treated as a free sign when counting. The logarithm of each nonzero absolute value is at most `C_{r,s}[log X+h log(2+h)]` by the same product estimates as in §3. The trace choices number O(sqrt(X)) in each case. Hence the nonzero integer cases obey exactly the bound of §3.

For completeness, zero integers in the rational cases cannot create a growing-offset loss. For d=4, E_4>0. For d=3, `L=1 mod 3` guarantees v_3(L)=0 and A_h,B_h are coprime to 3; for d=6 the same properties hold. Integer equality E_3=0 or E_6=0 implies equality of the 3-adic valuations of its two terms. On the plus flank this forces `h=v_3(s)-v_3(r)`; on the minus flank it forces `h=v_3(r)-v_3(s)`. Thus only finitely many fixed offsets h (at most one per flank) are possible, depending on r,s alone. For each such h the equation E_3=0 determines L, while E_6=0 determines at most two integer values of L (and is impossible when delta=-1). In every remaining case `4p=L²+27M²` with fixed L, so the number of primes p<=2X is O(sqrt(X)) by counting M. These finite zero cases are absorbed in the same bound.

### 4.3. Reflection

For n near (d-1)m, let `n'=p-1-n`, which lies near m with the opposite offset. The Wilson identity is

```
n! n'! = (-1)^(n+1) mod p.
```

Hence if n!=-c modulo p for fixed positive integer c and p>c, then

```
n'! = (-1)^n/c = -r/s mod p,
r=(-1)^(n+1),  s=c.
```

These are just the two fixed reduced rational targets already handled in §4.2. For each p, reflection is one-to-one on n. Summing the two rational-target counts proves the claimed reflected-corridor bound without any loss in the exponent. The dyadic argument of §3 shows that the corresponding density-one conclusion holds simultaneously for all six corridors and every fixed epsilon in (0,1/4).

## 5. Finite arithmetic checks

A direct modular arithmetic check enumerated primes through 10009. There were 612 primes p=1 mod 3 (equivalently p=1 mod 6) and 610 primes p=1 mod 4. The cubic trace and representation identity and the quartic squared trace and representation were checked at every respective prime; the sixth-split binomial and factorial identities were also checked at all 612 primes. For each corridor, all rows `1<=n<p` within 20 positions of its center and with `n!=-c mod p`, `1<=c<=20`, were subjected to the integer congruence of §2, §3 or §4. The hit counts were:

| Center | Target hits | Congruence failures |
|---|---:|---:|
| (p-1)/3 | 431 | 0 |
| 2(p-1)/3 | 393 | 0 |
| (p-1)/4 | 392 | 0 |
| 3(p-1)/4 | 412 | 0 |
| (p-1)/6 | 392 | 0 |
| 5(p-1)/6 | 409 | 0 |

The exact-zero third-split exception c=3, n=(p-1)/3-1, L=1 occurs at p=3571 and p=4219 in this range, so it is a genuine possibility at ordinary-prime depth. These finite checks are illustrations, not part of the proof and not squarefree-infinitude certificates.
