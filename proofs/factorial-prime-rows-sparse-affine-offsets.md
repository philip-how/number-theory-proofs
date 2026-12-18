# Actual factorial factors in sparse affine-power offsets on prime rows

*AI-assisted proof note. The unrestricted fixed-shift case remains open.* This is an unconditional first-power exclusion (so applies to actual singleton squares) in structured endpoint and midpoint prime positions, on **physical prime indices** \(n\).

## The statements

Fix a nonzero integer \(c\), fixed integers \(A\ge1,B\), and a set \(\mathcal Q\) of integer bases \(q\ge2\). Write \(w(q)=1+\log\log(3q)\). Assume
\[
 \sum_{q\in\mathcal Q}\frac{w(q)}{\log q}<\infty .
\]
In particular the bases may be a finite set, or sufficiently thin infinitely many prime bases. Let \(H=X^{1+o(1)}\) (or \(H\le X^{1+o(1)}\)). Except for \(o(X/\log X)\) primes \(X<n\le2X\), no prime \(p>n\) dividing \(n!+c\) has any of the forms
\[
 p=n+1+h,\quad h=Aq^j+B\ge2,\quad q^j\le H;
 \qquad
 p=2n+1\pm2k,\quad k=Aq^j+B\ge1,\quad q^j\le H.
\]
Any fixed finite list of shifts and affine menus can be screened simultaneously. One can take \(H=X^{1+\delta}\) for sufficiently small fixed \(\delta>0\), with simultaneous clearance on a positive lower relative proportion (indeed as close to one as wanted by decreasing \(\delta\)). This does not control unrestricted offsets or ordinary integer \(n\). The assertion across small offsets transfers actual first powers, not just local candidates.

In a second, genuinely all-height version, let an arbitrary menu of pairs \((q,j)\) (distinctness not needed) depend on \(X\). For the endpoint \(p=n+1+q^j\), or the midpoint with \(p=2n+1\pm 2q^j\) when \(q\) is a fixed power of 2 and the shift is thus a power of 2, the relevant intercept has form \(Q^k\pm1\) (base \(Q=q\) or \(Q=2\); exponent \(k=j\) or \(k=j\log_2 q+1\)). For any menus satisfying
\[
 \sum_{(Q,k)\text{ in menu}}\left(1+\log\log(3Q)+\log\log(3k)
   \big(\log\log\log(20k)+\log(2+\log\log(3Q))\big)\right)=o(\log X),
\]
all but \(o(X/\log X)\) prime rows have **no prime candidate at all** at those positions. There is no upper constraint on the intercept or prime. For a fixed base, up to the full effective factorial height ceiling \(j\ll X\log X\), the simpler sufficient condition is a menu of \(o(\log X/(\log\log X\,\log\log\log X))\) exponents selected anywhere. This only handles the chosen sparse menu, not all exponents to the effective ceiling. The all-height proof can also be restricted to any long interval of prime-row length \(\asymp X\).

## Actual factorial markers for short offsets

Endpoint: \(h=p-1-n\). Wilson gives \(n!h!\equiv(-1)^{h+1}\bmod p\), so a hit \(n!\equiv-c\bmod p\) forces \(p\mid c h!\pm1\); both candidate markers are nonzero for \(h\ge2\). Their log height is \(O_c(h\log(h+2))\). The excluded \(h=0,1\) can have identically zero markers for \(c=\pm1\); no claim there.

Midpoint: \(m=(p-1)/2\), \(D_k=(2k-1)!!\). Wilson gives \((m!)^2\equiv(-1)^{m+1}\bmod p\), and at \(n=m+k\), \(n!/m!\equiv D_k/2^k\). At \(n=m-k\), \(m!/n!\equiv(-1)^k D_k/2^k\). A hit \(n!\equiv-c\bmod p\) therefore forces divisibility by one of the fixed markers \(4^k c^2\pm D_k^2\) (upper row) or \(c^2D_k^2\pm4^k\) (lower row). The first type is nonzero by parity, and the second is nonzero because \(D_k\) is odd and is greater than 1 for \(k\ge2\). The only zero lower-row marker is \(k=1,\ c=\pm2\); for it \(p=2n+3\), and the two-prime sieve below gives \(O(X/(\log X)^2)\) prime rows. The nonzero markers have log height \(O_c(k\log(k+2))\).

For each offset and sign, the owner prime \(p>X\) determines at most one \(n\), so \(h,k\le H_0=X/(\log X)^3\) contribute \(O_c(1+h)\) or \(O_c(1+k)\) per offset. For each base, geometric summation over the small affine powers is \(O_{A,B}(H_0)\). Also \(\#\{q\in\mathcal Q:q\le O(H_0)\}=O_{\mathcal Q}(\log X)\) by summability. Thus the entire low branch costs \(O_{\mathcal Q,A,B,c}(X/(\log X)^2)=o(X/\log X)\).

## Two-linear-form sieve and weighted Romanoff mean

For a fixed offset let \(p=an+d\) where \(a=1\) or 2 and \(d\ne0\) is the appropriate affine function of \(q^j\). On a prime row, degenerate local obstructions such as even \(p\) only help. Otherwise the standard Selberg upper-bound sieve for the two linear forms \(n,an+d\) at level \(X^\tau\), fixed sufficiently small \(\tau>0\), gives
\[
 \#\{X<n\le2X:\ n,an+d\text{ prime},\ an+d>n\}
 \ll \frac{X}{(\log X)^2}
       \prod_{\substack{\ell\mid d\\\ell>2}}\left(1-\frac1\ell\right)^{-1}.
\]
Uniformity matters when \(d\) is huge: at odd \(\ell\nmid ad\) the excluded roots are two, at odd \(\ell\mid d,\ell\nmid a\) they coincide; \(\ell\mid a\) is only a fixed constant cost. The ratio of corresponding inverse sieve factors is \((\ell-1)/(\ell-2)\), which differs from \(\ell/(\ell-1)\) by a bounded Euler product. Each squarefree modulus gives interval errors \(O(\rho(d))\) depending only on the number of residue classes; polynomially small sieve levels bound the total error, independent of the intercept height. If the intercept is zero there is at most a fixed-offset degeneracy; in the large-offset applications below it is nonzero. This is the same classic two-form upper sieve as used in the [Ford shifted-primes argument](https://www.ford126.web.illinois.edu/wwwpapers/HR_shift.pdf).

For \(d=A' q^j+B'\) and polynomial-size powers \(q^j\le X^{C}\) with fixed affine coefficients (and \(A'\ne0\)), the singular factor is bounded by
\[
 \ll_{A',B',C}\prod_{\ell\le(\log X)^2,\ \ell\mid d} (1-1/\ell)^{-1},
\]
because the primes above that truncation contribute \(O(\log |d|/((\log X)^2\log\log X))\) to the logarithm. Exclude primes dividing \(A'B'q\) from the variable analysis: \(B'=0\) makes the factor at most the fixed affine primes times \(q/\varphi(q)\), which is bounded for prime bases; for integer bases it contributes \(O(w(q))\) by the standard extremal estimate. In this zero-\(B'\) case summing over exponents incurs \(O(w(q)J)\), so all bounds below still apply. If \(B'\ne0\), primes dividing \(q\) can only divide the intercept when dividing the fixed nonzero \(B'\), and primes dividing \(A'B'\) cost at most a fixed factor. Expand the remaining product by squarefree divisors with weights \(1/\varphi(d_0)\). For \(\gcd(d_0,qA'B')=1\), the congruence \(A'q^j+B'\equiv0\bmod d_0\) is empty or one class of \(j\bmod\operatorname{ord}_{d_0}(q)\). Over any interval of \(J\) consecutive integers \(j\), the resulting mean is bounded by
\[
 O\!\left(J\sum_{\substack{d_0\ {\rm sf}\\(d_0,q)=1}}
   \frac1{\varphi(d_0)\operatorname{ord}_{d_0}(q)}
   +\prod_{\ell\le(\log X)^2}(1-1/\ell)^{-1}\right)
 \ll J w(q)+\log\log X.
\]
Here the weighted [Romanoff](https://www.impan.pl/shop/en/publication/transaction/download/product/82975)-type series follows elementarily: all squarefree \(d_0\) with order at most \(T\) divide \(M_T=\prod_{t\le T}(q^t-1)\); their total \(1/\varphi\)-weight is at most \(M_T/\varphi(M_T)\ll 1+\log(T+2)+\log\log(3q)\), using \(\log M_T\ll T^2\log q\). Dyadic summation with \(1/\operatorname{ord}\) gives \(O(w(q))\). This argument also explains the needed dependence on the base.

For the high offsets \(h,k>H_0\), the exponent interval at base \(q\) has length \(J\ll 1+W/\log q\), \(W=\max(0,\log(H/X))+O_{A,B}(\log\log X)\). Therefore the total singular mass over all bases is at most
\[
 O\!\left(W\sum_{q\in\mathcal Q}\frac{w(q)}{\log q}
       + \#\{q\in\mathcal Q:q\le H\}\log\log X\right).
\]
The count of bases is \(o(\log X/\log\log X)\) for \(H\le X^C\): split a fixed finite initial segment and bound the tail by its weighted reciprocal mean times \(\sup_{q\le H}\log q/w(q)\ll\log X/\log\log X\). The positive-proportion and relative-density-one statements follow. For finite bases the more explicit exceptional bound is \(O_{c,A,B,\mathcal Q}(X(\log(H/X)_++\log\log X)/(\log X)^2)\).

### Why unweighted inverse-log summability is not enough for this proof

The particular high-band singular-mass estimate is genuinely not implied by \(\sum1/\log q<\infty\), even with prime bases. Choose rapidly growing \(B_i\), with \(\sum_i1/\log B_i<\infty\), and \(M_i=\prod_{\ell\le B_i}\ell\). Take a rapidly increasing disjoint sequence of dyadic scales \(X_i\) large enough that \(M_i\le\log X_i\). By the standard Siegel–Walfisz theorem in the progression \(-1\bmod M_i\), there are \(\gg X_i/(\varphi(M_i)\log X_i)\) appropriate primes in \([X_i,2X_i]\); take \(\asymp(\log X_i)/\log B_i\) of them as the \(i\)-th block of bases. Each block's reciprocal-log mass is \(\ll1/\log B_i\), yet each \(j=1\) such \(q\) lies in the high offset band with \(H=2X_i=X_i^{1+o(1)}\), and \(S(q+1)\gg\log B_i\) by Mertens since \(M_i\mid q+1\). Thus the corresponding total singular mass in that high band is \(\gg\log X_i\). This proves the bare assumption does not imply the singular-mass uniformity used in this proof; it does not disprove actual factorial avoidance by another method.

## Uniform singular bounds when the offset may be enormous

For all \(Q\ge2,k\ge1\),
\[
 \frac{Q^k\pm1}{\varphi(Q^k\pm1)}
 \ll 1+\log\log(3Q)+\log\log(3k)
       \big(\log\log\log(20k)+\log(2+\log\log(3Q))\big),
\]
with harmless conventions at 1 and finitely small \(k\). To prove this, every prime in question has order \(d=\operatorname{ord}_\ell(Q)\mid 2k\). The primes of exact order \(d\) divide \(Q^d-1\), hence number \(O(d\log Q/\log(d+1))\), and each is \(1\bmod d\); their reciprocal sum is \(O((\log(d+2)+\log\log(3Q))/d)\) by the crude harmonic bound on the first possible progression elements. For \(d\le D\), collect them in \(\prod_{d\le D}(Q^d-1)\), whose Euler factor product is \(O(1+\log D+\log\log(3Q))\) by the extremal ratio bound. For \(d>D\), choose \(\epsilon=1/(2\log\log(3k))\) for large \(k\). The Euler product for \(\sum_{d\mid2k}d^{-1+\epsilon}\) is \(\ll(\log\log(3k))^{C_1}\): split prime factors at \((\log(3k))^2\); below it the factors cost \(O(1/\ell)\), above it the total is bounded since there are \(O(\log k/\log\log k)\) prime divisors. Taking \(\log D=C_2\log\log(3k)\log\log\log(20k)\) with sufficiently large absolute \(C_2\) gives \(\sum_{d\mid2k,d>D}\log(d+2)/d=O(1)\); also \(\sum_{d\mid2k,d>D}1/d\ll1/\log D\). More carefully, this only bounds the total reciprocal sum on the large-order primes by \(O(1+\log\log Q/\log D)\). To obtain the displayed **linear** bound uniformly in \(Q,k\), add \((4/\epsilon)\log(2+\log\log(3Q))\) to the displayed choice of \(\log D\). Then the Rankin tail including the \(\log\log Q\) factor is \(O(1)\). With this choice the clean uniform bound is
\[
 \ll 1+\log\log(3Q)+\log\log(3k)
       \big(\log\log\log(20k)+\log(2+\log\log(3Q))\big).
\]
For fixed \(Q\) this is the original claimed strength. For arbitrary moving bases use the latter expression in the all-height menu condition, not the smaller unqualified expression at the beginning. The exponent proof is direct: the tail \(\sum_{d>D}(\log(d+2)+\log\log(3Q))/d\ll \epsilon^{-1}(1+\log\log(3Q))D^{-\epsilon/2}\sum_{d\mid2k}d^{-1+\epsilon}\), and the displayed choice makes it bounded. Combining the small-order Euler product with \(\exp(O(1))\) from the tail yields the ratio bound. Apply the same two-linear-form sieve to all prescribed exponents. For fixed bases it gives the all-height stated sparse cutoff without any factorial input.

## Comparison

The earlier [endpoint/midpoint square-strip proof](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-central-wilson-square-strip.md) and [polynomial-width anchor bounds](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-polynomial-width-jacobi-anchors.md) already supply dense short-window exclusions and the basic Wilson marker mechanics. The new part is a splice to **large exponentially spaced offsets on prime physical rows**, using weighted Romanoff control of the two-prime sieve over short exponent intervals, with an all-height selected-menu version and the weighted infinite-base extension. No generic factor exclusion or claim of priority.


## Two-prime smooth offsets

For fixed distinct odd primes \(q_1,q_2\), one can clear the two unshifted bands simultaneously for every \(\{q_1,q_2\}\)-smooth offset greater than 1 in the above height range, on a positive relative proportion of prime \(n\). Choose the fixed reduced CRT class \(n\equiv -1\bmod q_1\), \(2n\equiv-1\bmod q_2\). Every offset divisible by both primes makes the endpoint prime candidate divisible by \(q_1\) and each midpoint candidate divisible by \(q_2\); candidates are larger than these fixed primes. The remaining offsets are pure powers, handled by the theorem even after restriction to this fixed reduced class (the exceptional estimate is absolute on the whole dyadic block). For \(H=X^{1+\delta}\), choose \(\delta>0\) small in terms of this progression as well as the other fixed parameters. More generally this divisibility rule clears any smooth offset whose support meets both sides of such a fixed allocation of odd primes to the endpoint and midpoint conditions.
