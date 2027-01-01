# Centered factorial powers, including norm −1 trace, are primitive in the full quadratic order

1 January 2027. Exact extension of prior [centered factorial Pell primitivity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-centered-pell-primitivity.md) (Dec22), which proves the norm +1 centered result at exponent k=1 for even F=n!/C. The new parts are: the norm −1 centered field \(sf(F^{2k}+1)\), with no parity restriction, the uniformity in ALL powers k≥1 for both signs, and the centered factorial INTERVAL statement below. The same elementary trace support method is adapted; no novelty claim for the old k=1 positive norm theorem. No unrestricted squarefree consequence.

**Theorem A.** Fix δ>0. For all sufficiently large n, every divisor F of n! with
\[
 \log F\ge(3/4+\delta)\log(n!)
\]
and every integer k≥1 simultaneously, put \(A=F^k\). Then
\[
 \varepsilon_- =A+\sqrt{A²+1}
\]
(norm −1) is the fundamental full maximal-order unit of \(\mathbb Q(\sqrt{\operatorname{sf}(A²+1)})\), with no assumption on parity of F. When F is even, the positive norm unit \(\varepsilon_+=A+\sqrt{A²-1}\) is likewise the fundamental full unit of \(\mathbb Q(\sqrt{\operatorname{sf}(A²-1)})\). In each case the exact regulator is \(\log\varepsilon_\pm\). Each sign separately yields pairwise distinct quadratic fields as k varies, even with n and F fixed. If F divisible by4, the two signs' fields are also mutually disjoint as lists because their squarefree kernels are 7 versus1 modulo8.

**Theorem B.** Fix ε>0. For all sufficiently large n, every integer m<n with interval length \(H=n-m\ge n^{2/3+\epsilon}\), every fixed positive rational integral normalization \(F=(n!/m!)/c_0\) (fixed positive integer c0 dividing the interval product), and all integers k≥1, the same full fundamental conclusions hold for both signs of \(A=F^k\). This is a centered interval result, not the prior one-sided \(A(A\pm1)\) interval Pell unit theorem.

## 1. Exact trace factorization, both norms

Write \(A^2-\sigma=D z²\), σ=+1 or −1, D squarefree >1, and \(\epsilon=A+z\sqrt D\) norm σ (positive large, real). Suppose \(\epsilon=u^t\), u>1 a generator of the full maximal-order unit group modulo signs, t>1. For σ=−1, u also has norm −1 and t odd. For σ=+1 with A even, D≡3 mod4 (z odd), so norm −1 impossible and full ring Z[√D]. If t even, trace of a square unit is its squared integer trace minus2; hence \(2A\equiv-2\) or \(-1\pmod4\), impossible. Equivalently the same exclusion holds in any maximal order by the integral trace formula. Thus in both cases t has an odd prime divisor ℓ.

Put \(v=u^{t/\ell}>1\), whose norm is σ (automatic for odd t/ℓ in the negative case, and norm positive in the even-A positive case). Let \(T=\operatorname{Tr}(v)=v+\sigma v^{-1}\in\mathbb Z_{>0}\). The norm-σ Dickson trace polynomial is \(P_j(T)=v^j+\sigma^j v^{-j}\), with recurrence
\[
 P_0=2,\ P_1=T,\ P_{j+1}=T P_j-\sigma P_{j-1}.
\]
For odd prime ℓ, \(P_\ell(T)=T R_\ell(T)\) with integer polynomial \(R_\ell\) and \(R_\ell(0)=(-\sigma)^{(\ell-1)/2}\ell\). This last identity follows by extracting the linear coefficient in the recurrence: \(P_{2a}(0)=2(-\sigma)^a\), and derivative \(P'_{2a+1}(0)=(2a+1)(-\sigma)^a\) by induction.

Thus
\[
 2A=T R_\ell(T),\quad T\le (2A+1)^{1/\ell}+1,\quad
 \log T\le \ell^{-1}\log A+O(1)
\]
uniformly in ℓ. Every rational prime q dividing A outside 2,ℓ and outside the permissible R-support below divides T with its entire valuation from A (because q∤R).

For σ=+1 the familiar prior argument: at an odd q≠ℓ dividing R, q∤T as R(0)=±ℓ. Roots α,α^{-1} of \(Z²-T Z+1\) in F_{q²} satisfy \(\alpha^{2\ell}=-1\), exact order 4ℓ (order4 would give T=0). Hence they split in F_q or conjugate inverse, giving \(q\equiv\pm1\bmod4\ell\). Repeated roots would have α=±1, impossible under the equation.

For σ=−1 the new argument is stronger. Roots α,β=−α^{-1} of \(Z²-T Z-1\) satisfy \(\alpha^\ell+\beta^\ell=0\), hence \(\alpha^{2\ell}=1\). Orders 1 or2 would give T=0, excluded. Thus α has exact order ℓ or2ℓ, and β has the OTHER order, 2ℓ or ℓ respectively, since ℓ odd. In particular the roots are distinct. Frobenius cannot exchange roots of different multiplicative orders; both roots must lie in F_q. Therefore every such R-prime satisfies \(q\equiv1\bmod\ell\), not a union of two classes. This permits the same one-half worst progression mass even at ℓ=3.

## 2. Uniform weighted mass over every odd prime ℓ

For either permitted progression set, the number of classes divided by φ(modulus) is exactly \(1/(\ell-1)\le1/2\). Uniformly over all odd primes ℓ, regardless of their size relative to n,
\[
 \sum_{q\le n,\,q\in\mathcal A_\ell}\frac{\log q}{q-1}
 \le (1/2+o(1))\log n .
\]
This is the classical argument already in the prior centered trace note. For finitely many bounded moduli, apply prime Mertens in AP (from PNT-AP), obtaining their exact fraction \(1/(\ell-1)\). For modulus Q=ℓ or4ℓ tending to infinity, the candidate prime q≥Q−1. Prime weights up to Q², even counting all integers of the one or two progressions, sum to \(O(\log^2 Q/Q)\); if Q>n+1 the set is empty. Above Q², Brun–Titchmarsh \(\pi(y;Q,a)\le2y/(\varphi(Q)\log(y/Q))\ll y/(\varphi(Q)\log y)\) and partial summation give \(O(\log n/\varphi(Q))=o(\log n)\) uniformly. This proves the bound, since any sequence of moduli has a bounded or growing subsequence. The additional exceptional primes 2,ℓ contribute \(O(n)\) to factorial logmass by \(v_q(n!)\log q\le n\log q/(q-1)\).

## 3. Proof of Theorem A: all powers and the negative norm

Legendre gives \(v_q(F^k)\le k n/(q-1)\), so the total logmass from allowed R-primes and exceptional 2,ℓ in A=F^k is at most \((1/2+o(1))k\log(n!)\), uniformly in k and ℓ. Every other prime contributes its full valuation to T. Hence
\[
 \log T\ge \log A-(1/2+o(1))k\log(n!).
\]
But \(\log T\le (1/3)\log A+O(1)\). Rearranging gives
\[
 (2/3+o(1))k\log F\le (1/2+o(1))k\log(n!),
\]
contradicting \(\log F\ge(3/4+\delta)\log(n!)\) as n→∞, with constants independent of k≥1. So t=1. This proves both maximal-order units primitive, including possible half-integer smaller unit traces (integral T handled from the outset). For fixed F, distinct k give distinct fundamental positive real units; a common quadratic field would have the same full positive generator >1, hence identical trace 2F^k and k, contradiction. If F divisible by4 then odd squares z²≡1 mod8 in both decompositions, giving D=7 or1 mod8 and disjointness across signs.

## 4. Proof of Theorem B: use small prime mass of the actual interval only

Uniformly for q≤H, Legendre's floor difference gives
\[
 v_q(n!/m!)=H/(q-1)+O(\log n/\log q).
\]
Indeed the infinite geometric sum differs from the truncated one by a bounded amount and there are O(log n/log q) active powers. Summing weighted error through q≤H costs \(O(\pi(H)\log n)=O_\epsilon(H)\) since H≥n^{2/3+ε}. The fixed c0 normalization costs only O_c0(1) logmass. Thus for the complement of the one/two allowed residue classes and exceptional 2,ℓ among q≤H, the actual mass of the interval quotient F is at least
\[
 (1/2-o(1))H\log H-O_\epsilon(H),
\]
uniformly in ℓ, by the uniform weighted Mertens bound of §2 applied at H and removal of two exceptional primes. In particular F even for large H (after fixed c0). For A=F^k every such valuation is multiplied by k and must contribute wholly to T if t>1. Hence
\[
 \log T\ge (1/2-o(1))kH\log H
    > (1/3+\epsilon/4)kH\log n
\]
for sufficiently large n (decrease constants for any large ε with nonempty range). On the other hand \(\log A\le kH\log n\), so the earlier upper bound \(\log T\le\frac13 kH\log n+O(1)\) contradicts this. This yields the centered interval units for all k, without controlling large prime valuation parity or shifted squarefreeness.

All primitive-unit assertions give exact quadratic regulators, but no bound on the square factors or class groups of these varying fields. No fixed-shift squarefree-infinitude result follows.