# An elementary bound on absolute abelian capitulation of minus classes

*AI-assisted proof note, 27 December 2026.* This is an elementary
general class-group observation, given for context to the
[native profile obstruction](native-absolute-cyclotomic-capitulation-rigidity.md).
No novelty claim is made. It is not an obstruction to the classical
principal ideal theorem in unrestricted number-field extensions.

Let K/Q be a finite abelian CM field. Write c for complex
conjugation on its ideal class group, and interpret a minus class
multiplicatively as a class A satisfying c(A)=A^(-1). Fix a prime
ell. Let a>=0 be maximal with mu_(ell^a) contained in K (a>=1 for
ell=2). Then in every finite abelian E/Q containing K, the kernel
of extension of ideals, restricted to minus ell-primary classes,
has exponent at most

```
ell^a       if ell is odd,
2^(a+1)     if ell=2.
```

The same statement holds for the direct limit over all finite
abelian E/Q containing K: a class dies in that limit precisely
when it dies in some finite stage.

**Proof.** Suppose a nontrivial minus class A of exact order
e=ell^m capitulates in E, and let I be a fractional ideal
representing A. Write `I^e=(alpha)`, `I O_E=(beta)`.
Then beta^e=u alpha with u a unit of E. All finite abelian
fields containing K are CM. For every embedding, the absolute
value of u/bar u is one; hence u/bar u is a root of unity by
Kronecker (or by bounding the integral coefficient vectors
of all its powers). Adjoining an e-th root of this root of
unity to E stays inside the absolute abelian extension
Q^ab, by Kronecker--Weber. The identity

```
(beta/bar beta)^e=(u/bar u)(alpha/bar alpha)
```

therefore shows that gamma=alpha/bar alpha has an e-th root x
in Q^ab. In K its fractional principal ideal is
`(gamma)=(I/bar I)^e`.

If m<=a the claimed exponent bound is immediate. Otherwise
fix a primitive e-th root xi in Q^ab. For every tau in
Gal(Q^ab/K) write

```
tau(x)/x=xi^(j_tau),     tau(xi)=xi^(chi_tau),
```

with residues j_tau modulo e and chi_tau units modulo e.
The abelian commutation of tau and sigma gives exactly

```
(chi_sigma-1) j_tau = (chi_tau-1) j_sigma mod e.
```

By maximality of a, there is a sigma fixing K but not fixing
the primitive ell^(a+1)-th root; it fixes all ell^a-th roots.
Consequently `chi_sigma-1=ell^a v mod e` for some integer
v coprime to ell. Then the element

```
y=x^(ell^a v) xi^(-j_sigma)
```

is fixed by every tau in Gal(Q^ab/K), by the preceding
commutation identity. Thus y belongs to K. Raising to the
power ell^(m-a) gives

```
y^(ell^(m-a))=gamma^v * (a root of unity).
```

The root of unity on the right belongs to K, either by this
identity or directly because its order divides ell^a. Taking
fractional ideals of K and canceling the common positive
integer exponent in the free abelian ideal group yields

```
(y)=(I/bar I)^(ell^a v).
```

As A is minus, the class of I/bar I is A^2, so A^(2ell^a v)=1.
Since v is coprime to ell and A has order ell^m, this forces
m<=a for odd ell, and m<=a+1 for ell=2, as required.

**Two consequences.** If ell is odd and K lacks a primitive
ell-th root of unity, its minus ell-primary class subgroup
injects into every abelian E/Q containing it. In particular
the odd-primary class subgroup of any imaginary quadratic
field injects into every such E (the sole exception to the
root-of-unity condition, Q(sqrt(-3)), has trivial class
group). The 2-primary classes of any imaginary quadratic
field other than Q(i) that capitulate in absolute abelian
extensions have orders at most four by the same lemma;
Q(i) itself has trivial class group.

If ell is odd and mu_ell is contained in K, any killed
order-ell minus class must additionally lie in the
cyclotomic eigenspace modulo ell. To see this, take e=ell
and x as above. If gamma is already an ell-th power in K,
then I/bar I is principal by
ideal power cancellation, contradicting the order of A.
Otherwise K(x)/K is cyclic of degree ell, and a generator
tau sends x to xi x. It lies in an abelian extension of Q.
For sigma in Gal(K/Q), lift sigma to that extension and
write omega(sigma) for the residue exponent of its action
on xi. Commutation shows

```
tau(sigma(x))=xi^(omega(sigma)) sigma(x),
sigma(x)/x^(omega(sigma)) in K.
```

Therefore sigma(gamma)/gamma^(omega(sigma)) is an ell-th
power in K. Taking ideals and canceling the ell-th powers
gives sigma(A^2)=A^(2 omega(sigma)), or
`sigma(A)=A^(omega(sigma))`, as ell is odd. This is a
necessary condition, not sufficient for capitulation.

The specific native profile theorem linked above also
controls divisor shapes and signed valuation relations,
including conductor primes; these general cocycle bounds
do not replace those finer restrictions. None of them
proves absence of actual square factors.
