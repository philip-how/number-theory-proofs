# Polynomial joint rank-base digit-sum bounds at actual power owners

*AI-assisted partial result, 30 December 2026. This is a simultaneous rank-profile restriction on true divisors and their true cofactors, not fixed-shift squarefree infinitude.*

## Theorem

Fix an integer base \(a\ge2\), an anchor \(H\ge1\), a sign, and an integer \(e\ge2\) such that the positive seed
\[
 F=a^H\pm1
\]
is \(e\)-free. Fix also \(0<\epsilon<1\). There are arbitrarily large scales \(R\) and banks of distinct odd primes \(\mathcal S\subset[R,2R)\) with \(|\mathcal S|\ge R^{1-\epsilon}\), having the following simultaneous property.

Let \(t>1\) be any integer supported on \(\mathcal S\), with arbitrary generator multiplicities. Suppose
\[
 p^e\mid a^{Ht}\pm1,\qquad p\nmid F,\qquad
 Q=\frac{a^{Ht}\pm1}{p^e}
\]
for an actual prime \(p\). There is a unique odd relative rank \(d>1\), \(d\mid t\), such that \(\operatorname{ord}_p(a)=h d\) with \(h\mid2H\). Write \(S_d(z)\) for the sum of digits of a positive integer \(z\) in its ordinary nonnegative base-\(d\) expansion. Then
\[
 S_d(p)+S_d(Q)\ \ge\ R^{\delta}
\]
for a constant \(\delta>0\) depending only on \(\epsilon,e\). This holds at every actual rank layer and at unrestricted heights of \(p,Q\).

More generally suppose these same integers have any signed polynomial representations \(p=A(d)\), \(Q=B(d)\), with \(A,B\in\mathbb Z[T]\) of unrestricted degree. Write \(\|A\|_1\) for the sum of absolute values of its coefficients. Then either
\[
 A(1)=\pm1,\qquad B(1)=A(1)^e F,
\]
or
\[
 \|A\|_1+\|B\|_1\ge R^\delta.
\]
Thus low-total-coefficient polynomial representations of both the actual owner and its actual cofactor must obey an exact exceptional sum-of-coefficients pattern. No assertion is made that every owner admits a low-total-coefficient representation.

## 1. Constructing the banks

For large integer \(M\), put
\[
 P=\prod_{\ell\le M,\ \ell\text{ prime}}\ell,\qquad
 W=\operatorname{lcm}\!\left(P,\operatorname{lcm}_{\ell\le M,\ \ell\text{ prime}}(\ell-1)\right).
\]
By PNT and the period lemma in [the growing admissible power-free menus note](growing-admissible-powerfree-menus.md), \(\log P\sim M\) and \(\log W=(1+o(1))M\). That lemma can also be proved directly: fix \(C>2\). Prime powers \(q^j\le M/C\) contributing to the shifted-prime lcm have total log weight at most \(\psi(M/C)\). Contributions from higher powers \(q^j\) with \(j\ge2\) are \(O(\sqrt M\log^2 M)\). Any remaining \(q>M/C\) divides some \(\ell-1\) with \(\ell\le M\) prime, so \(\ell=bq+1\) for some \(b<C\). The classical two-linear-form upper sieve gives \(O_C(M/\log^2 M)\) such primes, whose log weight is \(o(M)\). Divide by \(M\), use PNT, then let \(C\to\infty\).

Take a fixed \(J\ge8\) with \(J\epsilon>2\), and \(x=W^J\). The prime-in-progression lower bound of Maynard, [1, Eqs. (3.8), (3.11)], gives
\[
 \pi(x;W,1)\gg\frac{x\log W}{W^{1/2}\varphi(W)\log x}
 \gg_J W^{J-3/2}
\]
for sufficiently large \(W\). This is the same bank argument as in [the simultaneous rank-gap note](simultaneous-logarithmic-rank-gap-banks.md), now with the specified enlarged modulus \(W\). All these primes exceed \(W\), and lie in \(O_J(\log W)\) dyadic bins. One bin \([R,2R)\) contains \(W^{J-3/2-o(1)}\ge R^{1-\epsilon}\) primes; take them for \(\mathcal S\). Here \(R\le W^J\) and \(R\ge W/2\), so \(\log R\asymp_\epsilon M\) and \(P\ge R^{1/J-o(1)}\).

Every divisor of a multiplier supported on this bank is congruent to 1 modulo \(W\).

## 2. Actual owner and quotient congruence

For sufficiently large banks we have \(H<R\), and \(\gcd(2H,t)=1\). Let \(p^e\) be the actual nonseed divisor in the theorem. The prime is odd and does not divide \(a\). Its order divides \(Ht\) in the minus case, and divides \(2Ht\) but not \(Ht\) in the plus case. Hence its order is uniquely \(h d\) with \(h\mid2H,\ d\mid t\); \(d=1\) would make \(p\) a seed divisor in the corresponding sign. In particular \(d>1\) is odd, \(p\equiv1\bmod d\), and \(p\ge2d+1\ge2R+1\). This also means \(p\nmid Ht\), so any such repeated prime is a genuine intrinsic Wieferich witness to base \(a\), rather than exponent lifting.

The constant digit of \(p\) in base \(d\) is 1. Since \(p>d\), its canonical digit sum \(u=S_d(p)\) is at least 2. Let \(v=S_d(Q)\ge1\).

For each prime \(\ell\le M\) we have \(d\equiv1\bmod\ell\), so the two digit expansions satisfy
\[
 p\equiv u\bmod\ell,\qquad Q\equiv v\bmod\ell.
\]
Also \(t\equiv1\bmod(\ell-1)\), giving
\[
 a^{Ht}\pm1\equiv a^H\pm1=F\bmod\ell;
\]
this is Fermat's theorem if \(\ell\nmid a\) and is immediate otherwise. Use the exact owner/cofactor identity \(p^e Q=a^{Ht}\pm1\). Combining these congruences yields
\[
                     u^e v\equiv F\bmod P.
\]
Literal equality is impossible because \(u\ge2\) and \(F\) is \(e\)-free. Since \(u^e v>0\) and \(P>F\), it follows that \(u^e v\ge P+F\). Therefore
\[
 u+v\ge (P+F)^{1/(e+1)}\ge R^\delta
\]
for any fixed \(\delta<1/(J(e+1))\) and all sufficiently large banks.

For the signed polynomial variant put \(u=A(1)\), \(v=B(1)\). Reducing each polynomial at \(d\equiv1\bmod\ell\) gives exactly the same congruence \(u^e v\equiv F\bmod P\). If this is an equality, the \(e\)-free condition forces \(u=\pm1\) and \(v=u^e F\). Otherwise \(|u^e v|\ge P-F\), even if the product is negative. Since \(|u|\le\|A\|_1\) and \(|v|\le\|B\|_1\), the same exponent \(\delta\) gives the claimed alternative. This uses no degree or sparsity assumption. It does use the specified seed condition.

The theorem additionally gives a single-owner digit restriction: every nonseed prime \(p\mid a^{Ht}\pm1\) has \(S_d(p)>M\). Indeed \(p\equiv S_d(p)\bmod P\), and \(2\le S_d(p)\le M\) would give a prime divisor \(\ell\le M\) of this sum and of \(p\), impossible since \(p>2R\). This last observation does not require a repeated owner.

## Scope

For example one may take \(a=2,H=1,e=2\), with seed \(F=3\). On arbitrarily large constructed banks, a true primitive square owner of \(2^r+1\) for \(r\in\mathcal S\), together with its true quotient, has polynomially large joint nonnegative digit sum in base \(r\). The conclusion also applies across every relative rank of all supported products, not only prime ranks. This complements the [signed binary joint digit theorem](dyadic-elementary-signed-digits-and-trinomials.md) in a different base and on restricted exponent sets.

Large coefficient-sum descriptions are entirely possible, and the exact exceptional signed augmentation pattern is not ruled out. Consequently the result does not show absence of unstructured or high Wieferich owners, or infinitely many squarefree values of any fixed shift.

## Reference

1. J. Maynard, [On the Brun–Titchmarsh theorem](https://www.impan.pl/shop/publication/transaction/download/product/83060), *Acta Arithmetica* **157** (2013), 249–296, DOI: 10.4064/aa157-3-3, Eqs. (3.8), (3.11).
