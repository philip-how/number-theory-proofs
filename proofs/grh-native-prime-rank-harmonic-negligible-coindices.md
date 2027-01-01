# GRH prime-rank sieve excludes all harmonically negligible coindex catalogues, without smoothness

Extension of the [prime-rank native sieve](grh-prime-rank-native-owner-growing-power-corridor.md). This uses the classical Kummer–Selberg method of Murata and Pomerance, [*On the largest prime factor of a Mersenne number*](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf), especially Lemmas 4–5. The Dedekind GRH input is also the matching theorem reported independently checked in [Sutherland's ERH verification record](https://math.mit.edu/~drew/erh/) (not independently replayed here). The new catalogue permits arbitrary coindex sets of negligible weighted harmonic mass, giving atypical-factorization restrictions without smoothness; it is not an unrestricted high-index exclusion.

Fix even C≥2 and any constant \(0<\delta<1/3\). For r prime in \((X,2X]\), call an actual native prime \(p=1+Ckr\) one with \(\operatorname{ord}_p(2)=Cr\). Let \(\mathcal T_X\subset[1,X^{1/3-\delta}]\cap\mathbb Z\) be any predetermined catalogue, and put
\[
 W_X=\sum_{k\in\mathcal T_X}\frac{k}{\varphi(k)^2}.
\]
Assume GRH for the Dedekind zeta functions of the exact Kummer fields \(L_{k,d}=\mathbb Q(\zeta_{Ckd},2^{1/k})\) in the earlier sieve. Then
\[
 \#\{r\in(X,2X]\text{ prime with a native }p=1+Ckr,\ k\in\mathcal T_X\}
 \ll_{C,\delta}\frac{XW_X}{(\log X)^2}
      + X^{1-\delta}(\log X)^3 .                         \tag{1}
\]
Thus if \(W_X=o(\log X)\), on density-one prime ranks there is no actual native p in the entire catalogue, with no smoothness or prescribed coindex divisor assumption. This applies to both ordinary and repeated native owners.

In particular on density-one prime ranks all actual native p in this height menu must satisfy, for every fixed \(\epsilon>0\),
\[
 |\omega(k)-\log\log X|<\epsilon\log\log X,\qquad
 |\Omega(k)-\log\log X|<\epsilon\log\log X.                 \tag{2}
\]
Here \(\omega\) counts distinct prime factors and \(\Omega\) counts prime factors with multiplicity. Hence for example no prime, semiprime, or bounded-factor-count coindex can occur on density-one rows in this menu, even if completely rough. Moreover for every arbitrarily slowly divergent \(H=H(X)\to\infty\), simultaneously all actual native coindices in the menu must satisfy
\[
 \text{least prime factor of }k\ \le H,\qquad
 k/\operatorname{rad}(k)\le H.                           \tag{3}
\]
The integer k=1 is included in the excluded abnormal \(\omega=0\) catalogue for sufficiently large X. These assertions have explicit GRH dependence; the ranges \(k>X^{1/3-\delta}\) and the normal-order coindices with bounded repeated part and small prime factors are not excluded.

## 1. Use the exact sieve with a smaller level

The earlier proof established, for every k in a polynomially bounded menu, exact field-degree ratio
\[
 [L_{k,d}:\mathbb Q]=[L_{k,1}:\mathbb Q]\varphi(d)
 \quad(d\text{ squarefree},\ (d,2Ck)=1),
\]
root discriminant \(O(\log(2Ckd))\) in logarithmic form, and the identity-class degree-normalized GRH Chebotarev error \(O_C(\sqrt{kX}\log X)\). Primary source as there: Grenié–Molteni, JNT 200 (2019), Corollary 1.2, https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf#page=3 . The ramification exclusion follows since \(p>CkX\) while all divisors d used below are <X and rational ramification lies over \(2Ckd\).

In the explicit Selberg sieve of that proof choose \(z=X^\eta\) with \(\eta=\delta/4\) instead of \(X^{1/8}\). The same elementary coprime squarefree harmonic bound \(J(z)\gg\varphi(2Ck)/(2Ck)\log z\) applies uniformly for all \(k\le X^{1/3-\delta}\): the ratio \(2^{\omega(2Ck)}=X^{o(1)}\), and the squarefree count error is negligible for \(t\ge z^{1/2}\). The exact sieve weights are bounded by \(O(\log z)\) as before. Thus per k the upper bound for prime r is
\[
 \ll_{C,\delta}
 \frac{Xk}{\varphi(k)^2(\log X)^2}
 + X^{1/2+2\eta}\sqrt{k}(\log X)^3.
\]
Summing over the catalogue, and bounding the error over all its possible k, gives \(X^{1/2+2\eta}(X^{1/3-\delta})^{3/2}\log^3X=X^{1-\delta}\log^3X\). This proves (1). Prime-rank asymptotic \(\#\{r\in(X,2X]\}\sim X/\log X\) gives the asserted criterion. No extra Kummer or sieve assumption has been introduced beyond the earlier audited proof.

## 2. Elementary weighted harmonic factorial-count tails

Write \(f(k)=(k/\varphi(k))^2\). This is a multiplicative function with \(f(\ell^a)=c_\ell=(1-1/\ell)^{-2}=1+O(1/\ell)\) for each prime \(\ell\) and \(a\ge1\). For real \(z>0\), for any \(K\ge3\),
\[
 \sum_{k\le K}\frac{f(k)z^{\omega(k)}}k
 \le \prod_{\ell\le K}\left(1+\frac{zc_\ell}{\ell-1}\right)
 \ll_z (\log K)^z .
 \tag{4}
\]
The last bound follows by taking logarithms and using the ordinary prime reciprocal sum \(\sum_{\ell\le K}1/\ell=\log\log K+O(1)\), since each local factor is \(1+z/\ell+O_z(1/\ell^2)\). Likewise for \(0<z<2\),
\[
 \sum_{k\le K}\frac{f(k)z^{\Omega(k)}}k
 \le \prod_{\ell\le K}\left(1+\frac{zc_\ell}{\ell-z}\right)
 \ll_z (\log K)^z.                                       \tag{5}
\]
Here the factor at 2 is finite for z<2, and the same asymptotic logarithmic bound applies to all large primes.

For either additive count in (2), upper tail at threshold \((1+\epsilon)\log\log X\) has weighted harmonic mass at most \((\log X)^{z-(1+\epsilon)\log z}\) by (4) or (5), choosing fixed \(1<z<2\) sufficiently close to one that the exponent is strictly below one (its derivative at z=1 is \(-\epsilon<0\)). For lower tail at \((1-\epsilon)\log\log X\), take fixed \(0<z<1\) close to one, use \(z^\omega\ge z^{(1-\epsilon)\log\log X}\) on that tail, and get exponent \(z-(1-\epsilon)\log z<1\), derivative \(+\epsilon\) at one. We can take \(0<\epsilon<1\) without loss, as larger-deviation sets are smaller. Both estimates use \(\log K\le\log X\). Thus the union of the two abnormal tails for both counts has \(W_X=o(\log X)\). This proves (2) via (1).

## 3. Least prime factor and excess squareful part

For the rough coindex catalogue (all prime factors >H) we may ignore the upper restriction \(k\le K\) except in the Euler product. For unbounded \(H\le K\),
\[
 \sum_{\substack{k\le K\\ P^-(k)>H}} \frac{f(k)}k
 \le\prod_{H<\ell\le K}(1+c_\ell/(\ell-1))
 \ll\frac{\log K}{\log H}.
\]
This follows from the same local expansion and Mertens. The convention \(P^-(1)=+\infty\) makes its single weight one harmless. If H>K, only k=1 is rough. Thus the rough catalogue always has negligible harmonic mass.

For a fixed \(0<\theta<1\), let \(L(k)=k/\operatorname{rad}(k)=\prod_{\ell^a\parallel k}\ell^{a-1}\). The extra repeated part has finite \(\theta\)-moment under the normalized harmonic weight:
\[
 \sum_{k\le K}\frac{f(k)L(k)^\theta}{k}
 \le \prod_{\ell\le K}
       \left(1+\frac{c_\ell}{\ell}
                \frac1{1-\ell^{-(1-\theta)}}\right)
 \ll_\theta\log K .
\]
Indeed the \(\ell^a\) contribution for \(a\ge1\) is \(c_\ell \ell^{-a+\theta(a-1)}\), yielding the geometric factor; its main term is \(1/\ell\), with summable error \(O_\theta(\ell^{-2+\theta})\). Consequently the tail \(L(k)>H\) has weighted harmonic mass \(O_\theta(H^{-\theta}\log K)=o(\log X)\). Applying (1) to these two catalogues proves (3).

The result gives explicit true-owner restrictions without a smoothness assumption, but for GRH only and in a bounded polynomial height menu. It uses actual first-power native contacts, not a heuristic that W is sparse. It does not eliminate coindices of normal factor-count order and uncontrolled factor sizes, nor the high subexponential prime-height gap.
