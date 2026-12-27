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
