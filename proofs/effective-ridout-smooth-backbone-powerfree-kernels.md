# Effective power-free kernels near smooth backbones, without abc

*AI-assisted proof note. This uses the independently verified effective Ridout theorem, not abc. It does not assert squarefreeness. The checked abc bound gives a stronger exponent where both inputs apply.*

Fix \(d\ge2\) and \(\delta>0\) with \(\delta<1-1/d\). If \(N\to\infty\) with \(\log\operatorname{rad}N=o(\log N)\), then uniformly for integer shifts
\[
                  0<|s|\le N^{\,1-1/d-\delta},
\]
the \(d\)-free part \(D\) of \(N+s\) is at least \(N^{c_{d,\delta}}\) for an effective positive constant. In particular this holds for \(N=n!\), including for every fixed nonzero shift. The admissible shift exponent is sharp up to an arbitrarily small loss: the next integer \(d\)-th power after \(N\) is within \(O_d(N^{1-1/d})\), with \(d\)-free part 1.

## Reduced denominator and local product

Write \(N=UQ^d\) and \(N+s=DY^d\) with \(U,D\) \(d\)-free positive integers. Let \(g=\gcd(Y,Q)\) and \(x/q=(Y/g)/(Q/g)\). Then \(g^d\mid s\), so
\[
 \log q\ge\frac{\log N-\log U-\log |s|}{d},\qquad
 \log U\le(d-1)\log\operatorname{rad}N.
\]
Put \(\alpha=(U/D)^{1/d}\). Factor the difference of \(d\)-th powers, retaining the positive summand \(\alpha^{d-1}\) in the factor, to get
\[
     |x/q-\alpha|\le |s|D^{-1/d}U^{-(d-1)/d}Q^{-d}.
\]
Use \(S\) consisting of the primes of \(N\). Every prime of \(q\) lies in \(S\), and coprimality gives \(\prod_{\ell\in S}|x|_\ell|q|_\ell\le1/q\). Thus for any \(0<\eta<d\delta\), the product of the real error and these local factors, divided by \(q^{-2-\eta}\), is at most
\[
 |s|D^{-1/d}U^{-(d-1)/d}Q^{-(d-1-\eta)}g^{-1-\eta}
 \le |s|N^{-(d-1-\eta)/d}=o(1).
\]
If \(\alpha\) is rational, \(U=D\) by \(d\)-freeness, and the nonzero difference of the integer powers \(Y^d,Q^d\) gives \(|s|\gg_d N^{1-1/d}\), a contradiction.

## Use of the effective threshold

For irrational \(\alpha\), its primitive minimal polynomial over the integers divides \(D T^d-U\). Its degree is at most \(d\) and its coefficient norm is at most \(2^d\max(U,D)\): its leading coefficient divides \(D\) and all the roots of the ambient polynomial have absolute value \(\alpha\). Choose \(\eta=1/(t+1)<d\delta\) for an integer \(t\), as in the precise [EffectiveRidout statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/EffectiveRidout.lean), independently checked in [row 15 of the verification](https://math.mit.edu/~drew/alpoge-anon-claude/). The small product just proved forces
\[
        \log q\ll_{d,\delta} 1+\log D+\log U+\log\operatorname{rad}N ,
\]
because the sum of the logs of the designated primes is exactly \(\log\operatorname{rad}N\). In particular this is effective and uniform even as the prime set varies with \(N\). The denominator estimate gives \(\log q\gg_d\log N\) in the stated range, while the terms involving \(U\) and \(\operatorname{rad}N\) are \(o(\log N)\). This proves the conclusion.

For the factorial application \(\log\operatorname{rad}(n!)=\vartheta(n)=O(n)=o(\log n!)\). Thus, for example, at \(d=2\) every nonzero shift of magnitude at most \((n!)^{1/2-\delta}\) has parity kernel at least \((n!)^{c_{2,\delta}}\). A square-dividing prime is accordingly at most a constant times \((n!)^{(1-c_{2,\delta})/2}\). This rules out part of the extreme upper range, not the general isolated square-owner range.

## Private prime mass on short factorial blocks

Fix a finite menu of distinct nonzero integer shifts and \(d\ge2\). On every interval \(I=[X,X+H]\cap\mathbb Z\) with \(H\le c\sqrt X\) for sufficiently small fixed \(c>0\), **every** labeled row \(n!+s\) has \(\gg X\log X\) log mass of primes whose valuations are nonzero modulo \(d\) and which divide no other labeled row of the block. This uses the effective Ridout deduction above, not abc. For \(d=2\) these are actual odd-valuation primes.

In fact, for labels \((n,s),(m,t)\) with \(m\ge n\), every common prime divides
\[
                   t-s\prod_{j=n+1}^{m} j .
\]
It is nonzero for distinct labels and large \(X\), using \(t-s\ne0\) when \(m=n\), and the growing factorial multiplier otherwise. Its log size is \(O(1)+(m-n)\log(2X)\). Thus a single label loses only \(O((H+1)^2\log X)\) log weight to all common primes, with a fixed-menu constant. The \(d\)-free kernel carries \(\gg X\log X\) weight by the theorem, and each nonzero residual exponent is at most \(d-1\). Hence the remaining **unweighted** prime log mass is still \(\gg X\log X\), by taking \(c\) small. The argument also works on any selected sparse set of rows whose sum of distances from each retained row is small enough compared to \(X\).

Chebyshev's bound then permits a distinct private choice \(p\gg X\log X\) for every label. Across a whole block the private prime sets are disjoint, so the total log mass of their primes up to \(Y\) is \(O(Y)\). This permits \(p>Y\) on all but \(O(Y/(X\log X))\) labels, in particular on relative density one of the labels when \(Y=o(|I|X\log X)\). Thus on blocks of length comparable to \(\sqrt X\), almost all labels have private primes above \(X^{3/2}\log X/f(X)\) for any positive \(f(X)\to\infty\), whenever this requirement is nontrivial. This complements the elementary [short-block squareclass independence and matching](factorial-short-block-squareclass-independence.md); the stronger prime-size and privacy statements here use the checked effective input. The chosen primes are not necessarily private outside the block, nor necessarily valuation one.
