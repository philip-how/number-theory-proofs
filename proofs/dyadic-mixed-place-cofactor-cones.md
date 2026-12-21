# Mixed real and 2-adic cofactor restrictions on actual shifted-power owners

AI-assisted proof note, 21 December 2026. This excludes specified simultaneous cofactor shapes for actual prime-power divisors. It does not show that a generic owner has either shape.

Let \(d>0\) be squarefree and suppose \(K=\mathbb Q(\sqrt{-d})\) has a principal ideal domain as its maximal order (in particular \(d=1,3\)). Fix an integer \(e\ge2\). If \(p\nmid 2d\) is an odd prime with \(p^e\mid X^2+d\), \(X=2^m\), it splits in \(K\). Exactly one prime ideal above \(p\) divides \(X+\sqrt{-d}\), since a common prime divisor of it and its conjugate divides \(2\sqrt{-d}\). Choose a generator \(z\) of this prime and write
\[
 z^e=C+D\sqrt{-d},\qquad w=a+b\sqrt{-d},\qquad z^e w=X+\sqrt{-d}.
\]
Here \(N(z)=p\), \(w\) is integral, and the generator may be chosen in any of its finite unit orientations. For two fixed nonzero rational linear forms \(L_\infty(a,b)=Aa+Bb\) and \(L_2(a,b)=A'a+B'b\), take fixed \(0<\alpha,\beta<1\). Consider the simultaneous screens
\[
 |Aa+Bb|\ \ll |w|p^{-\alpha},\qquad
 |A'a+B'b|_2\ \ll p^{-\beta}.
\tag{1}
\]
Uniformly over all rows, the number of distinct owner primes \(P\le p\le2P\) satisfying (1) is
\[
 O(1+P^{1-\alpha-\beta}).
\tag{2}
\]
If \(\alpha+\beta>1\), only finitely many owner primes satisfy (1), by the two-place Subspace Theorem. If the selected archimedean and 2-adic directions correspond to the **same rational projective line** in the coordinates of \(z\), that branch is already impossible at all sufficiently large \(p\) when \(\alpha+\beta>1/2\), by an elementary divisibility argument.

## Transfer from the actual owner

Write \(z=u+v\sqrt{-d}\) with fixed half-integral denominators, or use its two integer coordinates \((U,V)\) in a fixed integral basis of the maximal order. These coordinates are primitive: divisibility of both by an integer \(g>1\) would imply \(g^2\mid N(z)=p\). Their Euclidean norm is comparable to \(\sqrt p\), and their 2-adic maximum norm is 1. Multiplying the owner equation by \(\overline z^{\,e}\) gives the exact identities
\[
 p^e a=XC+dD,\quad p^e b=C-XD,\quad
 p^e L_\infty(a,b)=X(AC-BD)+(dAD+BC).
\]
Also \(p^e L_2(a,b)\equiv dA'D+B'C\) modulo \(2^m\) up to fixed denominators. Since \(p^e\le X^2+d\) and \(|w|=\sqrt{X^2+d}/p^{e/2}\), the archimedean error after dividing by \(X\) is \(O(p^{e/2}/X)=O(1)\). This is absorbed into \(p^{e/2-\alpha}\). At 2 the discarded term has norm \(O(1/X)\), absorbed into \(p^{-\beta}\). We obtain
\[
 |AC-BD|\ll p^{e/2-\alpha},\qquad |dA'D+B'C|_2\ll p^{-\beta}.
\tag{3}
\]

Each of these two fixed binary forms in \((U,V)\) has degree \(e\) and factors into \(e\) distinct projective linear factors over the algebraic closure. Indeed any nonzero linear combination of the two coordinates of \((u+v\sqrt{-d})^e\) is the sum of nonzero constant multiples of \((u+v\sqrt{-d})^e\) and \((u-v\sqrt{-d})^e\) with conjugate coefficients. Its roots are the \(e\) distinct branches of a nonzero constant in the ratio of these linear forms. At infinity the \(e\) rays are real, as can also be seen by writing \(u+i\sqrt d\,v\) in polar form. At 2 the factors may require a fixed algebraic extension; distinctness is enough. At either place all but at most one normalized factor are bounded away from zero on the projectively normalized vector, since distinct fixed factors cannot vanish on the same direction. At infinity the normalization contributes \(\sqrt p\) to each factor; at 2 the vector is primitive. Thus (3) implies proximity \(O(p^{-\alpha})\) to one of finitely many real rays and 2-adic proximity \(O(p^{-\beta})\) to one of finitely many algebraic 2-adic rays.

## Counting and finiteness

For two points in the same pair of branches in the dyad \(P\le p\le2P\), the determinant \(UV'-U'V\) is divisible by \(2^{\lfloor\beta\log_2 P\rfloor-O(1)}\). This follows by expanding in a fixed local projective basis along the small ray; no common large/unit denominator is required. For distinct owner primes the determinant is nonzero if the vectors have the same branch orientation, because primitive integer vectors on one rational line differ only by sign and hence have the same norm. The separation between their real projective angles is therefore \(\gg P^{\beta-1}\), by the determinant formula for the sine of the angle and the bound \(O(\sqrt P)\) on each vector. Packing within the interval of length \(O(P^{-\alpha})\) proves (2); there are only constantly many branches.

For finiteness, fix a pair of branches from an infinite putative sequence, with algebraic defining forms \(F_\infty,F_2\). Complete each to an independent pair using a fixed complementary form. The product of the two absolute values at infinity is \(O(p^{1-\alpha})\). At 2 the analogous product is \(O(p^{-\beta})\). When \(\alpha+\beta>1\) this is a fixed negative power of the height \(\asymp\sqrt p\). Apply the algebraic-coefficient version of [Schlickewei's \(S\)-adic Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf) for rational integer vectors at infinity and 2. The vectors lie in finitely many proper rational subspaces; each line has only finitely many primitive integer vectors up to sign. This proves finiteness. If the same rational line is selected at both places, choose its fixed primitive integral form \(F\). Then \(|F(U,V)|\ll p^{1/2-\alpha}\) but any nonzero value is divisible by \(2^{\lfloor\beta\log_2 p\rfloor-O(1)}\). This yields the stronger elementary threshold on that branch, with the zero value confined to a rational line.

The finite result permits arbitrarily large owner heights and uses the actual integer cofactor and actual prime. No argument forces a square owner into a chosen pair of cones.


## Removing the principal-ideal restriction and using several base primes

The same exponents hold in every fixed imaginary quadratic field, with finitely many choices of cofactor normalization. For each ideal class fix one integral ideal \(\mathfrak a_j\) in its inverse class. For an oriented owner ideal \(\mathfrak p\), outside the primes dividing the fixed norms, take \(z\) with \((z)=\mathfrak p\mathfrak a_j\). Now \(N(z)=pN(\mathfrak a_j)\asymp p\); the cofactor \(w=(X+\sqrt{-d})/z^e\) lies in the fixed fractional ideal \(\mathfrak a_j^{-e}\). All its coordinate denominators are bounded. The content of the integral coordinate vector of \(z\) is bounded, since its square divides \(pN(\mathfrak a_j)\) and \(p\) does not divide that fixed norm. Dividing out this content restores a primitive vector and changes the bounds only by fixed constants. Within each class choice, distinct owner primes have noncollinear vectors (the ratio of their norms would otherwise be a rational square). Replace \(p^e\) in the identities by \((pN(\mathfrak a_j))^e\); the determinant counting and finiteness arguments are unchanged. The cofactor screens in this form refer to the fixed representatives, not to an arbitrary element generating a power of the prime ideal.

More generally take \(X=B_0^m\) for a fixed integer \(B_0\ge2\), and at each of any fixed set of primes \(\ell\mid B_0\) test a fixed nonzero rational cofactor form \(L_\ell\) with bound \(|L_\ell(w)|_\ell\ll p^{-\beta_\ell}\). Assume \(0<\beta_\ell\le e\,v_\ell(B_0)\log\ell/(2\log B_0)\). The term involving \(X\) is of norm \(O(p^{-\beta_\ell})\) at that place, since \(p^e\le X^2+d\). It follows that each local projective branch gives determinant divisibility by \(\ell^{\lfloor\beta_\ell\log_\ell P\rfloor-O(1)}\); their coprime divisibilities multiply. Thus the count in (2) has \(\sum_\ell\beta_\ell\) in place of \(\beta\), and the finiteness threshold is \(\alpha+\sum_\ell\beta_\ell>1\). If the selected branch is the same rational line at every place, the elementary threshold is \(\alpha+\sum_\ell\beta_\ell>1/2\). This uses the same theorem with a finite set of places, and does not assert that any of these cofactor conditions are forced by ownership.
