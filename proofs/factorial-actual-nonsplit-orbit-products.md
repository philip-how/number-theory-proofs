# Frobenius-orbit product targets in nonsplit factorial rational corridors

This extends the cyclotomic generator-compression argument of
[factorial-actual-cyclotomic-growing-splits.md](factorial-actual-cyclotomic-growing-splits.md)
to primes not necessarily 1 modulo the denominator. In that situation
the Gross--Koblitz formula encodes a **product of factorials across
the Frobenius orbit**, not an individual factorial value. The theorem
is consequently a restriction on genuine simultaneous product
targets or simultaneous owners, not on an unrestricted singleton.

## Statements

Fix d>=3, a reduced residue class a modulo d, and 1<=k<d coprime
to d. Write

```
D=phi(d),     H=<a> in (Z/dZ)^*,     f=|H|,     g=D/f,
r_t = least positive residue kt mod d  (t in H),
Delta = sum_{t in H} r_t - fd/2.
```

Assume Delta is nonzero. In particular this is automatic when both
d and f are odd, because fd/2 is a half-integer in that case.
Let c=r/s be a fixed nonzero rational with signed integer r and
positive s in lowest terms. There is a constant C_c such that for

```
X >= exp(C_c g log(2d)),       0<=U<=X/(4d),
```

the number of configurations of a prime X<=p<=2X, p=a mod d,
p not dividing rs, and integer offsets h_t with |h_t|<=U and rows

```
n_t = floor(r_t p/d)+h_t,      1<=n_t<p,
product_{t in H} n_t! = (-c)^f mod p
```

is at most

```
exp(C_c g log(2d)) X^(1-1/g) (2 floor(U)+1)^f
       [1+U log(2+U)/log X].                         (A)
```

For synchronized offsets h_t=h for all t, replace the factor
(2 floor(U)+1)^f by 2 floor(U)+1. In particular, for fixed d,a,k
and any epsilon>0 with positive exponent, the independent-offset
range U=X^(1/(g(f+1))-epsilon), or the synchronized range
U=X^(1/(2g)-epsilon), contains O(X^(1-delta)) configurations for
some delta>0. These bounds count primes with multiplicities of
offset configurations, not merely distinct prime labels.

Thus on a density-one set of rows there are no simultaneous
configurations of the indicated kind in a fixed rational orbit
menu. In particular there cannot be simultaneous genuine
prime-square owners p^2 | n_t!+c at all f of the indicated
distinct rows, since this implies the product congruence.
For example d=7, a=2 or 4, k=1 has orbit numerators 1,2,4,
f=3, g=2, Delta=-7/2. Its independent-offset exponent is
1/8 and synchronized exponent 1/4. When f>1 an isolated square
owner at only one of the orbit rows does NOT imply the product
target; no assertion about such a singleton follows.

## 1. Normalized Jacobi sums and orbit products

Let G=(Z/dZ)^*, K=Q(zeta_d), and E=K^H. It is a Galois abelian
subfield of degree g. For p=a mod d, p>d, the decomposition
group of each prime above p in K is H (cyclotomic Frobenius),
so p splits completely in E. Fix one such prime P in K with
residue field F_q, q=p^f, and let P_E be the prime of E below
it. Choose a character chi of order d on F_q^* compatible with
this reduction: under the chosen p-adic embedding of K, chi
equals the Teichmüller character raised to the (q-1)/d power.
All nontrivial characters are extended by zero at zero. For
j=2,...,d-1 use

```
J_j=J(chi^(-1),chi^j)=sum_{x in F_q} chi^(-1)(x) chi^j(1-x).
```

All these sums belong to O_K and are fixed by H. Indeed the
Frobenius change of variable x -> x^p shows that J_j is fixed
by sigma_a, hence by the generated subgroup. Thus J_j belongs
to O_E. Each of its complex conjugates has absolute value
sqrt(q)=p^(f/2), by the usual nontrivial Gauss-sum identity:
the two characters and their product chi^(j-1) are all
nontrivial. As a result the absolute norm in E is p^(D/2).

For u in G define

```
kappa_j(uH)= # {t in uH: (jt mod d)<t},
```

using least positive residues for all elements of the coset.
In particular let kappa_j=kappa_j(H). These are numbers
between 0 and f. We claim that J_j has exact ideals

```
(J_j) = product_{uH in G/H} P_(uH)^(kappa_j(uH)),
P_(uH)=sigma_u^(-1)(P_E).                             (1)
```

Moreover, with the unit at P_E denoted by

```
V_j=J_j/p^(kappa_j),
F_l=floor(l p/d)!       (1<=l<d),
T_l=product_{t in H} F_([lt]_d),
B_j=T_j/(T_1 T_(j-1)),
```

where [lt]_d denotes the least positive residue and repeated
indices are counted with multiplicity when l is not coprime
to d, we have

```
V_j = plus or minus B_j mod P_E.                      (2)
```

Here V_j may be a fractional algebraic integer globally; its
valuation at P_E is exactly zero and its residue there is a
unit in F_p. We derive both claims with the classical
Gross--Koblitz formula.

Write omega for the Teichmüller character on F_q, and choose
the usual pi with pi^(p-1)=-p and compatible additive character.
For 0<A<q-1, the formula states

```
G(omega^(-A)) = -pi^s(A)
    product_{i=0}^{f-1} Gamma_p(<A p^i/(q-1)>),
```

where s(A) is the base-p digit sum and < > denotes fractional
part. We use B. H. Gross and N. Koblitz, *Gauss sums and the
p-adic Gamma-function*, Annals of Mathematics 109 (1979),
569--581, https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf .
The formula is unchanged for our purposes by the consistent
choice of additive character, since the Gauss-sum ratio for a
Jacobi sum cancels that choice. Morita's Gamma function is a
p-adic unit at every argument in Z_p and for positive integer
m with 1<=m<=p has Gamma_p(m)=(-1)^m (m-1)!, and respects
congruence of arguments modulo p. The digit sum identity
`s(A)=(p-1) sum_i <A p^i/(q-1)>` follows by summing the
cyclic permutations of its f base-p digits.

Apply the Gauss-sum ratio to J_j using exponents
(q-1)/d, (d-j)(q-1)/d, (d-j+1)(q-1)/d. At the chosen embedding
the exponent difference in pi, divided by p-1, counts the
carries in the sum of fractions

```
t/d + [(-j)t]_d/d   (t in H).
```

This sum exceeds 1 exactly when (jt mod d)<t; equality with
1 cannot occur since j-1 is nonzero modulo d and t is a unit.
Thus the exponent difference is (p-1) kappa_j, and the
remaining unit is

```
V_j = (-1)^(kappa_j+1)
      product_{t in H} Gamma_p(t/d)
             Gamma_p([(-j)t]_d/d)
             /Gamma_p([(1-j)t]_d/d).
                                                               (3)
```

At the embedding sigma_u the same argument replaces H by uH.
The fact all Gamma factors are p-adic units gives the exact
valuation kappa_j(uH) there. Since t and -t give opposite
strict inequalities, the sum of these valuations over G/H
is D/2. This accounts for the full absolute norm p^(D/2)
in E; no other prime factor of J_j occurs. This proves (1).

For reducing the gamma product (3), let l be any integer
1<=l<d. The positive representative modulo p of l/d is

```
m=(v p+l)/d,   v=[-l a^(-1)]_d,
m-1=floor(vp/d).
```

Indeed v p+l is divisible by d, lies strictly between 0
and d p, and vp/d has fractional part (d-l)/d.
So Gamma_p(l/d)=plus or minus F_v mod p. Multiplying over
t in H in (3), the factor for t/d gives T_(d-1), the factor
for [(-j)t]_d/d gives T_j, and the denominator for
[(1-j)t]_d/d gives T_(j-1), each up to sign. Here multiplying
the H indices by a^(-1) permutes them. For any 1<=l<d,
floor(lp/d)+floor((d-l)p/d)=p-1, so Wilson reflection gives
`F_l F_(d-l)=plus or minus 1 mod p`, including multiplicities.
In particular T_(d-1) T_1=plus or minus 1, which proves (2).

## 2. An ideal with nonzero degree at the product target

The algebra of (2) is the same as the split case: by
definition T_l=T_1^l product_{j=2}^l B_j. The reflection
T_(d-1) T_1=plus or minus 1 implies

```
T_k^d = plus or minus product_{j=2}^{d-1} V_j^(e_j)
          mod P_E,
e_j=d 1_{j<=k}-k,        sum e_j=2k-d.
```

Let V denote this signed product as an actual element of E.
Its value is a unit at P_E. Its complete fractional ideal
and all its archimedean absolute values are explicit:

```
(V)=product_{uH in G/H} P_(uH)^(delta_(uH)),
delta_(uH)=sum e_j [kappa_j(uH)-kappa_j(H)],
delta_H=0,
|sigma(V)|=p^Delta    at every complex embedding sigma.
                                                               (4)
```

We verify the exponent Delta and its relation to the degrees.
For each t in H, the number of carries among j=2,...,k is
floor(kt/d): as one adds t to the preceding residue, exactly
a carry occurs when the new residue is less than t; there
is no integer multiple of d in this range because t is a
unit and k<d. The number for j=2,...,d-1 is t-1, since the
residues run through all nonzero residues except t. Consequently

```
sum_{j=2}^{d-1} e_j 1_([jt]_d<t)
 = d floor(kt/d)-k(t-1) = k-[kt]_d.
```

Summing over H proves sum_j e_j kappa_j(H)=fk-sum r_t.
Since every |sigma(V_j)|=p^(f/2-kappa_j(H)), the log exponent
of the combined product is

```
(f/2)(2k-d) -(fk-sum r_t) = Delta.
```

This gives (4), and norm comparison or summing the same
valuations shows `sum_{uH} delta_(uH)=g Delta`.
Thus the sum of integer valuation exponents is nonzero
by hypothesis. In particular g cannot be 1, because in
that case delta_H=0 is the sole exponent.

## 3. Small generators in the decomposition field

We give uniform generator and constant bounds in E rather
than use an unspecified degree-dependent constant. The traces

```
Tr_(K/E)(zeta_d^i),   0<=i<D,
```

span E over Q, since the trace map is surjective and the
powers span K. Each is an algebraic integer and all of its
conjugates have magnitude at most f. The trace of 1 is f.
Select a rational basis beta_0=1,beta_1,...,beta_(g-1)
of E, with the remaining beta_i chosen from these traces.
It is a linearly independent list of integral elements;
being a full integral basis is NOT necessary.

The reduction O_E -> F_p at P_E has index p. Pigeonholing
the (M+1)^g coefficient vectors in {0,...,M}^g with
M=ceil(p^(1/g)) gives a nonzero element

```
pi=sum_{i=0}^{g-1} a_i beta_i in P_E,   |a_i|<=M,
(pi)=P_E A,
```

where A is integral. Every conjugate of pi has magnitude
at most g f M<=2D p^(1/g), and |Norm(pi)|>=p, giving

```
N(A)<= (2D)^g,
|sigma(pi)| >= (2D)^(-(g-1)) p^(1/g).
```

The number of possible such ideals A is exp(O(g log(2d))),
by the degree-g ideal-count bound from §1 of the linked
growing-denominator proof: number of ideals of norm<=Z
is at most Z(1+log Z)^(g-1).

Set `x_v=log|sigma_v(pi)|-(1/g)log(p N(A))`, for v in
G/H, so all |x_v|=O(g log(2d)). Define

```
C_* = V / product_{uH != H} sigma_u^(-1)(pi)^(delta_(uH)).
```

Its fractional ideal is fixed once A,d,a,k are given, because
(4) identifies its ideal as
`product sigma_u^(-1)(A)^(-delta_(uH))`. Its exact logs
satisfy

```
log |sigma_v(C_*)| = -Delta log N(A)
                    -sum_{uH != H} delta_(uH) x_(v/u).
```

We have `sum |delta_(uH)| <= g f sum_j |e_j| <= d³`,
because the difference of the two kappa values lies in
[-f,f], and sum |e_j|<=d².

Partition the log-vector box into boxes of side
`log(2)/(4d³)`; there are exp(O(g log(2d))) such boxes.
For fixed A, two C_* in the same box have unit ratio u
and all its embedding log absolute values differ from
zero by less than (log 2)/2. As in §2 of the linked
growing-denominator proof, u conjugate(u)-1 is integral
with all conjugate absolute values less than 1, so it
vanishes by norm. Thus u is a root of unity (its powers
lie in a bounded set of the ring of integers). This works
also if E is real; complex conjugation commutes with all
embeddings of the abelian field. A degree-g field has
at most 2g² roots of unity, by phi(w)²>=w/2 for the order
w of its finite cyclic root-of-unity group. Counting A,
boxes and root-of-unity choices yields

```
# possible (A,C_*) <= exp(O(g log(2d))).               (5)
```

For denominator clearing take
`b=N(A)^(sum_{uH} max(delta_(uH),0))`. Then b C_* is
integral, because N(A) A^(-1) is integral. Every prime
factor of b is at most N(A), so b is a unit at all
p in our range after increasing C_c in
X>=exp(C_c g log(2d)). The logarithms of b and the absolute
values of all conjugates of b C_* are bounded in absolute
value above by O(d^4 log(2d)) (use |Delta|<=fd/2,
sum |delta|<=d³, and the bounds on x and N(A)). We only
need the upper conjugate bound, not a positive lower bound.

## 4. Eliminate one coefficient and count the exact-zero cases

For uH not equal to H, replacing sigma_u^(-1)(pi) by
sigma_u^(-1)(pi)-pi modulo P_E eliminates a_0 and gives

```
L_u(y)=sum_{i=1}^{g-1} y_i(sigma_u^(-1)(beta_i)-beta_i),
y=(a_1,...,a_(g-1)).
```

Each is a nonzero linear homogeneous polynomial over E
with integral coefficients of conjugate height at most 2f:
if all coefficients vanished, the automorphism would fix
the basis and be the identity. At the actual tuple all
these factors are units modulo P_E, as sigma_u^(-1)(P_E)
is different from P_E and p>N(A).

For each t in H put m_t=floor(r_t p/d) and
v_t=[r_t a]_d. Then `m_t=(r_t p-v_t)/d=-v_t/d mod p`.
For fixed offset vector h_t with |h_t|<=U, the ratios of
the factorials n_t! and F_(r_t) are products of integer
factors dj-v_t in the numerator or denominator, times
powers of d. Therefore, from product n_t!=(-c)^f mod p,
we get

```
T_k = (-r)^f A_off/(s^f B_off) mod p
```

with nonzero integer products A_off,B_off depending on
d,a,k and the offset vector, not p. For positive h_t
the contribution to A_off/B_off is
`d^h_t / product_{j=1}^{h_t}(dj-v_t)`; for h_t=-h<0
it is `product_{j=0}^{h-1}(-dj-v_t)/d^h`.
All products are units modulo p since they are factorial
ratios with valid indices (and p>d). Uniformly

```
log max(|A_off|,|B_off|) <= C f U log(d(U+1)+1).
```

Using V=T_k^d mod P_E and the compressed ideal generator
expression for V, clear denominators to conclude that at
the actual parameter tuple y the following integral
polynomial is divisible by P_E:

```
Q(y)= b ((-r)^f A_off)^d product_{delta_(uH)<0}
                                 L_u(y)^(-delta_(uH))
       - b C_* (s^f B_off)^d product_{delta_(uH)>0}
                                 L_u(y)^(delta_(uH)).
```

The two products are nonzero homogeneous polynomials over E
with degrees differing by `sum delta_(uH)=g Delta
e0`.
Consequently Q is nonzero as a polynomial and has degree
at most d³. Every scalar is nonzero. This also handles
empty products.

Take B=ceil((2X)^(1/g)), so all a_i lie in [-B,B], and
the number of possible y is at most `exp(O(g)) X^(1-1/g)`.
If Q(y) is nonzero, its nonzero rational integer norm is
divisible by p. Bounding conjugates by the triangle
inequality, using the denominator/constant bounds,
offset height, and |sigma(L_u(y))|<=2fgB, gives

```
log |Norm(Q(y))|
 <= C_c d^6 log(2d)[log X+U log(2+U)].
```

Indeed the fixed polynomial degree contributes at most
d³ log(2fgB) in each conjugate, the offset factor contributes
O(d f U log(d(U+1)+1)) and the target contributes
O_c(df); the remaining height is O(d^4 log(2d)).
Multiplication over g<=d embeddings gives the displayed
coarse bound, enough because polynomial factors in d are
absorbed by exp(O(g log(2d))). There are at most this log
height divided by log X prime divisors in [X,2X].

For exact zeros Q(y)=0, the same grid root bound as in the
split proof gives at most d³(2B+1)^(g-2) such y for each
offset vector, A, and C_*. Restoring the missing a_0 gives
at most d³(2B+1)^(g-1) pi values, and each determines at
most one p for fixed A through p=|Norm(pi)|/N(A).
In both cases multiplying the count (5) and summing over
offset vectors (or over the synchronized single offset)
gives (A), with a sufficiently large C_c.

For the fixed-d corollaries, substitution of each displayed
power width into (A) gives exponent strictly below 1.
The number of affected actual individual rows per configuration
is at most f (a fixed number); since every r_t/d is between
1/d and (d-1)/d, p and the rows are comparable for the
sublinear offset ranges. A dyadic summation gives the
claimed natural density-zero set of exceptional rows.
These are product-target counts and genuinely simultaneous
owner constraints, not a deduction of any new restriction
on a single member of a nonsplit orbit.

## 5. Finite normalized-character diagnostic

The [reproducible checker](../checks/factorial-nonsplit-orbit-jacobi.cjs) computes Jacobi sums by
explicit finite-field character enumeration in five nonsplit
cases of residue degree three. Each root of unity was lifted to
the ring modulo p^4 obtained from an integral lift of an
irreducible cubic over F_p. The valuation at the chosen place
and the full scalar residue of J_j/p^kappa_j were checked against
(3), using the signed factorial gamma representatives rather
than just accepting either sign. There were 35 checks over
(d-2) values of j per prime and zero failures:

| p | d | kappa_j, j=2,...,d-1 | Checks | Failures |
|---:|---:|---|---:|---:|
|11|7|1,0,2,0,1|5|0|
|23|7|1,0,2,0,1|5|0|
|13|9|1,2,1,1,1,2,1|7|0|
|31|9|1,2,1,1,1,2,1|7|0|
|29|13|1,1,0,2,1,0,1,2,0,1,1|11|0|

The valuations are small enough that modulus p^4 suffices for
every check. This finite diagnostic is not used in the proof
and does not test asymptotic owner frequencies.
