# Superlogarithmic octic factorial divisor corridors

*AI-assisted proof note, December 2026. This treats actual individual prime divisors and therefore square owners, in two specified one-sided bands. It is not a fixed-shift squarefreeness theorem.*


**Main bound.** Fix a nonzero rational shift \(c\), and put \(L=\log X\), \(l=\log L\). For every fixed \(B>0\), there is a \(\kappa>0\) such that the number of genuine first-power contacts
\[
 p\mid \bigl(3(p-1)/8-h\bigr)!+c,\quad
 p\in[X,2X],\quad p\equiv1\bmod8,\quad
 0\le h\le\kappa(L/l)^{3/2}
\]
is \(O_{B,c}(X/L^B)\). The same bound holds in the reflected forward five-eighths band. For widths \(h\le L^{3/2-\epsilon}\) with fixed \(0<\epsilon<1/2\), the bound is \(X\exp(-L^{2\epsilon-o(1)})\). These conclusions follow from the modular polynomial subtraction in §5; §§1–4 give the quantitative double-sum argument and a shorter-width version first.

Let \(c=u/v\ne0\) be fixed in lowest terms. Put \(L=\log X\), \(l=\log L\), and
\[
                         c_*=\frac{1}{4\log8}=0.1202245867\ldots .
\]
For every fixed \(B>0\) there is \(K=K(B,c)>0\) such that the number of pairs \((p,h)\) with \(p\equiv1\bmod8\) prime, \(X\le p\le2X\), and
\[
 0\le h\le c_* L-KL^{2/3}l,\qquad
 p\mid\bigl(3(p-1)/8-h\bigr)!+c
\]
is \(O_{B,c}(X/L^B)\). The reflected corridor \((5(p-1)/8+h)!\) follows by Wilson's theorem, with fixed rational shifts \(\pm1/c\). In particular the eligible prime divisors have relative density zero for every fixed width \(c_0\log p\) with \(c_0<c_*\). The prior [uniform classical derivative proof](factorial-logarithmic-octic-corridors.md) reached \(c_0<1/(4\log16)\). For a fixed strict \(c_0<c_*\), the new proof also gives \(X\exp(-\kappa L/l^2)\) after taking the distance tolerance and Fourier range to be small fixed powers of \(X\).

## 1. Exact marker and the phase on a progression

Use the [three-eighths tame marker](factorial-three-eighths-anchor.md#actual-prime-divisor-exclusions). For \(n=3(p-1)/8-h\), put \(A_0=8^h\), \(B_0=\prod_{i=0}^{h-1}(8i+3)\), \(Q=u^4B_0^4\), \(T=v^4 A_0^4\). For an actual divisor, after clearing the fixed denominator the marker is
\[
 2QC^2+\sigma T b=k_0'p,\qquad
 p=C^2+2D^2=a^2+b^2,\qquad \sigma\in\{\pm1\}.
\]
The positive integers \(C,D\) are \(O(\sqrt X)\) and \(C\) is odd. The elementary earlier power-saving estimate handles \(0\le h\le L/(32l)\); thereafter \(\log Q\ge (1/8-o(1))L\) by Stirling.

Fix an integer \(A_1>B+3\) and choose \(R\) to be the least power of two at least \(\max(1,T L^{A_1}/\sqrt X)\). For sufficiently large \(X\), \(R\mid A_0^4\) (and hence \(R\mid T\)), as the extra factor \(v^4L^{A_1}/\sqrt X\) tends to zero. Set \(N=\sqrt X/R\). For the stated near-endpoint widths,
\[
 \log N\ge\min\left(\tfrac12L,\,L-\log T-A_1l-O(1)\right)
 \gg K L^{2/3}l.
\]
For fixed \(D\) and fixed residue of \(C\bmod R\), the congruence \(k_0'\equiv2QC^2(C^2+2D^2)^{-1}\bmod R\) fixes a residue \(k_0\), since \(C\) is odd. Consequently a necessary condition is distance \(O(L^{-A_1})\) to an integer for
\[
 g(C,D)=\frac{1}{R}\left(\frac{2QC^2}{C^2+2D^2}-k_0\right).
\]
Indeed its distance is at most \(T|b|/(Rp)\ll T/(R\sqrt X)\). When \(R=1\), restrict to odd \(C\) using step 2; its length compared with the \(N\) above and its derivative scales change only by factors \(2\) and \(2^i\), respectively.

## 2. Quantitative input

We use [Mérai and Shparlinski, arXiv:1812.08837, Lemmas 2.2–2.4](https://arxiv.org/pdf/1812.08837). First, for each degree \(d\ge129\) there is \(r\in[2d^2,4d^2]\) with
\[
 J_{r,d}(M)\le d^{3d^3}M^{2r-.499d^2}.
\]
This is the explicit form of Ford's Vinogradov mean-value estimate quoted in that article. Second, for \(\alpha_i\) with approximants \(a_i/q_i\) of error at most \(q_i^{-2}\), the Korobov estimate for \(S=\sum_{y,z\le M} e(\sum_{i=1}^d\alpha_i y^iz^i)\) bounds
\[
 |S|^{2r^2}\le
 (64r^2\log(3Q'))^{d/2}M^{4r^2-2r}\,J_{r,d}(M)
 \prod_{i=1}^d\min\{M^i,\sqrt{q_i}+M^i/\sqrt{q_i}\},
 \quad Q'=\max_i q_i.
\]
Here \(e(x)=e^{2\pi i x}\). Third, a one-variable sum can be bounded by the average over its base points of the normalized double sums over shifts \(yz\), with error \(O(M^2)\) at the ends. This last step also follows at once by translating each interval; the \(O(M^2)\) error holds for any \(M\) and any truncated interval.

## 3. The Taylor polynomials, with enough controlled coefficients

Fix a frequency \(1\le j\le X^\delta\) for a small absolute \(\delta>0\), and consider \(j g\) on one progression \(C=C_0+Rx\). Set
\[
 \mathcal A=jQ/R,\qquad
 \rho=\log\mathcal A/\log N,\qquad M=\lfloor N^{1/8}\rfloor,\qquad
 d=\lceil 4(\rho+1)/3\rceil.
\]
The phase is evaluated at a base point \(x\) with \(p=C^2+2D^2\in[X,2X]\). Write \(\theta=\arctan(\sqrt2D/C)\). Delete \(D<\sqrt X N^{-\delta_0}\) and, for every Taylor degree \(i\le d\), delete the centers where \(|\sin((i+1)\theta)|<N^{-2\delta_0}\), with fixed sufficiently small \(\delta_0>0\). For each \(i,D\), the deleted angles have total length \(O(N^{-2\delta_0})\) in \(O(i)\) intervals. Since \(|d\theta/dC|\gg X^{-1/2}N^{-\delta_0}\), the total number of removed norm pairs is
\[
                    O(dX N^{-\delta_0}+d^2\sqrt X).
\]
It is legitimate to remove base points only: the double-shift lemma can first be applied to an entire interval, then use the trivial estimate for a deleted base point. The phase is regular throughout the shift, since that shift in \(C\) is \(O(R M^2)=o(\sqrt X)\). This same deletion may be performed for each \(j\), since the resulting bound is uniform.

Partial fractions for \(2QC^2/(C^2+2D^2)\) show at nondeleted centers that the Taylor coefficients of \(j g\) in \(x\) satisfy, for \(1\le i\le d\),
\[
 \mathcal A N^{-i-3\delta_0-o(1)}
                  \ll|\alpha_i|\ll \mathcal A N^{-i+o(1)} .
\]
Indeed the exact size is
\[
 2\sqrt2\,(jQ/R)\,D\,R^i (C^2+2D^2)^{-(i+1)/2}
                         |\sin((i+1)\theta)| .
\]
The replacement of \(R\) by step 2 when \(R=1\), and the dyadic norm interval, cost at most fixed-base exponentials in \(i\), absorbed into \(N^{o(1)}\) because \(d\ll L^{1/3}\) and \(\log N\gg L^{2/3}l\). The harmless constant \(-jk_0/R\) plays no role. Partial fractions also give the geometric-series remainder at shifts \(yz\le M^2\):
\[
 O\!\left(\mathcal A (M^2/N)^{d+1}\right)\ll N^{-1/2}.
\]
This estimate does not use the lower bounds on derivatives and holds uniformly on the entire norm interval.

Suppose first \(\rho\) exceeds a sufficiently large absolute constant (e.g. 1000). For degrees
\[
                 \frac{10}{9}\rho\le i\le\frac65\rho
\]
we have \(1-\rho/i\in[1/10,1/6]\), with buffers away from \(1/16,3/16\). Thus \(\alpha_i\) has a rational approximant \(\operatorname{sgn}(\alpha_i)/q_i\), \(q_i=\lfloor1/|\alpha_i|\rfloor\), error \(\le q_i^{-2}\), and \(M^{i/2}\le q_i\le M^{3i/2}\). The last inequality uses \(M=N^{1/8+o(1)}\) and the coefficient bounds above. Each such degree saves a factor at least \(2^{-1}M^{i/4}\) against the trivial \(M^i\) in the product. For all other degrees use any Dirichlet approximant \(\le q_i^{-2}\) with denominator at most \(N^d\). The explicitly good degrees have sum at least \(.05 d^2\) for large enough \(\rho\), since their asymptotic sum divided by \(\rho^2\) is \(\tfrac12((6/5)^2-(10/9)^2)>0.1\), while \(d^2/\rho^2\to16/9\). After normalizing by \(M^{4r^2}\), the exponent loss from the Ford estimate and the full trivial product is \(.001d^2+d/2\). Saving at least \(.0125d^2\) dominates this loss. The prefactors have logarithm \(O(d^3\log d+d\log(d\log N))=o(d^2\log M)\) in the growing range (bounded \(d\) also poses no issue). Taking the \(2r^2\)-th root, and restoring the Taylor remainder, each normalized double sum over a good center is
\[
                   O\!\left(\exp(-\eta\log N/d^2)\right)
\]
for some absolute \(\eta>0\).

For bounded \(\rho\), use the explicit derivative argument in the earlier octic note, now with a fixed-bounded order \(k=\lfloor\rho\rfloor+2\) and normalized length \(N\). The lower amplitude is a fixed positive power of \(N\): when \(R=1\) it follows from \(\log Q\ge (1/8-o)L\), and \(R>1\) forces \(h\gg L\), so that \(\log (Q/R)\gg L l\) and cannot have bounded \(\rho\). On the good set the magnitude bounds are \(N^{\rho-k-3\delta_0-o(1)}\) and \(N^{\rho-k+o(1)}\), and \(1<k-\rho\le2\). The finite-degree version of Arias de Reyna's estimate yields a fixed power saving: after multiplying by interval length and replacing it by \(O(N)\), the three terms are dominated by a negative power of \(N\) relatively, using first the bounded ratio of derivative dyadic scales, then \(\rho-k< -1\), then \(\rho\gg1\). Split by derivative sign and magnitude into \(O(k\log N)\) pieces, and use trivial bounds on pieces of length \(\le k+2\). This yields at least the asserted saving.

## 4. Counting witnesses

The \(O(M^2)\) boundary cost from the double-shift estimate, after summing over at most \(R\) progressions for each of \(O(\sqrt X)\) values of \(D\), is \(O(XN^{-3/4})\). The deleted points likewise give power savings in \(N\) up to \(d^{O(1)}\). Restoring all pieces, the unnormalized sum over all norm pairs for frequency \(j\) is
\[
 O\left(X\exp\!\left(-\eta'\frac{\log N}{(1+\rho)^2}\right)\right)
\]
uniformly for \(j\le X^\delta\). Here the progression classes' shifts involving \(k_0\) are constant phase factors, so taking the triangle inequality over classes is legitimate. Since \(\log\mathcal A\ll L l\), the exponent is \(\gg_K l\) with a coefficient growing at least like \(K^3\) under \(\log N\gg K L^{2/3}l\). Indeed
\(\log N/(1+\rho)^2\gg (\log N)^3/(L^2 l^2)\). For strict \(h\le c_0 L\), instead \(\log N\gg L\) and \(\rho=O(l)\), giving exponent \(\gg L/l^2\). In that strict case replace \(L^{A_1}\) in the definition of \(R\) by \(X^\varepsilon\) for a small fixed \(\varepsilon>0\), so the tolerance is power-small as well.

Erdős–Turán with cutoff \(\lfloor X^\delta\rfloor\) gives the count of \(g(C,D)\) within \(O(L^{-A_1})\) of an integer by the arc length times \(O(X)\), the cutoff error \(O(X^{1-\delta})\), and a harmonic sum of the Fourier bounds above. The harmonic weight costs \(O(L)\), and the \(O(L)\) choices of \(h\) give another factor \(O(L)\). Taking \(K\) sufficiently large and \(A_1>B+3\) proves \(O(X/L^B)\); in the strict case these polynomial-log factors are absorbed by the stretched exponential. Every prime contact is among these norm pairs. No equidistribution of the wild factorial digit is used. This method does not control the opposite sides of these octiles, generic ratios \(n/p\), or the endpoint \(c_*L\) without the specified slack, where the 2-adic progression can have only bounded length.


## 5. A stronger superlogarithmic corridor by modular polynomial subtraction

The preceding logarithmic ceiling is not inherent. In the same notation, for each fixed \(B>0,c\ne0\) there is a sufficiently small \(\kappa=\kappa(B,c)>0\) such that the number of actual divisor pairs through
\[
                 0\le h\le \kappa\,\frac{L^{3/2}}{l^{3/2}}
\]
is \(O_{B,c}(X/L^B)\). For every fixed \(0<\epsilon<1/2\), uniformly through \(h\le L^{3/2-\epsilon}\) we get \(X\exp(-L^{2\epsilon-o(1)})\). Thus any fixed logarithmic multiplier is allowed. Reflection gives the same bounds for the forward five-eighths band. This refinement does not assert anything on the other sides of the octiles.

Use the same \(R\mid A_0^4\) as before, but now put
\[
 S_0=2^{\lfloor L/(4\log2)\rfloor},\qquad S=\min(R,S_0),
 \qquad N=\sqrt X/S.
\]
Then \(N\ge X^{1/4}\), regardless of the size of \(R\). If \(R>1\), let \(J_0=\lceil\log R/\log S\rceil\), so \(S^{J_0}\) is divisible by \(R\). Fix \(D\) and only the residue \(C_0\bmod S\), and write \(C=C_0+Sv\). The rational function
\[
 H(v)=\frac{2Q(C_0+Sv)^2}{(C_0+Sv)^2+2D^2}
\]
has odd denominator on these classes since \(C_0\) is odd. Modulo \(R\) it agrees with an **integer polynomial \(K(v)\) of degree less than \(J_0\)**. To prove this, write the denominator \(d_0+2SC_0v+S^2v^2\), with \(d_0\) odd, and expand its inverse modulo \(R\) as
\[
 d_0^{-1}\sum_{\nu=0}^{J_0-1}
      \bigl(-d_0^{-1}(2SC_0v+S^2v^2)\bigr)^\nu .
\]
The error is a multiple of \(S^{J_0}\). Every term in degree \(i\) is divisible by \(S^i\), a property preserved after multiplying the numerator. Discard degrees \(i\ge J_0\) and take any fixed integer representatives of the remaining coefficients. When \(R=1\), use \(K=0,J_0=1\) and step 2 for the odd \(C\)'s as before.

The marker now requires \(\|(H(v)-K(v))/R\|\ll L^{-A_1}\), using distance to the nearest integer. The key point is that Taylor-expanding in \(v\) **around any center** subtracts only the exact polynomial \(K\) of degree \(<J_0\). Coefficients of degree \(i\ge J_0\) have precisely the old partial-fraction formula with step \(S\) replacing \(R\), and the Taylor remainder through \(d\ge J_0\) is unchanged. Coefficients of smaller degree may be arbitrarily large; Korobov's majorant only needs a Dirichlet approximation and the trivial factors for them.

If \(R\le S_0\), then \(J_0=1\) and this is the earlier argument except for the now-uniform lower bound on \(N\). If \(R>S_0\), the definition of \(R\) forces \(h\gg L\), and Stirling gives \(\log(Q/R)\asymp h\log h\) uniformly (constants may depend on \(c\)). Hence, with \(\rho=\log(jQ/R)/\log N\) as above,
\[
 J_0=O(1+h/L),\qquad \rho\gg h\log h/L,\qquad J_0=o(\rho).
\]
All the controlled Taylor degrees \(10\rho/9\le i\le6\rho/5\) exceed \(J_0\), and \(d\ge J_0\). Thus exactly the same double-shift and Ford argument yields \(\exp(-\eta \log N/(1+\rho)^2)\) after normalization. The derivative lower bounds only have to be imposed where those high-order coefficients are used. The discrepancy aggregation sums over at most \(S\) classes now, with \(S N\sqrt X=X\); the boundary loss is again \(O(XN^{-3/4})\). The higher \(J_0\) never costs extra classes.

For \(h\le\kappa L^{3/2}/l^{3/2}\) one has \(d=O(1+\kappa\sqrt{L/l})\) and in particular \(d\log d=o(\log N)\). The degree-dependent logarithmic losses in Taylor bounds, deleted points, and multiplicative constants in Ford and Korobov are therefore uniform of the same negligible sizes as before. Further,
\(\log N/(1+\rho)^2\gg l/\kappa^2\) for sufficiently large \(X\). Choose \(\kappa\) small enough that this dominates all desired powers of \(1/L\). Summing over \(O(L^{3/2})\) offsets and over frequencies costs only powers of \(L\); take \(A_1>B+5\) to absorb them in the tolerance contribution. This proves the first displayed superlogarithmic bound.

For \(h\le L^{3/2-\epsilon}\) one has \(d=O(1+L^{1/2-\epsilon}l)\). Instead choose \(R\) as the first power of two at least \(\max(1,T X^{-1/2+\epsilon_0})\), for a fixed sufficiently small \(\epsilon_0>0\). The polynomial construction is unchanged, including the fact \(R\mid A_0^4\). Now the tolerance is \(O(X^{-\epsilon_0})\), and the exponential saving has exponent \(\gg L^{2\epsilon}/l^2\), which dominates all polynomial-log overhead. This proves the second bound.
