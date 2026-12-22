# Quantitative all-colour exponent-lifting laws and actual prime ranks

22 December 2026. This extends the [qualitative joint ordinary-square avoidance law](fermat-simultaneous-ordinary-square-avoidance.md) and the [finite-coordinate law for actual prime orders](dyadic-squarefree-order-prime-density.md). The extension gives a quantitative joint total-variation law for odd integers, and a full joint law with all fixed logarithmic moments for the odd parts of actual prime orders. The proof is unconditional, using Tenenbaum's and Ford's published probabilistic prime-factor results and classical Chebotarev. These are exponent-lifting laws: no intrinsic Wieferich square is excluded, and the fixed-shift squarefree-infinitude question remains unresolved.

## 1. The variables

For an odd prime \(q\), write \(\mathrm{ord}_q(2)=2^{e_q}d_q\) with \(d_q\) odd. For odd \(m\) and \(s\ge0\), define
\[
 G_s(m)=\prod_{\substack{q:\,e_q=s+1\\d_q\mid m}}q^{v_q(m)},\qquad G(m)=\prod_{s\ge0}G_s(m).
\]
A factor is nontrivial only when \(qd_q\mid m\). The disjoint colours give \(G(m)\mid m\). By lifting the exponent this records the *additional* valuation of \(q\) in \(2^{2^s m}+1\) due to divisibility of \(m\) by \(q\). The intrinsic valuation \(v_q(2^{q-1}-1)\) is separate. We allow all primes in this definition; restricting the products to ordinary non-Wieferich primes yields the ordinary-only tuple and the corresponding square-root parts.

**Theorem 1.** If \(m\) is uniform among odd integers at most \(X\), the entire vector \((G_s(m))_{s\ge0}\) has total-variation distance at most
\[
 \exp[-(1/2-o(1))\sqrt{\log X\log\log X}]
\]
from its infinite product-model law. In the model the input valuations \(V_q\) are independent with \(\Pr(V_q\ge j)=q^{-j}\). The same error holds conditional on squarefree odd \(m\), in which case the model coordinates are independent Bernoulli with probability \(1/(q+1)\). This bound also applies to the ordinary-only tuple and any deterministic statistic of these tuples. All fixed logarithmic moments converge.

**Theorem 2.** Let \(P\) be uniform among odd primes at most \(X\), and \(D=d_P\). The all-colour tuple \((G_s(D))\) converges in total variation to the model with independent \(\Pr(V_q\ge j)=q^{2-j}/(q^2-1)\), \(j\ge1\). It can be conditioned on any fixed \(e_P=e\), or also on squarefree \(D\); the conditional squarefree model has independent Bernoulli probabilities \((q-1)/(q^2-2)\). Uniformly for \(1\ll T\le\log X\), its genuine prime-order input satisfies
\[
 \Pr_X(\log G(D)>T)
 \le \exp[-(1/2-o(1))\sqrt{T\log T}]+O_A((\log X)^{-A})
\]
for every fixed \(A>0\). Hence all fixed logarithmic moments converge, including under the stated conditioning. No quantitative rate for Chebotarev is needed for the full-law convergence itself.

## 2. Uniform contributor tail

The earlier all-colour estimate can be slightly sharpened:
\[
             \sum_{q>Y}\frac{1}{qd_q}\ll Y^{-1/2}.
\]
For \(q\in[T,2T]\), fix odd rank \(d\) and let \(h=2^e d\). The number of primes with exact order \(h\) is \(O(h/\log T)\), since they divide \(2^h-1\); they also satisfy \(q\equiv1\pmod h\). For \(h\le T^{3/4}\), Brun–Titchmarsh gives \(O(T/(\phi(h)\log T))\). Summing the minimum of the two bounds over the geometric sequence in \(e\) gives \(O(\sqrt{Td/\phi(d)}/\log T)\) for each \(d\), by \(\phi(h)\ge h\phi(d)/(2d)\). For \(h>T^{3/4}\), the trivial progression count summed in \(e\) is \(O(T^{1/4})\). Weight the bounds by \(1/(Td)\) and sum over \(d\le\sqrt T\), using \(\sum_{d\le Z}\sqrt{d/\phi(d)}/d\ll\log(2Z)\) (from \(\sum_{d\le Z}d/\phi(d)\ll Z\) by the elementary divisor expansion). The remaining ranks \(d>\sqrt T\) have total mass \(O(T^{-1/2}/\log T)\) directly. Sum over dyadic bands. This includes all colours and even \(e=0\).

For uniform odd integers the probability of any contributor \(q>Y\) is bounded by twice this sum, since \(qd_q\) is odd. In the independent geometric model it is bounded by the sum itself. In particular the model products are finite almost surely, even simultaneously over every colour.

## 3. Joint TV for integer inputs

The tuple truncated to contributors \(q\le Y\) is a deterministic function of the input valuations through \(Y\), since \(d_q<q\). Tenenbaum, [*Crible d'Ératosthène et modèle de Kubilius*](https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf), Number Theory in Progress (1999), Theorem 1, (1.5) and (1.13), bounds the total-variation distance of the complete small-prime valuation pattern by
\[
 O_\epsilon(\rho(u)2^{(1+\epsilon)u}+X^{-1+\epsilon}),\qquad u=\log X/\log Y,
\]
where \(\rho\) is Dickman's function. The full pattern is equivalently encoded by the small-prime part of the integer. Conditioning on \(V_2=0\) costs a bounded factor. For squarefree odd input also condition on \(V_q\le1\) through \(Y\). This event has uniformly positive probability in the product model and hence in the integer model. Replacing truncated squarefreeness by the full condition costs \(O(1/Y)\) in both models by the sum of probabilities of large squares. The conditional contributor-tail bounds retain bounded-factor constants.

The triangle inequality and contraction under deterministic maps now give total-variation error
\[
 O_\epsilon(\rho(u)2^{(1+\epsilon)u}+X^{-1+\epsilon}+Y^{-1/2}).
\]
Choose \(\log Y=\sqrt{\log X\log\log X}\); since \(\log\rho(u)=-(1+o(1))u\log u\), the claimed rate follows.

For logarithmic moments, the prior smooth-part argument applies to \(G\) itself, not only to ordinary square-root parts. The \(t\)-moment of the \(Y\)-smooth part of a uniform odd integer is at most twice the independent geometric moment
\[
              \prod_{3\le q\le Y}\frac{1-1/q}{1-q^{t-1}}
\]
by nonnegative divisor expansion. For \(0<t\le1/4\) its logarithm is \(O(e^{t\log Y})\), using \(\sum_{q\le Y}(q^t-1)/q\ll e^{t\log Y}\) by Chebyshev and partial summation. Taking \(\log Y=\sqrt{T\log T}\), \(t\log Y=\log(T/\log Y)\), gives
\[
 \Pr(\log G>T)\le O(Y^{-1/2})+\exp(-tT+O(e^{t\log Y}))
 \le \exp[-(1/2-o(1))\sqrt{T\log T}].
\]
This uniform tail and total variation imply convergence of all fixed logarithmic moments. Conditioning on squarefree odd inputs preserves the estimate up to bounded factors.

## 4. Actual odd parts of prime orders

The [finite-coordinate Chebotarev calculation](dyadic-squarefree-order-prime-density.md) gives the stated distribution of \(V_q=v_q(D)\), independent over odd primes and jointly with \(e_P\). In the model \(V_q\) is stochastically dominated by the shifted-prime variable \(W_q\) with tail \(1/\phi(q^j)\). For actual primes a contributor requires \(qd_q\mid D\mid P-1\). For \(Y<q\le X^{1/3}\), Brun–Titchmarsh relative to \(\pi(X)\) bounds the probability by \(O(1/\phi(qd_q))\); for larger \(q\), count positive multiples to obtain \(O(\log X/(qd_q))\). The tail in §2 and \(q/\phi(q)\ll\log\log(3q)\) give
\[
    \Pr_X(\text{any contributor }q>Y)
   \ll Y^{-1/2}\operatorname{polyloglog}(3Y)+X^{-1/6}\log X.
\]
In the independent model the analogous first term follows by dominance. Truncated joint laws converge by finite-dimensional Chebotarev, cutting off each valuation first if necessary using its geometric upper tail; the uniform contributor-tail estimate then proves full total-variation convergence. The squarefree condition on \(D\) passes to the full law using the same splitting on \(q^2\mid P-1\), with tail \(O(1/Y+X^{-1/3}\log X)\). The limiting conditioning probabilities are positive by the earlier calculation.

It remains to verify the moment bound without assuming a uniform Chebotarev theorem. On no contributor above \(Y\), \(G(D)\) divides the \(Y\)-smooth part of \(P-1\). Ford, [*Poisson approximation of prime divisors of shifted primes*](https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf), Theorem 1 with shift \(-1\) and hypothesis Z(\(\gamma\)) for any fixed \(\gamma<1/2\) (Bombieri–Vinogradov), approximates the full shifted-prime valuation tuple by independent \(W_q\) in TV with error
\[
 O_{\alpha,A}(e^{-\alpha u\log u}+(\log X)^{-A}),\quad u=\log X/\log Y,\quad 0<\alpha<\gamma.
\]
The geometric sum of the tails gives
\[
 \mathbf E q^{tW_q}=1+\frac{q^t-1}{(q-1)(1-q^{t-1})}.
\]
Thus the product of these moments has logarithm \(O(e^{t\log Y})\) for the same range \(0<t\le1/4\). Choose \(\log Y=\sqrt{T\log T}\) for \(T\le\log X\), and the same \(t\) as above. Then \(Y\le X^{1/3}\) for large \(X\), while \(u\log u\gg\sqrt{\log X\log\log X}\). The contributor-tail bound plus the moment bound transferred via Ford proves Theorem 2. Since \(\log G(D)\le\log X\), take \(A>k+1\) to integrate the error for each fixed kth moment, proving uniform integrability. Conditioning on a fixed \(e\) or the additional squarefree condition costs a bounded factor, and the exact conditional model law follows from the earlier independence calculation.

## 5. High-colour expected defect

Uniformly in the integer-input sample,
\[
         \mathbb E\log G_s(m)\ll (s+1)^2 2^{-s}.
\]
Indeed at a fixed odd rank \(d\) and colour \(s\), at most \(M\ll 2^s d\) eligible primes divide \(2^{2^s d}+1\). They have the form \(q=1+2^{s+1}dk\). The sum of \(\log q/q\) over them is bounded by the corresponding first \(M\) such integers because the function decreases for \(q\ge3\). The contribution to the expectation is at most a constant times
\[
 \frac{2^{-s}}{d^2}\sum_{k\le M}\frac{\log(2^{s+1}dk)}k
 \ll\frac{2^{-s}(1+s+\log d)^2}{d^2}.
\]
The geometric extra-valuation factors are bounded since \(\mathbf E[v_q(m)1_{d\mid m}]\ll 1/(d(q-1))\). Summing over \(d\) proves the result. Consequently the high-colour tail of expected log defect through all \(s\ge S\) is \(O((S+1)^2 2^{-S})\).

The intrinsic repeated primitive factor at a Wieferich prime is unchanged by these distribution results. In particular the law of exponent lifting does not identify the missing square-free primitive rank.
