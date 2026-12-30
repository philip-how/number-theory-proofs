# Prime native factors represented by polynomials at independent powers of two

*AI-assisted partial result, independently AI-audited. This classifies high **primitive prime factors**, including ordinary factors, under a particular polynomial-value owner profile. It does not exclude unrestricted Wieferich primes.*

We distinguish this result from the [direct sparse rational polynomial-owner theorem](exponential-shift-sparse-rational-polynomial-owner-exclusion.md), Theorem 3 of which already yields a comparable large-\(u\) exclusion for **square** divisors of fixed polynomial shape (and handles composite divisors, denominators, and more general shifts). The point here is that **all** primitive prime factors satisfying this shape can be classified at high height, using the genuine rank and the classical Aurifeuillian split. The exponent \(u\) is independent of the native rank; no relation between them is assumed.

## Theorem

Fix integers \(s\ge0\) and \(g\ge1\), and put \(C=2^{s+1}\). Let \(r\in[X,2X]\) be an odd prime and let \(p\) be an actual primitive prime divisor of \(2^{(C/2)r}+1\), with \(\operatorname{ord}_p(2)=Cr\). Suppose
\[
                p=|P(2^u)|,\qquad u\in\mathbb Z_{\ge0},\quad
                P\in\mathbb Z[T],\quad 1\le\deg P\le g,
\]
where \(H=\log\max(2,\max|\operatorname{coeff}P|)\le X\). For sufficiently large \(X\), uniformly in these data, either
\[
                 u\ll_{g,C}\sqrt{X(H+1)},
\tag{1}
\]
or \(s=1\) and \(p\) is one of the two classical Aurifeuillian factors
\[
                    2^r+2^{(r+1)/2}+1,\qquad
                    2^r-2^{(r+1)/2}+1.
\tag{2}
\]
If prime, either factor in (2) occurs exactly once in \(2^{2r}+1\).

Consequently for any collection of \(K_X\) nonconstant integer polynomials of degree \(\le g\) and coefficient log height \(\le H_X\le X\), the number of prime ranks in the dyad with a primitive factor of one of these forms **other than (2)** is
\[
                O_{g,C}\bigl(K_X\sqrt{X(H_X+1)}\bigr).
\tag{3}
\]
This includes every actual square owner of the specified form. For fixed \(P\) the exceptions have summable reciprocal ranks. For example, all degree-\(\le g\) polynomials with coefficient magnitudes \(\le X^\eta\) give summable rank exceptions whenever \(\eta(g+1)<1/2\). Again the square-owner bound from (3) has substantial overlap with the previous direct sparse divisor theorem; the classification of ordinary prime factors is the additional conclusion.

## 1. Irreducibility and the norm bound

We may assume \(u>c_g(H+1)\), since otherwise (1) holds when \(H\le X\). All complex roots of \(P\) have magnitude \(\le1+e^H\) by the Cauchy root bound. For \(2^u\) sufficiently above this value every nonconstant integer polynomial factor of \(P\) evaluates to absolute value at least 2, by its factorization over \(\mathbb C\) and its nonzero integer leading coefficient. A prime value therefore forces \(P\) to be primitive irreducible, up to overall sign. Choose its sign with positive leading coefficient \(l\), so \(P(2^u)=p\). Its roots are nonzero: a zero root of an irreducible polynomial would give \(P=\pm T\), whose sufficiently large values are not prime.

If \(\alpha\) is a root and \(K=\mathbb Q(\alpha)\), then \(l\alpha\) is an algebraic integer of monic polynomial \(l^{\deg P-1}P(T/l)\). This polynomial vanishes at \(l2^u\) modulo \(p\). Evaluation defines a prime of \(\mathbb Z[l\alpha]\) over \(p\), which extends to a prime ideal \(\mathfrak p\) of \(\mathcal O_K\) by lying-over. We have \(p>l\) for sufficiently large \(u/(H+1)\), so the reduction of \(\alpha\) at \(\mathfrak p\) is \(2^u\). Therefore the reductions of \(\alpha\) and 2 generate a subgroup of size \(Cr\). The residue field can be an extension of \(\mathbb F_p\); this does not change the subgroup size. Also the root product gives
\[
             \log p=(\deg P)u\log2+\log l+O_g(1).
\tag{4}
\]

Suppose first that 2 and \(\alpha\) are multiplicatively independent. Put
\[
 J=\max(1,\lfloor\sqrt{X/(H+1)}\rfloor),\qquad
 I=\lceil2CX/(J+1)\rceil.
\]
The rectangle \(0\le i\le I,\ 0\le j\le J\) has more than \(Cr\) sites. Thus two products \(2^i\alpha^j\) coincide modulo \(\mathfrak p\). Their difference is nonzero by independence. After multiplying by \(l^J\), the difference is a nonzero algebraic integer in \(\mathfrak p\); its rational integer norm is divisible by \(p\). At every complex embedding of \(K\), the magnitude of this difference is at most
\[
                    2e^{JH}2^I(1+e^H)^J.
\]
Since \([K:\mathbb Q]\le g\), its log norm is \(O_g(I+J(H+1))=O_{g,C}(\sqrt{X(H+1)})\). Hence \(\log p\ll_{g,C}\sqrt{X(H+1)}\), and (4) gives (1).

This is the elementary multiplicative-order product-box method (compare the usual order bounds for independent generators, [1, Lemma 2.1], and the references to Matthews and Murty–Srinivasan there), applied to an algebraic generator reducing to an actual power of 2.

## 2. Dependent roots

Suppose instead that \(\alpha^m=2^k\) for integers \(m>0,k\). Write \(k/m=a/b\) in lowest terms, \(b\ge1\). A valuation at a place of \(K\) above 2, normalized by \(v(2)=1\), gives \(v(\alpha)=a/b\). The valuation ramification index is therefore a multiple of \(b\), so \(b\le g\). The element
\[
                       \xi=\alpha^b/2^a
\]
is a root of unity in \(K\). Its order \(q\) is bounded in terms of \(g\), because \(\varphi(q)\le g\). Also \(h(\alpha)=(|a|/b)\log2\) by homogeneity of the absolute logarithmic height, and \(h(\alpha)=O_g(H+1)\) by the integral generator \(l\alpha\) and root bounds. Thus \(|a|\ll_g H+1\).

Increase the constant in the initial large-\(u\) assumption so that \(N=bu-a>0\). The polynomial \(P\) divides the primitive integral normalization of \(\Phi_q(2^{-a}T^b)\) by Gauss's lemma. The normalization only uses scalar powers of 2. Evaluating at \(2^u\) and using that \(p\) is odd and \(p\nmid q\) for large \(X\), we obtain
\[
                    \operatorname{ord}_p(2^N)=q
                    =\frac{Cr}{\gcd(Cr,N)}.
\tag{5}
\]
Since \(q\) is bounded and \(r\) is a large odd prime, \(r\mid N\) and \(q\) is a power of 2, possibly 1.

We now use Vahlen–Capelli's binomial irreducibility criterion [2]. For \(q=1\), the polynomial \(T^b-2^a\) is irreducible over \(\mathbb Q\), since \(\gcd(a,b)=1\) and its positive constant power of 2 cannot meet the exceptional negative fourth-power condition. For \(q=2\), \(T^b+2^a\) is likewise irreducible: an odd prime divisor of \(b\) does not divide \(a\), the coefficient \(-2^a\) is not a square, and the exception \(4\mid b,\ a\equiv2\bmod4\) contradicts the coprimality.

For \(q\ge4\) a power of 2, the binomial to consider is
\[
                    T^{bq/2}+2^{aq/2}.
\]
Every odd prime divisor of its degree divides \(b\) and does not divide \(aq/2\), so \(-2^{aq/2}\) is not a corresponding rational prime power; it is negative and not a square. The remaining Capelli exception requires \(4\mid bq/2\) and \(aq/2\equiv2\bmod4\), equivalently
\[
                         q=4,\quad b\ \text{even},\quad a\ \text{odd}.
\tag{6}
\]
These arguments apply to negative as well as nonnegative \(a\), since the criterion is over \(\mathbb Q\).

Outside (6), \(P\) is the primitive integer normalization of the relevant irreducible binomial. At \(2^u\), its value is even if the constant power of 2 has positive exponent and \(u\ge1\). Otherwise its absolute value is \(2^L-1\) or \(2^L+1\) for a positive integer \(L\), after clearing a scalar power-of-two denominator where necessary. A prime \(2^L-1\) with large even-rank \(Cr\) is impossible: primality forces \(L\) prime, so its order is odd apart from the bounded case \(p=3\). A prime \(2^L+1\) forces \(L\) a power of 2, and its rank is pure dyadic. This also contradicts exact rank \(Cr\).

It remains to examine (6). Write \(b=2b'\). The binomial factors by Sophie Germain's identity into
\[
 \left(T^{2b'}+2^{(a+1)/2}T^{b'}+2^a\right)
 \left(T^{2b'}-2^{(a+1)/2}T^{b'}+2^a\right).
\]
The minimal polynomial of \(\alpha\) divides one factor of degree \(b\). The valuation denominator \(b\) already forces \([K:\mathbb Q]\ge b\), so it equals that entire factor after primitive normalization. For \(a>0\), evaluating at \(2^u\) yields an even number, impossible. In the remaining case \(a<0\) the primitive integer normalization multiplies the factor by \(2^{-a}\), with constant term 1. Thus
\[
                  p=2^N\pm2^{(N+1)/2}+1,\qquad N=bu-a>0\ \text{odd}.
\]
 Equation (5) now has \(q=4\). Since \(N\) is odd, the 2-part of \(Cr/\gcd(Cr,N)\) is \(C\), so \(C=4\) and \(s=1\), and \(r\mid N\). We have \(p\ge2^{N-1}\) for \(N\ge3\), while \(p\le2^{2r}+1\). Consequently \(N\le2r+O(1)\); a positive odd multiple of the large prime \(r\) in this range must be \(N=r\). This is precisely (2).

Finally the two factors in (2) are odd, have difference a power of 2, and multiply to \(2^{2r}+1\). They are coprime. Thus either one, if prime, occurs with exact valuation one. This completes the classification.

## 3. A concrete near-power corridor

For degree-one \(P(T)=T+c\), the dependent exceptional case above is impossible because its polynomial degree \(b\) is even. Hence for any fixed \(0\le\gamma<1/2\), the number of prime ranks in \([X,2X]\) having any actual primitive prime factor
\[
                        p=2^u+c,\qquad |c|\le X^\gamma
\]
is \(O_C(X^{1/2+\gamma}\sqrt{\log X})\), with no initial upper height restriction on \(u\) or \(p\). Indeed use (3) with the \(O(X^\gamma)\) linear polynomials and their log heights \(O(\log X)\). In particular these rank exceptions have summable reciprocals. This is a corridor for actual ordinary as well as repeated primitive factors; its square-only high-\(u\) portion is covered by the earlier direct sparse-owner theorem.

Neither this corridor nor the polynomial-profile classification gives a reason that arbitrary large Wieferich owners must have the specified representations. Fixed-shift squarefree infinitude remains unresolved.

## References

1. K. Agrawal and P. Pollack, [Finite sets containing near-primitive roots](https://www.pollack-math.net/nearprimitive.pdf), Lemma 2.1.
2. A. Schinzel, [Solved and unsolved problems on polynomials](https://bibliotekanauki.pl/articles/1359644.pdf), Banach Center Publications **34** (1995), p. 149, Vahlen–Capelli's binomial criterion.
