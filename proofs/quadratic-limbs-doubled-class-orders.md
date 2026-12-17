# An exact doubled class order for quadratic polynomial values

*AI-assisted proof note. This is an exact class-order and near-root square-divisor result for a restricted polynomial family, not an answer about arbitrary fixed translates.*

Fix positive integers \(a,\kappa\) with \(\kappa\) odd, \(0<\kappa<4a\), and \((a,\kappa)=1\). Put
\[
 c_0=4a-\kappa,\quad C=\kappa c_0,\quad
 P(X)=X^2+(2a-\kappa)X+a^2 .
\]
Fix an odd base \(b\ge3\) coprime to \(2aC\), and restrict to exponents with \(x=b^t\) and \(2x+2a-\kappa\equiv0\bmod C\). Such exponents exist periodically whenever the class is attainable; the target class of \(x\bmod C\) is a unit. Note that \(C\equiv3\bmod4\), so \(C\) is nonsquare. Let \(P(x)=D y^2\), \(D\) squarefree, and orient the prime ideals of \(K=\mathbb Q(\sqrt D)\) above \(b\) as below. For all sufficiently large eligible exponents, their product with the valuations in \(b\) has order exactly \(2t\) if neither \(\kappa\) nor \(c_0\) is a square, and exactly \(t\) otherwise.

For instance, \(a=2,\kappa=3,b=7\) gives \(P(X)=X^2+X+4\), \(C=15\), and \(t\equiv1\bmod4\); on these rows the exact order is \(2t\).

## The two units and their places

Write \(Y=y\sqrt D\) and
\[
 \beta=2x+2a-\kappa+2Y,\quad \mathrm N\beta=-C,\quad
 \lambda=x+a+Y,\quad \mathrm N\lambda=\kappa x .
\]
Since \(4P(x)=(2x+2a-\kappa)^2+C\), at each rational prime \(\ell\mid C\) we have \(v_\ell(P(x))=v_\ell(C)\), and the rational part of \(\beta\) has higher local valuation than \(2Y\). Thus \(U=\beta^2/C\) is an integral norm-one unit, also when \(C\) has repeated prime factors. At \(\ell\mid\kappa\), the rational part \(x+a\) of \(\lambda\) has valuation at least \(v_\ell(\kappa)\), by the residue condition. Since \((\kappa,c_0)=1\), here \(v_\ell(P)=v_\ell(\kappa)\). The same valuation argument proves that
\[
       V=\lambda^2/\kappa,\qquad \mathrm N V=x^2
\]
is integral. In both valuation arguments, an even valuation of \(P\) gives the common half-valuation of the element at all unramified places over \(\ell\); an odd valuation gives the full rational valuation of \(P\) at a ramified place.

For each \(p\mid b\), the prime splits because \(Y^2\equiv a^2\not\equiv0\bmod p\). At the embedding \(Y\equiv a\) the element \(\lambda\) is a unit, while the other embedding accounts for the full valuation of \(x\). Orient \(\mathfrak B=\prod_{p\mid b}\mathfrak p_p^{v_p(b)}\) using the latter primes. Then \((V)=\mathfrak B^{2t}\). In the unit embedding over any fixed \(p\mid b\), the congruence \(Y\equiv a\bmod p^{t v_p(b)}\) gives
\[
        V\equiv 4a^2/\kappa,\qquad U\equiv c_0/\kappa
                 \pmod {p^{t v_p(b)}} .
\]
The two rational constants have disjoint support from \(b\) and are independent: one has strictly positive 2-adic valuation, while the other is odd and unequal to 1.

The fundamental-unit argument in the [quadratic limb theorem](quadratic-power-values-exact-ideal-orders.md) applies without change to \(U\), replacing the fixed norm by \(-C\) and the fixed trace offset by \(2a-\kappa\). Namely, compare \(U\) to \(c_0/\kappa\) at the chosen \(p\)-adic place to bound the power in the fundamental unit. An even power forces the fixed field \(\mathbb Q(\sqrt C)\), which is impossible for large \(t\) by boundedness of the power and growth of the real logarithm. For a fixed odd power the simple polynomial test has nonzero critical-level norm \((2a-\kappa)^2+C=4a^2\), so the fixed polynomial \(S\)-unit argument excludes that power. Hence \(U\) is eventually fundamental.

## Bounded defect and possible small values

Let \(d\) be the order of \([\mathfrak B]\), \(k=2t/d\), \(z=b^d\), and choose a positive generator \(\gamma\) with \(V=\gamma^k U^j\), \(\mathrm N\gamma=\tau z\), \(\tau\in\{-1,1\}\). The real comparison is \(\log V=\log U+O(1)\). Apply Dirichlet approximation to \((j-1)/k\), choosing \(m\ll\sqrt{k}\) and \(q\) with \(|qk-m(j-1)|\ll\sqrt{k}\). Then \(\delta=\gamma^m U^q\) has height \(O_b(t/\sqrt k)\) by the real comparison and its power-of-\(b\) norm. With \(u=qk-mj\), at the fixed unit place,
\[
 \delta^k (4a^2/\kappa)^{-m}(c_0/\kappa)^{-u}
                  \equiv1\pmod {p^{t v_p(b)}} .
\]
This expression is not exactly one by norms, and Yu gives bounded \(k\), just as for the cubic limb.

Fix now a nontrivial possible \(k\) and \(j\). As \(z\to\infty\) the trace of \(\gamma\) is a Laurent expansion from
\[
 V=(4/\kappa)x^2(1+O(x^{-1})),\qquad
 U=(16/C)x^2(1+O(x^{-1})),\qquad
 \gamma^k=V U^{-j},\quad \bar\gamma=\tau z/\gamma .
\]
All expressions have algebraic coefficients in the convergent expansion in \(1/x\).

If \(k=2l\) is even, \(x=z^l\). Choose \(j\in[1-l,l]\). The real pole orders of \(\gamma,\bar\gamma\) in \(z\) are \(1-j,j\), both at most \(l\). The same Subspace Theorem argument as for the cubic limb forces, on any infinite subsequence, the exact trace identity \(\gamma+\bar\gamma=A z^m+B\) for rational constants, \(1\le m\le l\). Indeed the displayed trace expansion has only the leading power and possibly a constant at nonnegative exponents; the real residual is \(O(1/z)\), while the coordinate forms at primes dividing \(b\) cancel the power of \(z\). The resulting rational relation is an analytic identity at infinity. Hence \(\gamma\) is integral over \(\mathbb C[z]\) and belongs to \(\mathbb C(z,Y)\), \(Y^2=P(z^l)\): its \(k\)-th power generates this quadratic function field, since the pole orders at the two infinities are different. The smooth affine coordinate ring \(\mathbb C[z,Y]\) is normal, so \(\gamma=F+GY\) with \(F,G\) polynomials. Pole orders force \(G\) constant and nonzero. Its norm \(F^2-G^2P(z^l)=\tau z\) then forces \(\deg F=l\); with the trace shape \(F=A' z^l+B'\), this is impossible for \(l>1\). For \(k=2\), \(j\in\{0,1\}\); the original field equation gives \(\gamma=\lambda/\sqrt\kappa\) if \(j=0\), or \(\gamma=\lambda\sqrt{c_0}/\beta\) if \(j=1\). Unless the indicated root is rational, the field would be fixed, contradicting the growing fundamental regulator on an infinite subsequence.

If \(k>1\) is odd, \(d\) is even, and put \(w=b^{d/2}\), so \(x=w^k,\ z=w^2\). Choose centered \(j\) to make the pole orders \(2-2j,2j\) at most \(k+1\). If their maximum is at most \(k-1\), the same Subspace argument with parameter \(w\) forces a monomial-plus-constant trace and hence a constant \(G\). The norm has right side \(\tau w^2\), while \(P(w^k)\) has degree \(2k\), giving the immediate contradiction \(\deg F=k\) despite the trace having degree at most \(k-1\).

At the boundary pole order \(k+1\), the only nonnegative powers in the trace expansion are \(w^{k+1}\) and \(w\). Apply the same place-product argument to \((\operatorname{Tr}\gamma,w^{k+1},w,1)\) to get the exact analytic trace \(A w^{k+1}+B w\). The rational plane first allows an added constant, but the expansion then forces that constant to be zero. Thus again \(\gamma=F+GY\) is integral in the smooth affine ring, with \(F=A'w^{k+1}+B'w\) and \(\deg G\le1\). At \(w=0\) the norm has zero constant and \(F(0)=0\), so \(G(0)=0\). Hence \(\gamma^k\) vanishes at both points over \(w=0\). But \(V U^{-j}\) has zero orders \((2k,0)\) there: \(\lambda\bar\lambda=\kappa w^k\), one branch of \(\lambda\) gives the nonzero value \(2a\), and \(\beta\) has constant nonzero norm. This contradicts \(\gamma^k=V U^{-j}\). Thus no odd \(k>1\) persists.

Finally, if either \(\kappa\) or \(c_0\) is a square, \(\lambda/\sqrt\kappa\) or \(\lambda\sqrt{c_0}/\beta\) is a square root of \(V\) or \(V/U\) in \(K\). It is integral, and its ideal is \(\mathfrak B^t\), so \(k\ge2\). The exclusion of all larger \(k\) gives exact order \(t\); otherwise exact order \(2t\) holds eventually.


## Dyadic specialization

For odd \(a\), the same theorem holds at \(x=2^t\) on an attainable residue class \(2x+2a-\kappa\equiv0\bmod C\), replacing \(t\) by \(L=t-2\) in the order statement and taking either split prime above \(2\). Here \(D\equiv1\bmod8\) for large \(t\), and the integral element \(\eta=\lambda/2\) has norm \(\kappa 2^{t-2}\). Set \(V=\eta^2/\kappa\); its ideal is \(\mathfrak p^{2L}\) and at its unit place the limits are \(V\equiv a^2/\kappa,\ U\equiv c_0/\kappa\) with precision \(\gg t\). For \(a>1\) a prime divisor of \(a\) is coprime to \(\kappa c_0\), certifying independence of the two rational constants; for \(a=1\) omit a trivial constant or merge two equal ones. The same \(2\)-adic balancing bounds \(k=2L/d\), and in the even and odd cases substitute \(x=4z^{k/2}\) and \(x=4w^k\) respectively in the hyperelliptic argument. This scalar change does not change the pole orders, smoothness, or the two distinct zero orders over zero. In the \(k=2\) alternatives replace \(\lambda\) by \(\eta\); the square-root criterion is unchanged.

For example, \(a=3,\kappa=7\) gives \(P(X)=X^2-X+9,\ C=35\). At \(t\equiv11\bmod12\) the required residue is \(2^t\equiv18\bmod35\), and the two nonsquare factors \(7,5\) give exact order \(2(t-2)\) eventually. In either base, the exact orders combine with genus theory and the explicit regulator to give the corresponding quartic lower bound up to logarithms for the genus-adjusted parity kernel. This does not establish squarefree infinitude.
