# Actual isolated square owners: smooth-neighbor inverse applications

*AI-assisted proof note. These examples do not control general factorial square witnesses.*

The elementary new input here is the cofactor inverse for an actual isolated \(p^2\) owner. The weighted valuation law and polynomial-factorial capacity criterion used to rule out some exceptional equalities are due to **Ma Yicen**, [Weighted equidistribution of factorial prime valuations in fixed power bands, arXiv:2609.37460v1](https://arxiv.org/html/2609.37460v1), Theorems 1.1 and 6.1 (27 September 2026), building on the proposed valuation distribution of Berend–Harmse. We do not claim either as new. Ma's paper is a preprint; an independent check reproduced its Type I/II analytic input using Vaughan's identity and a high-derivative estimate.

## General inverse, including nonunit constant coefficient

Fix \(c\ne0\). Suppose \(p>n\), \(p^2\mid n!+c\), and \(k=(n!+c)/p^2\). Let \(F\in\mathbb Z[T]\) be fixed nonconstant with \(F(0)=A\ne0\), and \(D=\gcd(n!,F(p))\). Write \(Q(T)=-1/A+F'(0)T/A^2\), the linear truncation of \(-1/F(T)\) at zero. Choose a fixed integer \(M>0\) clearing denominators and put \(B^*(T)=M(1+F(T)Q(T))/T^2\in\mathbb Z[T]\), of degree at most \(\deg F-1\). Then
\[
Mk\equiv cB^*(p)\pmod D.
\]
This uses \(p^2k\equiv c\pmod D\) and \(p^2 B^*(p)\equiv M\pmod D\). If \(D>|cB^*(p)|\), then either \(Mk=cB^*(p)>0\), equivalently
\[
n!=c F(p)Q(p), \tag{E}
\]
or
\[
p^2\bigl(D-|cB^*(p)|\bigr)\le M(n!+c). \tag{S}
\]
The exceptional branch is absent in particular if \(cB^*(p)<0\). For full \(D=|F(p)|\) and \(d=\deg F\), exclusion of (E) thus gives \(p^{d+2}(1+o(1))\le (M/|\mathrm{lc}(F)|)(n!+c)\); the exponent improvement over the bare full-divisor bound is from \(d\) to \(d+2\). Partial smooth factors are covered by (S).

### Shifted linear powers, no fixed residue restriction on their prime factors

- For any fixed \(a\ne0\), take \(F=T-a\). Directly \(a^2k\equiv c\bmod D=\gcd(n!,p-a)\). If \(c\) is squarefree and \(|a|\ge2\), the exception \(a^2 k=c\) cannot happen. Hence \(p-a\mid n!\) yields \(p^3\le(a^2+o(1))(n!+c)\) for these actual square owners. This is elementary and independent of Ma.
- For fixed \(r\ge2\), \(F=(T-a)^r\) with \(a\ne0\), the root of \(Q\) is \(-a/r\ne a\). The polynomial in (E) thus has a multiplicity-\(r\) linear factor and one other simple linear factor. Ma's capacity inequality for that repeated factor would require \(r/(r+1)\le1/r\), impossible. Therefore all sufficiently late actual square owners with \((p-a)^r\mid n!\) satisfy exponent \(1/(r+2)\), by (S).
- For two fixed distinct nonzero offsets \(a,b\), \(F=(T-a)^r(T-b)^s\), both exponents positive, Ma's capacity criterion excludes (E) whenever both exponents are at least 2, or one is 1 and the other at least 3. If \(Q\) is linear with a distinct root, use all repeated factors when both exponents are at least 2 (degree fraction \((r+s)/(r+s+1)\) exceeds the density of multiples of either exponent), or the one repeated factor (fraction \(r/(r+2)>1/r\) for \(r\ge3\)). A constant \(Q\) only makes this easier. If \(Q\)'s root coincides with a root of \(F\), merge multiplicities and apply the same criterion. For general offsets and multiplicities \((2,1)\) with a distinct third root the degree test ties, and no universal removal is claimed; for the offsets \(+1,-1\), the exact exception instead collapses into a fixed multiple of \((p^2-1)^3\), impossible since \(n!\) has a prime of valuation one outside any fixed set. For \(r=s=1\) at those offsets it is the normalized square equation, already sparse by existing work. In particular the inverse improves the isolated exponent from \(r+s\) to \(r+s+2\) in the nonexceptional split cases.
The fixed denominator in these instances of (E) has no effect on Ma's capacity calculation: after clearing it, all extra prime valuations lie in a fixed set and contribute only O(n) log mass, exactly as in the proof of that theorem.

### Two different quadratic cyclotomic factors

Take either \(F=\Phi_3\Phi_4\) or \(F=\Phi_4\Phi_6\), each of degree four and with unit constant. Outside fixed exceptional primes, any prime factor of \(F(p)\) lies in the union \(q\equiv1\bmod3\) or \(q\equiv1\bmod4\); this union occupies three of the four reduced classes modulo 12. If (E) holds the factor \(F(p)\) has log size \((4/5+o(1))\log(n!)\), since \(Q=T-1\) or \(Q=-T-1\) is linear. Its allowable log mass in \(n!\) is at most \((3/4+o(1))\log(n!)\) by PNT in the fixed classes and Legendre's formula. This contradiction removes the exception for either sign of \(c\), using only prime distribution (not Ma's residue law).

Consequently the full divisors \(F(p)\mid n!\) force \(p\le(1+o(1))(n!)^{1/6}\), stronger than the bare allowable-log-mass exponent \(3/16\) for those full divisors. The same improvement is nonvacuous for a partial smooth factor \(D\ge p^{\gamma+o(1)}\) with fixed \(3<\gamma\le4\): (S) gives exponent \(1/(\gamma+2)\) instead of the bare \(3/(4\gamma)\). These examples deliberately use two different cyclotomic supports; high-degree single cyclotomic factors can have stronger elementary residue-support bounds already.

### Joint prime progression and valuation class (applied extension)

For fixed \(K\), \(b\bmod K\) reduced, fixed \(M_0\) and \(j\bmod M_0\),
\[
\sum_{\substack{q\le n\ \text{prime}\\q\equiv b\bmod K\\v_q(n!)\equiv j\bmod M_0}}v_q(n!)\log q
=\left(\frac{1}{\varphi(K)M_0}+o(1)\right)\log(n!). \tag{J}
\]
This fixed-progression refinement follows by inserting a fixed Dirichlet character in the prime-phase proof of Ma's Theorem 3.1. In the Vaughan convolutions, complete multiplicativity assigns characters to the two factors. The Type-II bound allows bounded character factors directly. In Type I, split the inner sum among the fixed residue classes of the character, apply the same derivative estimate with fixed-step argument (all derivative comparison constants change only by fixed factors), and remove \(\log\) by partial summation as there. Orthogonality gives the same nonzero Fourier estimates on each reduced prime progression. At zero Fourier frequency, substitute PNT in the fixed progression; the remainder of Ma's Fourier approximation and weighted partial summation is unchanged. This proves (J) without claiming a new unconstrained valuation law.

For example \(F=(T-1)^r(T^2+1)^t\), \(r\ge2,t\ge1\), has \(Q\) proportional to \(-1-rT\). In (E), all sufficiently large \(q\equiv3\bmod4\) with factorial valuation not divisible by \(r\) would have to lie completely in the linear \(Q\) factor: such \(q\) cannot divide \(p^2+1\), and common prime divisors of distinct factors lie in the fixed prime support of their resultants. By (J), their log mass is \((\tfrac12(1-1/r)+o(1))\log(n!)\), at least \(1/4\) of the total, but \(\log|Q(p)|=(1/(r+2t+1)+o(1))\log(n!)\le(1/5+o(1))\log(n!)\). Thus the exception is impossible, and full \(F(p)\mid n!\) gives exponent \(1/(r+2t+2)\); the bare bound has denominator \(\max(r+2t,4t)\), so the inverse is stronger when \(r+2>2t\). For \(r=2,t=1,c<0\), this is a useful improvement over the unconstrained capacity argument, which does not force a contradiction in that case.

These are actual isolated prime-square restrictions on smooth polynomial neighbors. They do not control unstructured \(p\) and do not prove either fixed-shift squarefree infinitude or reverse recurrence.

## When the inverse strictly improves a cyclotomic support cutoff

For a fixed product \(F=\prod_j\Phi_j^{r_j}\) with unit constant, let \(d=\deg F\), and let \(\nu\) be the prime density of the union of the classes \(q\equiv1\bmod j\) for its indices. Any prime divisor of \(F(p)\) outside a fixed finite set belongs to this union. For the exponent-\(e\) inverse from the [general certificate](factorial-isolated-smooth-neighbor-support.md), write \(d_0=\deg Q_e\) for its quotient degree. Whenever
\[
 \frac{d}{d+e}<\nu<\frac{d}{d+d_0},
\]
the cofactor condition strictly improves the bare bound on a full smooth divisor \(F(p)\mid n!\). The right inequality removes the only normalized exception: \(n!=cF(p)Q_e(p)\) would force a \(d/(d+d_0)+o(1)\) fraction of the factorial log mass into prime classes of total density \(\nu\). The resulting inverse exponent \(1/(d+e)\) then beats the elementary support exponent \(\nu/d\) by the left inequality. This argument uses only fixed progression prime asymptotics.

For example, \(F=\Phi_3\Phi_4\Phi_5\) gives \(d=8\), \(d_0=1\) at \(e=2\), and \(\nu=13/16\) by independence of the three reduced class conditions modulo \(3,4,5\). This gives exponent \(1/10\) rather than the support exponent \(13/128\), for a true square witness with this full smooth neighbor.
