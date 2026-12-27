# General fixed-rational split corridors for exterior factors of shifted factorials

This extends the specialized cubic, quartic and sixth-split count in
[factorial-actual-rational-split-jacobi.md](factorial-actual-rational-split-jacobi.md)
to every fixed rational fraction with the matching prime congruence. The use
of balanced cyclotomic prime-ideal generators avoids counting a full-dimensional
collection of Jacobi-sum coordinates.

## Theorem

Fix integers d>=3 and 1<=k<d with k not equal to d/2, and a nonzero fixed
rational c=r/s in lowest terms, r signed and s positive. Write D=phi(d).
For X>=2, H>=0, H<=X/(4d), count pairs of a prime p and an
integer n such that

```
X <= p <= 2X,     p = 1 mod d,
m = (p-1)/d,      |n-km| <= H,     1 <= n < p,
p does not divide rs,             n! = -r/s mod p.
```

Then the number of pairs is at most

```
C_(d,k,r,s) X^(1-1/D) [H+1 + H^2 log(2+H)/log X].
```

Thus for any fixed 0<epsilon<1/(2D), the width
`H=X^(1/(2D)-epsilon)` gives O_(d,k,r,s,epsilon)(X^(1-2epsilon))
pairs. By a dyadic decomposition, a density-one set of n is free of
these ordinary-prime factors, and hence of these prime-power factors,
in the corridor

```
p = 1 mod d,     |n-k(p-1)/d| <= n^(1/(2D)-epsilon).
```

The term 'prime factor' here includes every prime dividing the shifted numerator, regardless of its multiplicity; there is no Wieferich or other prime-type restriction beyond the displayed congruence.

This last assertion assumes n!+c is interpreted as the rational shift
or, equivalently, the numerator s n!+r, after discarding the finitely
many primes dividing rs. For positive integer c and square factors it
is exactly an exclusion for actual exterior square witnesses. This is
a restricted fixed-rational corridor result, not an exclusion of
arbitrary prime heights or arbitrary ratios and not a solution of
Erdos #1102.

## 1. Binomial Jacobi sums and their exact prime-ideal factors

Put K=Q(zeta), where zeta is a primitive d-th root of unity, and
O_K=Z[zeta]. Its degree is D, and its embeddings are indexed by t in
(Z/dZ)^*, with sigma_t(zeta)=zeta^t. Its ring of integers has
integral basis 1,zeta,...,zeta^(D-1).

Take p=1 mod d and a primitive root g modulo p, and set m=(p-1)/d.
Let chi be the character of order d with chi(g)=zeta, extended by
chi(0)=0. Let P be the kernel of the homomorphism O_K -> F_p sending
zeta to g^m. The d-th cyclotomic polynomial splits modulo p into
distinct linear factors, so p splits completely in K; its D prime
ideals are P_t=sigma_t^(-1) P.

For j=2,...,d-1 let

```
J_j = sum_{x in F_p} chi(x)^(-1) chi(1-x)^j,
B_j = binom(jm,m),
kappa = (-1)^(m+1).
```

Here chi^(-1) denotes the inverse character, extended by 0 at 0
(not a multiplicative reciprocal at zero). Both characters and their
product chi^(j-1) are nontrivial. The usual Gauss-sum identity and
orthogonality, as derived in §1 of the linked specialized note, show
that every complex embedding of J_j has absolute value sqrt(p);
hence |Norm_(K/Q)(J_j)|=p^(D/2).

Reduction at P of J_j gives the sum of
`x^((d-1)m)(1-x)^(jm)`. The exponent range is contained in
[1,2(p-1)) and contains precisely one multiple of p-1, at index
m in the second factor. The finite-field power sum is -1 at that
exponent and zero at the others. Thus

```
J_j = kappa B_j mod P.                            (1)
```

More generally, reduction at P of sigma_t(J_j), where 1<=t<d is
coprime to d, has exponents `(d-t)m` and `((jt mod d))m`.
Write s_j(t) for the least positive residue jt mod d; it is nonzero
and is not t because j is between 2 and d-1. The reduced sum is
zero exactly when s_j(t)<t: in that case its entire degree is below
p-1; otherwise there is precisely one exponent p-1 and the
corresponding binomial coefficient binom(s_j(t)m,tm) is nonzero
in F_p since both arguments are below p. In the latter case the sum
is nonzero. Therefore

```
S_j = { t in (Z/dZ)^* : s_j(t)<t },
(J_j) = product_{t in S_j} P_t.                  (2)
```

To justify the exact equality of ideals in (2), observe that t and
d-t give opposite strict inequalities, so |S_j|=D/2. All D/2 indicated
prime ideals divide (J_j), each with norm p, and the full absolute
norm of J_j is exactly p^(D/2). Thus each of them occurs with
valuation exactly one and no other prime ideal occurs. In particular
1 not in S_j.

## 2. Uniformly bounded generators and finite residual constants

Use the finiteness of the ideal class group of the fixed number field
K to choose a finite list of fixed nonzero integral ideals A such that
for every prime ideal P some ideal A on the list makes P A principal
(the classes of the A's are representatives of all inverse classes).
Let `(pi)=P A` for that choice. The generator pi belongs to O_K.

We may choose pi with every complex embedding bounded above and below
by positive constants depending only on K and the chosen finite list,
times p^(1/D). Indeed the absolute norm of pi is p N(A), and the
logarithms of absolute values of units form a full lattice in the
zero-sum hyperplane of the D/2 complex embeddings (choose one from
each conjugate pair), by Dirichlet's unit theorem. Subtract the mean
logarithm of the absolute values of any generator and translate its
log vector into a fixed bounded fundamental parallelepiped. Exponentiating
gives both asserted bounds. Since the list of A is finite, its norms
are absorbed in the constants. In the integral power basis write

```
pi = a_0 + a_1 zeta + ... + a_(D-1) zeta^(D-1),
a_i in Z,          |a_i| <= C_d p^(1/D).            (3)
```

This follows by applying the fixed inverse linear change of basis from
the D conjugate values to the D coefficients. The constants are uniform
in p, the prime ideal, and the primitive root defining P.

For every j put

```
C_j = J_j / product_{t in S_j} sigma_t^(-1)(pi).
```

Equation (2) gives the exact fractional ideal

```
(C_j) = product_{t in S_j} sigma_t^(-1)(A)^(-1),
```

so all C_j for a fixed A lie in a fixed fractional ideal. Moreover every
embedding of the denominator has absolute value bounded above and below
by positive fixed multiples of `p^((D/2)/D)=sqrt(p)`, by the balancing.
Every embedding of J_j has absolute value sqrt(p). It follows that
every embedding of C_j is bounded independently of p. A fixed
fractional ideal is an integer lattice of rank D in the archimedean
embedding space; a bounded set contains only finitely many lattice
points. Thus, as A is chosen from a finite list, all C_j lie in finite
sets of nonzero algebraic constants depending on d alone.

We henceforth discard the finitely many primes dividing denominators
or norms of these constants or the norms of the fixed integral ideals.
This costs only a fixed number of (p,n) pairs under the stated range
constraints, absorbable in the constant of the theorem.

The key compression modulo P is the substitution

```
sigma_t^(-1)(pi) = sigma_t^(-1)(pi) - pi mod P
                = L_t(a_1,...,a_(D-1)) mod P,
L_t(y) = sum_{i=1}^{D-1} y_i (zeta^(t^(-1)i)-zeta^i).
```

Here the first equality is modulo P, and the second displayed
expression for the difference is exact. Since t not equal to 1 for
t in S_j, each L_t is a nonzero homogeneous linear polynomial over K
(its coefficient of y_1 is nonzero). These linear values are units
modulo P at the actual parameter vector, because sigma_t^(-1)(pi)
generates P_t times a fixed ideal coprime to P and P_t is distinct
from P. We have eliminated the entire coefficient a_0 without
introducing another large parameter. Consequently (1) becomes

```
B_j = kappa C_j product_{t in S_j} L_t(a_1,...,a_(D-1)) mod P.    (4)
```

## 3. A nontrivial homogeneous equation for the actual offset

Let F_i=(im)! for i=1,...,d-1, so F_i=F_1^i product_{j=2}^i B_j.
The reflection identity F_(d-1) F_1=kappa mod p follows from Wilson,
since the top m factors in (p-1)! are congruent to (-1)^m m!.
Therefore

```
F_1^d product_{j=2}^{d-1} B_j = kappa mod p,
F_k^d = kappa^k product_{j=2}^{d-1} B_j^(e_j) mod p,
e_j = d 1_{j<=k} - k.
```

All negative powers here are valid because all factorials and
binomial coefficients are units modulo p. In particular

```
sum_{j=2}^{d-1} e_j = 2k-d.                          (5)
```

Substitute (4) and combine the finite constants and sign factor
into a nonzero constant C. Thus C belongs to a finite set depending
on d,k. Write

```
P_+(y)=product_{j:e_j>0} product_{t in S_j} L_t(y)^(e_j),
P_-(y)=product_{j:e_j<0} product_{t in S_j} L_t(y)^(-e_j).
```

Both are nonzero homogeneous polynomials over K, with integral
coefficients; an empty product is 1. Their degrees are fixed, and
by |S_j|=D/2 and (5),

```
deg(P_+)-deg(P_-) = (D/2)(2k-d) not equal to 0.       (6)
```

We obtain `F_k^d P_-(a')=C P_+(a') mod P` with
`a'=(a_1,...,a_(D-1))`.

Now suppose n=km+h or n=km-h for a nonnegative integer h with
h<=H. Put

```
A_h = product_{j=1}^h (dj-k),
B_h = product_{j=0}^{h-1} (-dj-k),
(U,V)=(d^h,A_h) for n=km+h,
(U,V)=(B_h,d^h) for n=km-h.
```

(The first appearance of B_h in this display is an offset product,
distinct from the binomial notation B_j used above.) Empty
products are 1. Since km=-k/d mod p, the assumed factorial residue
gives `F_k=-rU/(sV) mod p`. All denominators and products are
units modulo p: the ratios represent actual factorials at indices
from 1 to p-1, and p does not divide d rs after discarding bounded
p. The bound H<=X/(4d) guarantees km+-h is in this index range for
all sufficiently large X.

Choose a fixed positive integer b=b_C so bC belongs to O_K,
and discard primes dividing b as well. At the actual parameter
vector a', the following integral polynomial vanishes modulo P:

```
Q_h(y) = b (-rU)^d P_-(y) - b C (sV)^d P_+(y).       (7)
```

The coefficients depend on h, its flank, C, and d,k,r,s but not
otherwise on p. This polynomial is nonzero as a polynomial over K,
regardless of h or C, since the two scalar factors are nonzero and
the two nonzero homogeneous polynomials have different degrees by
(6). Its degree is bounded by a constant depending only on d,k.

## 4. Counting nonzero and exact-zero norm values

For p in [X,2X], all D coefficients a_i are in an integer box
`[-B,B]` where B=ceil(C'_d X^(1/D)) by (3).

First suppose Q_h(a') is nonzero. Equation (7) gives
Q_h(a') in P, hence p divides the nonzero rational integer
`Norm_(K/Q)(Q_h(a'))`. Since the linear polynomial values in
every embedding have magnitude O_d(B), all degrees are fixed, and
`|U|,|V|<= (d(h+1))^h` (with empty products 1), the absolute norm
satisfies

```
log |Norm(Q_h(a'))| <= C_(d,k,r,s) [log X+h log(2+h)].
```

Every nonzero integer on the right of the norm divisibility has
at most its log absolute value divided by log X distinct prime
divisors in [X,2X]. Thus for fixed h, flank, finite constant C and
tuple a' there are at most

```
O_(d,k,r,s)(1+h log(2+h)/log X)
```

possible p. Each such prime yields just one n for the fixed
offset and flank. The number of a' tuples is
O_d(B^(D-1))=O_d(X^(1-1/D)).

It remains essential to handle Q_h(a')=0 as an exact equality of
algebraic integers, rather than counting prime divisors of zero.
A nonzero polynomial of total degree R in N variables over a field
has at most R M^(N-1) zeros on a Cartesian grid of M elements in
each variable. This follows by induction: view the polynomial as a
polynomial in the last variable of degree l with nonzero leading
coefficient in the other variables of degree at most R-l, apply the
induction bound to that coefficient and the univariate root bound
to the remaining fibers. Here N=D-1>=1 and R is fixed. Consequently
for each h, flank and finite constant C there are
O_(d,k)(B^(D-2)) such tuples a'. For each, restoring the missing
integer a_0 permits O_d(B) full generators pi in (3). Each nonzero
pi determines at most one possible p for each choice of the finite
ideal A, by `|Norm(pi)|=p N(A)`. There are only finitely many A,
so these exact-zero cases give O_(d,k)(B^(D-1)) possible primes as
well. This is a count of possible p, not an assertion that zero
norm values cannot occur.

Finally sum the two bounds over the finitely many constants and
h=0,...,floor(H) on both flanks. The sum of h log(2+h) is
O(H^2 log(2+H)), with h=0 handled separately. This proves the
stated bound

```
<<_(d,k,r,s) X^(1-1/D)[H+1+H² log(2+H)/log X].
```

For H=X^(1/(2D)-epsilon) it is O(X^(1-2epsilon)), since the
first term with H has exponent 1-1/(2D)-epsilon and
epsilon<1/(2D). Constant multiples of H have the same estimate.
In the claimed density-one corridor, n is comparable to p
for all large n, since k/d is fixed and positive. Dyadic prime
intervals therefore have offset widths bounded by comparable
constant multiples of X^(1/(2D)-epsilon); summing the geometric
power bound over p up to a fixed multiple of the row cutoff gives
O(Y^(1-2epsilon)) exceptional rows n<=Y.

The proof uses only the ordinary-prime congruence of the actual
shifted factorial, so a square or higher-power witness in the
same corridor is automatically covered. No assertion is made
for a prime outside the specified congruence p=1 mod d or ratio.

## 5. Finite diagnostic

Direct modular computations enumerated primes p<=1021 and integers
3<=d<=36 with d dividing p-1 (804 prime-denominator pairs). For every
applicable j and every unit t modulo d, the finite-field character
power-sum reduction was evaluated and checked against the exact zero
criterion s_j(t)<t. The sign in (1), the cardinality D/2 of each S_j,
and the factorial power identity in §3 for every k were also checked.
There were 104481 support/power-identity checks and zero failures.
These are illustrations of the finite algebraic identities, not
part of the proof and not empirical tests of the asymptotic count.
