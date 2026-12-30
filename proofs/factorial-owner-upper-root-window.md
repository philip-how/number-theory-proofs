# A reciprocal-density height window for Wilson endpoint square owners, with classical abc

_AI-assisted proof note. Independently checked within the research workflow; not external peer review._

This note extends [the reciprocal-summable low-owner corridor](factorial-owner-summable-root-corridor.md) in the opposite direction. It uses the named classical rational abc input in addition to a sparse actual square-owner bank. The conclusion is a height window for almost all prime sources in reciprocal prime measure, not an exclusion of arbitrary square owners.

Let C be a fixed finite set of nonzero signed squarefree integers, e≥2 fixed, and S a selected bank of actual exterior p^e owners of these shifts, as in the preceding note. Write u=log p,t=log u,w=t²/u and B(T)=∑_{p∈S,t≤T}w. Assume B(T)=O(T), and assume classical rational abc (the named independently checked input used in [radical-deficit accounting](factorial-radical-deficit-checked-abc.md), rather than a new proof of abc here). For every fixed κ>0, our per-prime claim is
$$
 \sum_{\substack{n<p,\ c\in C,\ p^e\mid n!+c\\
                   n\le u\exp(\kappa\sqrt t+O(1))}}\frac1n
 \le\left(\frac{|C|\kappa^2}{2e}+o(1)\right)\frac{t}{u}.\tag{1}
$$
The bounded additive term in the upper cutoff exponent may be any fixed bounded function of p. The o(1) is as p→∞ for fixed κ,C,e and bound on that function.

## 1. An elementary early fibre bound at stretched-logarithm span

Fix a single c∈C, omit primes dividing c, put v=e u and logarithmic h threshold \(\ell=\log(v/x)-2\), where x=log X. For any X obeying
$$
 eu/t\le X\le u\exp(\kappa\sqrt t+O(1))
$$
let A_p(X) count the physical contacts n≤X to that c. We have
$$
 A_p(X)\le \frac{X(x-\ell)}{v-O(1)}
 +O_{e,\kappa}\!\left(1+\sqrt{Xx/u}\right).\tag{2}
$$
For the proof, each consecutive contact gap h yields an integer product P_h(n)=∏_{n<j≤n+h}j≡1 mod p^e. It exceeds 1, hence h≥v/x. Any two different disjoint contact-gap products in [1,X] are distinct integers. Indeed v₂(P_h)=h+O(log X), so equality would force the two lengths to differ by O(x). For ordered disjoint starts a<b, and m the smaller length, the logarithmic ratio of their first m factors is at least m(b−a)/X≥m²/X. This is ≫x², since x∼t and m≥v/x, while X≤u exp(O(√t)). The extra factors from the O(x) length difference can only contribute O(x²) to that logarithm, contradiction. These are the same elementary common-factorial comparisons as in [the endpoint distance note](factorial-wilson-endpoint-chain-distance.md), now uniformly at this longer span.

Retain gaps of length ≤L0=ceil(sqrt(Xv/x)), discarding at most X/L0. Sort their lengths h₁≤...≤h_m. The nonzero difference of any two successive retained products is divisible by p^e h_{i-1}!, as p>X for large p. Taking logarithms and using \(\log(h!)\ge h(\log(v/x)-2)\) for h≥v/x gives
$$
 v\le xh_i-\ell h_{i-1}+O(1).
$$
Sum over i=2,...,m. Since ∑h_i≤X, x−ell>0 in the specified range, and h_m≤L0, this gives \((m-1)(v-O(1))\le X(x-\ell)+O(xL0)\). Accounting for discarded gaps and the first contact proves (2). Constants are uniform for X in this range. No abc was used in (2).

## 2. Removing the very earliest contacts by classical abc

The fixed-shift abc inequality gives, uniformly for c∈C,
$$
 (e-1)\log p\le \log((n!+c)/\operatorname{rad}(n!+c))
 =o(n\log n)\tag{3}
$$
at actual p^e owners. This standard deduction is also explicitly proved in the cited radical-deficit note. It suffices to use the qualitative rate in (3); no effective threshold is needed.

Choose arbitrary fixed M>e. For sufficiently large p, no contacts counted in (1) can have n<M u/t. Indeed \(\log n\le t+O(\sqrt t)\) throughout that window, and n→∞ uniformly for such contacts (since \(|n!+c|\ge p^e\)); equation (3) implies n/(u/t)→∞ uniformly. Put \(Y_0=M u/t\), \(Y_1=u\exp(\kappa\sqrt t+O(1))\). On Y₀≤X≤Y₁ we have x∼t, and
$$
 x-\ell=\log(X/u)+\log t+O_e(1).
$$
There are no contacts below Y₀ for sufficiently large p. By summation by parts over [Y₀,Y₁], their reciprocal weight is bounded by
$$
 A_p(Y_1)/Y_1+\int_{Y_0}^{Y_1}A_p(X)\frac{dX}{X^2}.
$$
Apply (2). The leading entropy term in the integral is at most
$$
 \begin{aligned}
 &\frac1{eu-O(1)}
 \int_{\log(Y_0/u)}^{\log(Y_1/u)}
             (z+\log t+O_e(1))\,dz\\
 &\hspace{1cm}=\left(\frac{\kappa^2}{2e}+o(1)\right)\frac t u,
 \end{aligned}
$$
since the top endpoint is κ√t+O(1) and the lower endpoint is log M−log t. The endpoint A_p(Y₁)/Y₁ is o(t/u). The integral of the error in (2) is at most
$$
 O_{e,\kappa}\!\left(Y_0^{-1}+\sqrt{t/u}\,Y_0^{-1/2}\right)
 =O_{e,\kappa}\!\left(\frac{t}{Mu}+\frac{t}{\sqrt M\,u}\right).
$$
First let p→∞ at fixed M, then send M→∞. This establishes the claimed single-label coefficient κ²/(2e); summing over C proves (1). In particular if the upper cutoff Y₁ satisfies \(\log(Y_1/u)=o(\sqrt t)\) and Y₁≤u exp(O(√t)), the reciprocal weight in (1) is o(t/u) by applying (1) for arbitrarily small fixed κ. This conclusion depends on removal of the first contacts by (3).

## 3. Actual target height: prime endpoints and a general row set

For fixed κ>0, consider all selected physical incidences (n,c,p) with n≤X and
$$
 \log p\ge n\exp(-\kappa\sqrt{\log n}).\tag{4}
$$
Condition (4) implies \(\log n-t\le\kappa\sqrt{\log n}\), and solving this quadratic inequality in √log n gives \(\log(n/u)\le\kappa\sqrt t+O_\kappa(1)\). Hence (1) applies to all these incidences for any p. Also any such actual contact has p^e≤|n!+c| so t≤log X+O(loglog X) throughout n≤X. If \(\limsup B(T)/T\le C_0<\infty\), then partial summation yields
$$
 \limsup_{X\to\infty}\frac1{\log\log X}
 \sum_{\substack{n\le X,\ c\in C,\ p\in S\\n<p,\ p^e\mid n!+c\\
                           \log p\ge n e^{-\kappa\sqrt{\log n}}}}
 \frac1n
 \le \frac{|C|\kappa^2 C_0}{2e}. \tag{5}
$$
Indeed (1) bounds each target by \((|C|\kappa^2/(2e)+o(1))w/t\), and \(\sum_{t\le T}w/t\le(C_0+o(1))\log T\). Initial primes contribute finite weight and the uniform o(1) terms are absorbed by first omitting all primes below a sufficiently large fixed t. As in (1), replacing κ√log n by any nonnegative \(o(\sqrt{\log n})\) in the exponent of (4) gives aggregate o(loglog X).

For C={−1,1}, e=2, and eventual nonsquarefreeness at both fixed signs, let S cover the two families. Outside a set of prime sources q of finite reciprocal sum (including q∈S), both endpoints n=q−1,+1 and n=q−2,−1 have distinct selected owners p,r>q, by Wilson and their linear identity from the preceding note. The q weight 1/q is at most 1/n, so (5) also bounds endpoint edges with high target log p≥q exp(−κ√log q): since \(x\mapsto x\exp(-\kappa\sqrt{\log x})\) is eventually increasing, that condition is stronger than (4) at n=q−i. Counting any source incident to a high edge at most once only decreases the bound. The set of prime sources with at least one such high target therefore has upper reciprocal-density proportion at most \(C_0\kappa^2/2\). In particular for any fixed 0<β<1/2, both selected targets satisfy
$$
 \log p,\log r<q\exp(-(\log q)^\beta)
$$
on a set of reciprocal-density one among prime sources: apply the o(√log q) variant (or (5) with arbitrary fixed κ and let κ↓0).

Combining the preceding note's lower corridor, under the sparse-bank and classical abc assumptions, eventual failure of both signs implies for every positive diverging function g(q) and every 0<β<1/2, on a reciprocal-density-one set of source primes q the two distinct larger selected targets obey
$$
 \boxed{\ \frac{q^{1/3}\log q}{g(q)}<\log p,\log r<
              q\exp(-(\log q)^\beta).\ }\tag{6}
$$
A fixed-coefficient version gives a lower reciprocal-density proportion at least
$$
 1-C_0\left(\frac{4\pi K_2}{\sqrt3}\lambda+\frac{\kappa^2}{2}\right)
$$
on which both targets satisfy \(\lambda q^{1/3}\log q<\log p,\log r<q e^{-\kappa\sqrt{\log q}}\), for fixed λ,κ>0 and K₂ as in the preceding note. A negative lower proportion is vacuous.

These are actual two-sided height restrictions, but the window is wide; the conclusions do not iterate on a sparse selected bank, and do not imply fixed-shift squarefree infinitude.


## 4. Quantitative exceptional weight and a stationary-bank natural prime version

The stronger, explicitly named rational abc comparator used in the cited [radical-deficit note](factorial-radical-deficit-checked-abc.md) gives at fixed shifts
$$
 \log\frac{n!+c}{\operatorname{rad}(n!+c)}
 \le (12\log 2+o(1))\frac{n\log n}{\log\log n}.\tag{7}
$$
Here \(n!+c>0\) for all sufficiently large n. This is the independently checked Alpöge–Anonymous–Claude rational inequality applied as in that note; it is an additional named input, not an unconditional proof supplied here.

Fix 0<β<1/2 and choose β<γ<1/2. In the proof of (1), use the upper cutoff \(Y_1=u\exp(t^\gamma)\), and the stronger lower cutoff \(Y_0=a u\log t/t\), where a>0 is a sufficiently small fixed constant depending on e. Indeed (7) combined with (e−1)u≤the deficit gives that lower cutoff for every sufficiently large p: throughout contacts in the window, log n=t+o(t) by the trivial size bound and the upper cutoff, and loglog n=log t+o(1). The same integration of (2) now gives, over all fixed labels,
$$
 \sum_{\substack{n<p,\ c\in C,\ p^e\mid n!+c\\n\le u e^{t^\gamma}}}\frac1n
 \ll_{C,e,\gamma}
 \frac{t}{u\sqrt{\log t}}
 +\frac{t^{2\gamma}+(\log t)^2}{u}.\tag{8}
$$
The first term is the integrated square-root and constant errors, since \(Y_0^{-1}\ll t/(u\log t)\) and \(\sqrt{t/u}Y_0^{-1/2}\ll t/(u\sqrt{\log t})\); the entropy integral is bounded by the second term. The endpoint error at \(Y_1\) is smaller. Under \(B(T)=O(T)\), the sum of the second term over the selected bank converges: after factoring w it is bounded by a constant times \(w/t^{2-2\gamma}\) plus \(w(\log t)^2/t^2\), both summable by partial summation. The first term summed for t≤T is \(O(\sqrt{\log T})\) by partial summation of \(w/[t\sqrt{\log t}]\). Thus the actual incidence weight up to X of contacts with
$$
 \log p\ge n\exp(-(\log n)^\beta)
$$
is \(O_{C,e,\beta}(\sqrt{\log\log X})\), with constants also depending on the bank envelope. Indeed those contacts satisfy the cutoff in (8), by the same elementary inversion as above and γ>β. Likewise the exceptional prime-source reciprocal weight for either Wilson endpoint above that upper target threshold is \(O_\beta(\sqrt{\log\log X})\), under the stated two-sign assumptions. The lower exception set for the denominator \((\log\log q)^{1+\epsilon}\) already has convergent reciprocal sum by the preceding note. These quantitative bounds are conditional on the named comparator and on the bank envelope.

A different stronger assumption on the bank improves the reciprocal-density conclusions to **natural prime density** in every dyadic source interval. Namely suppose, in addition to classical abc, the selected bank has
$$
 V(U):=\#\{p\in S:\log p\le U\}=O(U/(\log U)^2). \tag{9}
$$
No implication from merely \(B(T)=O(T)\) to (9) is asserted. The two-sided window (6) then holds for all but \(o(X/\log X)\) prime sources q∈[X,2X], for every g(q)→∞ and fixed 0<β<1/2, under eventual failure of both signs.

For the lower threshold, for any fixed λ>0 all sufficiently large q with a below-threshold target log p≤q^{1/3}log q/g(q) have log p≤λ(2X)^{1/3}log(2X). The physical root bound (6) of the preceding note and (9) give \(O(\lambda X/\log X)\) such sources in [X,2X], uniformly in fixed λ, for sufficiently large X (the bank asymptotic bound's constant is independent of λ). Let λ↓0.

For the upper threshold, put s=log X, \(U_0=X e^{-s^\beta}\). The monotonicity of \(x e^{-(\log x)^\beta}\) for large x ensures that any high target of a source q∈[X,2X] has u≥U₀. Classical abc and n≤2X give a uniform upper cap \(u\le U_1=o(Xs)\) for such square owners, by (3). If \(U_1<U_0\) there is nothing to prove. Otherwise for all u∈[U₀,U₁] we have t=log u∼s, with
$$
 s-s^\beta\le t\le s+\log s+O(1).
$$
Set the row cutoff in (2) to 2X. Its hypotheses hold uniformly: the lower bound \(eu/t\le2X\) follows from \(U_1=o(Xs)\), and the upper stretched-log span follows from \(2X/u\le 2e^{s^\beta}\) and β<1/2. Summing (2) over the fixed labels, with \(C'\) a sufficiently large fixed constant, gives each target at most
$$
 O\left(1+\frac{X(s-t+\log s+C')}{u}+\sqrt{\frac{Xs}{u}}\right)
$$
physical incidences of n≤2X. Sum this over the selected bank in [U₀,U₁]. By (9), \(V(u)\ll u/s^2\) uniformly there. The constant term costs \(O(U_1/s^2)=o(X/s)\). The square-root term costs
$$
 O\left(\sqrt{Xs}\int_{[U_0,U_1]} u^{-1/2}\,dV(u)\right)
 \ll\frac{\sqrt{XsU_1}}{s^2}=o(X/s),
$$
using partial summation with the increasing endpoint included and negative lower-end term discarded. For the entropy term, \(f(u)=(s-\log u+\log s+C')/u\) is positive and decreasing in the stated interval for large X. Partial summation similarly gives
$$
 \begin{aligned}
 X\int_{[U_0,U_1]} f(u)\,dV(u)
 &\ll \frac X{s^2}\left[
      s-\log U_1+\log s+C'
      +\int_{U_0}^{U_1}(s-\log u+\log s+C'+1)\frac{du}{u}\right]\\
 &\ll \frac X{s^2}(s^\beta+\log s)^2
 =o(X/s),
 \end{aligned}
$$
since β<1/2. Thus even counting every high-target incidence rather than just selected prime endpoint sources costs o(X/s). Finally the sources q∈S are only \(V(\log(2X))=O(\log X/(\log\log X)^2)=o(X/\log X)\). Wilson's identity forces two distinct larger selected owners for every remaining sufficiently large prime source. The prime number theorem finishes the natural-density assertion.

The stronger bank envelope (9) is not known for the actual square-owner bank; this result cannot be used as an unconditional natural-density statement, or as a bound on all chains within S.
