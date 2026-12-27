# Elementary uniform cyclotomic compression and growing rational-split factorial corridors

This strengthens and simplifies the generator-compression step of
[factorial-actual-cyclotomic-rational-splits.md](factorial-actual-cyclotomic-rational-splits.md).
A coefficient-grid pigeonhole argument replaces class representatives
and Dirichlet-unit balancing. The single combined residual algebraic constant is
counted directly rather than bounding its individual factors.

## Theorem

Fix a nonzero rational target c=r/s in lowest terms (r signed,
s positive). There is a constant C_c>0 such that for every
d>=3, D=phi(d), and 1<=k<d with k not equal to d/2, whenever

```
X >= exp(C_c D log(2d)),    0<=H<=X/(4d),
```

the number of pairs (p,n) satisfying

```
X<=p<=2X, p prime, p=1 mod d, p not dividing rs,
1<=n<p, |n-k(p-1)/d|<=H, n! = -r/s mod p
```

is at most

```
exp(C_c D log(2d)) X^(1-1/D)
    [H+1+H² log(2+H)/log X].                         (A)
```

Consequently there is a constant eta_c>0 such that a density-one
set of factorial indices is free of all prime factors of s n!+r
in the entire growing menu

```
d>=3,    phi(d)^2 log(2d) <= eta_c^2 log p,
1<=k<d,    k not equal to d/2,    p=1 mod d,
|n-k(p-1)/d|<=p^(1/(4 phi(d))),    p>n.
```

In particular some fixed positive multiple of sqrt(log p / log log p)
is an admissible denominator cutoff, and the explicit smaller menu
d<=sqrt(log p)/log log p is covered for all sufficiently large p. The finitely
many primes or indices for which the displayed logarithms are
not positive may be discarded. The prime divisibility statement
automatically includes actual prime-square witnesses. It still
only covers the specified congruences and rational split
corridors, not arbitrary singleton owners and not a solution
of Erdos #1102.

## 1. A small generator without a class-group choice

Let K=Q(zeta_d), O_K=Z[zeta_d], and let P be a prime ideal above
p=1 mod d corresponding to the reduction zeta_d -> g^((p-1)/d)
for a primitive root g modulo p. As in the fixed-d proof,
K has degree D, and the principal ideal factors of the Jacobi
sums J_j, j=2,...,d-1, are exactly

```
(J_j)=product_{t in S_j} sigma_t^(-1)(P),
S_j={t in (Z/dZ)^*: (jt mod d)<t},     |S_j|=D/2,
1 not in S_j.
```

All conjugates of J_j have absolute value sqrt(p).
Here sigma_t(zeta_d)=zeta_d^t; the least positive residue jt mod d
is used. These identities are derived in §1 of the linked proof
by finite-field power sums and the Gauss-sum norm.

Take M=ceil(p^(1/D)). The integer coefficient box
{0,...,M}^D has cardinality (M+1)^D>p, whereas O_K/P has only
p elements. Two different vectors thus have the same residue
when evaluated in the integral power basis; their difference
gives a nonzero pi in P with

```
pi=sum_{i=0}^{D-1} a_i zeta_d^i,   a_i in Z,   |a_i|<=M.
                                                               (1)
```

The element is nonzero because this is a basis. Define the
integral ideal A by `(pi)=P A`. It is integral since (pi) is
contained in P. Every conjugate satisfies

```
|sigma_t(pi)| <= D M <= 2D p^(1/D),
N(A)=|Norm(pi)|/p <= (2D)^D.                          (2)
```

Also |Norm(pi)|>=p, so bounding the product of the other D-1
conjugates by the upper bound of (2) yields

```
|sigma_t(pi)| >= (2D)^(-(D-1)) p^(1/D).
```

Define the real logs

```
x_t=log |sigma_t(pi)| - (1/D) log(p N(A)).
```

By these inequalities, every x_t has absolute value at most
C D log(2D), with an absolute constant. We will not need to
translate these logs by units or choose a class representative.

The number of possible A in (2) is exp(O(D log(2D))), uniformly.
For completeness, in any degree-D number field, the number of
integral ideals of norm a given integer u is bounded by the
D-fold divisor function `tau_D(u)`: at a rational prime q,
there are at most D prime ideals above q, with positive residue
degrees f_i, and a choice of ideal exponents e_i with
sum f_i e_i=v_q(u) injects into a D-part weak composition of
that valuation, by taking f_i e_i and padding zeros. Factoring
over the rational primes proves the divisor-function bound.
The number of ordered D-tuples of positive integers with
product at most Y is at most Y(1+log Y)^(D-1), by choosing
the first D-1 entries and bounding the last-entry count by
Y divided by their product. At Y=(2D)^D this is
exp(O(D log(2D))). It bounds the number of ideals A and
requires no estimate for the class number.

## 2. Counting the combined residual constant

For each j use

```
C_j=J_j / product_{t in S_j} sigma_t^(-1)(pi).
```

Its exact fractional ideal, fixed once A is given, is

```
(C_j)=product_{t in S_j} sigma_t^(-1)(A)^(-1).
```

Put q=N(A)^(D/2). This is a positive integer, and q C_j is
integral: N(A) O_K is contained in A because O_K/A is an
additive group of order N(A); hence N(A) A^(-1) is contained
in O_K, and the conjugate ideal products give the assertion.
The inverse C_j^(-1) is itself integral since its ideal is a
product of integral ideals. We have the exact logarithmic
formula, for every embedding sigma_v,

```
log |sigma_v(C_j)| = -(1/2) log N(A)
                    -sum_{t in S_j} x_(v t^(-1)).
                                                               (3)
```

In particular both C_j and its inverse have all conjugate
absolute values at most exp(O(D² log(2D))); also
q<=exp(O(D² log(2D))).

For fixed d,k, the factorial identity of §3 of the linked fixed-d
proof has exponents e_j=d 1_(j<=k)-k, so sum |e_j|<=d², and
introduces the combined constant C_* equal to a sign times
product C_j^(e_j). For fixed A, its principal fractional ideal
is fixed, and (3) gives

```
log |sigma_v(C_*)|=-(1/2)log N(A) sum_j e_j
                 -sum_j e_j sum_{t in S_j} x_(v t^(-1)).
```

Partition the box of log vectors x of radius C D log(2D) in
R^D into boxes of side length `delta=log 2/(4D d²)`. There are
at most `(C' D² d² log(2D))^D=exp(O(D log(2d)))` such boxes.

If two combined constants arise from log vectors in the same box
and the same A, then their ratio u is a unit of O_K (their
principal fractional ideals are the same). The logarithmic
formula shows that

```
max_v |log |sigma_v(u)|| < (D/2) d² delta < (log 2)/2.
```

In the cyclotomic field, complex conjugation commutes with
every embedding. The algebraic integer u conjugate(u)-1
has at every embedding absolute value
`||sigma_v(u)|²-1|<1`. If nonzero, its absolute integer norm
would be a positive integer less than 1, impossible. Thus
u conjugate(u)=1. All its conjugates have absolute value 1,
and u is a root of unity: all powers u^j are integral and
have bounded conjugates, so their integral coefficient vectors
in the fixed power basis form a bounded finite set; two powers
coincide.

The roots of unity in K form a finite cyclic group (finiteness
also follows by this bounded coefficient argument and a finite
subgroup of the circle is cyclic). Its order w satisfies
phi(w)<=D and hence w<=2D². The latter inequality follows
from `phi(w)^2/w>=1/2`: check prime powers using
phi(l^a)=l^(a-1)(l-1); the only factor less than 1 is l=2,a=1,
giving 1/2, and multiply.

Within a fixed log-vector box and fixed A, choose any one
realized C_* as reference. Every other differs by one of at
most 2D² roots of unity. Combining the count of boxes and the
count of A in §1, the total number of possible pairs (A,C_*)
for fixed d,k (allowing every p and every P, and all generator
choices satisfying (1)) is bounded by

```
exp(O(D log(2d))).                                    (4)
```

Counting the single combined constant instead of independent
choices for every C_j avoids extraneous dependence on the
number of factorial relations.

## 3. One eliminated coefficient and uniform integral equations

The fixed-d proof gives, with `m=(p-1)/d` and
`F_k=(km)!`,

```
F_k^d = kappa^k product_{j=2}^{d-1} B_j^(e_j) mod p,
B_j=binom(jm,m),   kappa=(-1)^(m+1),
e_j=d 1_{j<=k}-k,  sum e_j=2k-d.
```

Its congruence `B_j=kappa J_j mod P` and the definition of
C_j allow the substitution of the generator (1). Since
pi=0 mod P, for each t not equal to 1 we have

```
sigma_t^(-1)(pi) = sigma_t^(-1)(pi)-pi mod P
                = L_t(a') mod P,
a'=(a_1,...,a_(D-1)),
L_t(y)=sum_{i=1}^{D-1} y_i(zeta_d^(t^(-1)i)-zeta_d^i).
```

Thus the coefficient a_0 is eliminated. Every L_t is a nonzero
homogeneous linear polynomial with integral coefficients of
absolute value at most 2 at every embedding. At actual a'
the residues are nonzero modulo P: the prime factors of
sigma_t^(-1)(pi) are sigma_t^(-1)(P) and those of
sigma_t^(-1)(A), with the first prime different from P and the
others not over p for p>N(A). We may assume p>N(A), p>d, and
p does not divide rs by increasing the absolute constant in
`X>=exp(C_c D log(2d))`, using (2). Then all C_j and their
inverses are also units modulo P, since their fractional ideals
are supported on primes dividing conjugates of A.

Let

```
P_+(y)=product_{j:e_j>0} product_{t in S_j} L_t(y)^(e_j),
P_-(y)=product_{j:e_j<0} product_{t in S_j} L_t(y)^(-e_j).
```

Nonzero homogeneous polynomials P_+,P_- have degrees at most
`(D/2) sum |e_j|<=d³`, and their difference of degrees is
(D/2)(2k-d), nonzero by the hypothesis on k.

Let C_* be the sign times the product of C_j^(e_j) appearing
in the congruence after the substitution. The choices of C_*
together with A are bounded by exp(O(D log(2d))) by (4),
which already includes any sign ambiguity. For each such choice use the
positive rational integer

```
b=q^(sum_{j:e_j>0} e_j).
```

Then b C_* is integral since q C_j and C_j^(-1) are integral.
All prime factors of b divide N(A), so p does not divide b.
The log absolute values proved in §2 and sum |e_j|<=d²
show that

```
log b <= C d⁴ log(2d),
|sigma(b C_*)| <= exp(C d⁴ log(2d))
```

for every embedding. It is important that these possibly large
integer denominators only have prime factors bounded by N(A);
X need not exceed b itself.

For each actual offset h>=0, define the products as in the
fixed-d proof:

```
A_h=product_{j=1}^h(dj-k),  B_h=product_{j=0}^{h-1}(-dj-k),
(U,V)=(d^h,A_h) for n=km+h,
(U,V)=(B_h,d^h) for n=km-h.
```

The target n!=-r/s modulo p gives F_k=-rU/(sV) modulo p.
These are legitimate ratios because all factorial indices
lie in [1,p-1] (the range H<=X/(4d) ensures this for the
central index and both flanks, after increasing C_c to absorb
the bounded cutoffs). Hence the integral polynomial

```
Q_h(y)=b (-rU)^d P_-(y) - b C_* (sV)^d P_+(y)
```

has Q_h(a')=0 modulo P. Its degree is at most d³ and it is a
nonzero polynomial over K: each scalar is nonzero and the
two nonzero homogeneous summands have different degrees.

## 4. Counting with the small parameter tuple

For p in [X,2X], take `B=ceil((2X)^(1/D))`; every coefficient
in (1) is in [-B,B]. The number of a' tuples is bounded by

```
(2B+1)^(D-1) <= exp(O(D)) X^(1-1/D).                  (5)
```

Fix h, flank, A, C_*. If Q_h(a') is not zero in K, its rational
norm is a nonzero rational integer divisible by p because
Q_h(a') belongs to P. Each conjugate of a linear form at a'
has absolute value at most 2 D B, and the product estimates
give max(|U|,|V|)<=(d(h+1))^h, interpreted as 1 at h=0.
The triangle inequality at every embedding, followed by
multiplication over the D embeddings, bounds

```
log |Norm(Q_h(a'))|
 <= C_c D [1+d⁴ log(2d)+d h log(d(h+1))
              +d³ log(2DB)+d log(2+|r|+s)]
 <= C_c d⁵ log(2d)[log X+h log(2+h)].
```

The latter inequality uses `log B<=log 2+(log(2X))/D`,
D<=d, and X>=2. Thus the number of possible p in [X,2X]
for a fixed nonzero norm tuple is at most
`C_c d⁵ log(2d)(1+h log(2+h)/log X)`. Each such p determines
only one corresponding row for a fixed h and flank.

For Q_h(a')=0 exactly, the grid-root estimate in §4 of the
fixed-d proof bounds the number of a' by
`d³(2B+1)^(D-2)` for each h, flank, A, C_*. Restoring a_0
gives at most d³(2B+1)^(D-1) full generator vectors. For
a fixed A, each nonzero pi determines at most one possible
p through p=|Norm(pi)|/N(A), so these exact-zero cases have
no larger count than the nonzero norm cases up to polynomial
factors of d.

Combine (4), (5), and the polynomial factors with the two
case bounds, and sum over the h and flank choices. The factor
poly(d) is absorbed in exp(O(D log(2d))). The h summation
gives `H+1+H² log(2+H)/log X`, proving (A) with a sufficiently
large C_c.

## 5. Uniform growing menu

Let L=log X for a dyadic prime interval [X,2X]. For the
growing menu in the theorem and all large X, we have
`D² log(2d)<=2 eta_c² L`. The elementary inequality
`phi(d)²/d>=1/2`, proved above for any positive integer,
implies d<=2D²<=O_c(L). The aperture is at most
H=2 X^(1/(4D)), which is <=X/(4d) uniformly because D>=2
and d is at most logarithmic. Also
D log(2d)<=sqrt(2) eta_c sqrt(L log(2d))=O_c(sqrt(L log L))=o(L),
so the X threshold of (A) is satisfied throughout the menu.
Its bracket is O(X^(1/(2D))) uniformly. Thus each d,k contributes at most

```
X exp(C_c D log(2d) - L/(2D)).
```

As `D² log(2d)<=2 eta_c² L`, the positive logarithmic term
is at most `2 C_c eta_c² L/D`. Choose eta_c>0 small enough
that 2 C_c eta_c²<=1/4. The resulting count is at most
`X exp(-L/(4D))`. If d<=L^(1/4), then L/D>=L^(3/4).
Otherwise log(2d)>=(1/4)log L, so the menu constraint gives
`D<=sqrt(8) eta_c sqrt(L/log L)` and
`L/D>=(1/(sqrt(8)eta_c)) sqrt(L log L)`.
In both cases each count is at most
`X exp(-c_c sqrt(L log L))` for a positive constant c_c
and all sufficiently large X. There are O_c(L²) pairs d,k
in the menu, and summing them gives the same bound after
decreasing c_c.

For any such pair with row n<=Y, the central fraction is
at least (p-1)/d and the aperture is at most p^(1/8),
so n>=p/(2d) for all sufficiently large p uniformly in
the menu. Since d<=2D²=O_c(log p), we have p<=C_c Y log p,
hence p<=C'_c Y log Y for large Y (first p<=Y² by monotonicity
of p/log p, then substitute log p<=2 log Y).
Primes p<=sqrt(Y) produce only rows n<p<=sqrt(Y). For larger
p up to C'_c Y log Y, summing the dyadic bound uses a
saving at least exp(-c'_c sqrt(log Y log log Y)) throughout.
The result is

```
O_c(sqrt(Y)+Y log Y exp(-c'_c sqrt(log Y log log Y))) = o(Y).
```

The simpler sufficient denominator cutoff
`d<=eta'_c sqrt(log p/log log p)` for sufficiently small
eta'_c follows from D<=d and log(2d)<=log log p for all large
p. The explicit smaller cutoff sqrt(log p)/log log p is also
covered for every sufficiently large p. Every actual square
factor in the entire menu is excluded on the same density-one
set, because the proof counted all prime divisors without
imposing any higher-depth condition.
