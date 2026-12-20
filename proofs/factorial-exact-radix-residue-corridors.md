# Exact-radix color counts for factorial prime exclusions

*AI-assisted partial proof. These exclusions hold on selected primes, at the stated windows and for the stated targets. They do not exclude other prime divisors of the same rows.*

The [binary-digit argument](factorial-simultaneous-digital-residue-corridors.md) becomes an exact counting argument if the active radix is the prime \(\ell\) that is also the order of the character. This gives much smaller discrepancy, including for polynomial targets and for a moving rational center.

All logarithms are natural. Fix a finite set \(\mathcal P\) of nonzero integer polynomials, of degrees at most \(d\), where \(d\ge1\). A constant target may instead be any unit residue \(c\bmod p\); it is not required to be in \(\mathcal P\). A hit means \(p\mid n!\pm P(n)\) for either sign of a specified \(P\), or \(p\mid n!\pm c\) for either sign of a specified constant residue.

## Three ranges

**Many fully smooth centers.** Fix positive \(\alpha,\delta\) with \((2d+1)\alpha+d\delta<1\). For every large \(X\) select a prime \(\ell\asymp(\log X)^\alpha\), and set \(E=\lfloor(\log X)^\delta\rfloor\), \(Y=\lfloor b\log X/\ell\rfloor\),
\[
 H=\left\lfloor b_{\mathcal P}Y^{1/d}/E\right\rfloor ,
\]
with sufficiently small constants. There are \(X^{1-o(1)}\) primes \(p\in[X,2X]\) for which, simultaneously at every center \(\lfloor ap/e\rfloor\) with reduced \(0<a/e<1\), \(e\le E\), and at \(0,p-1\), the following holds. On every integer subinterval \(I\) of the radius-\(H\) window clipped to \([0,p-1]\), the hit count for any specified target is at most
\[
 \frac{|I|}{\ell}+O_{\mathcal P}\bigl(\ell+\log_\ell(2+|I|)\bigr).
 \tag{1}
\]
For constants the logarithmic term is unnecessary. In particular \(H/\ell^2\to\infty\).

**Many superlogarithmic constant-target windows.** Put \(L_2=\log\log X\), choose fixed \(a,\eta>0\) with \(2a+\eta<1\), and take
\[
 \ell\asymp L_2^a,\quad
 \rho=L_2^{-2a-\eta},\quad Y=\lfloor b\log X/\ell\rfloor,\quad
 E=\lfloor \rho\log Y\rfloor,\quad H=\lfloor Y^{1+\rho}\rfloor.
\]
On another set of \(X^{1-o(1)}\) primes the same simultaneous centers satisfy the constant-target bound
\[
 \#\text{hits in }I\le |I|/\ell+O\bigl(\ell(1+H\rho)\bigr).
 \tag{2}
\]
This is \((1+o(1))|I|/\ell\) for \(|I|\ge H L_2^{-\eta/2}\), and \(H/\log X\to\infty\). No assertion about superlogarithmic polynomial-target windows is made.

**One moving center.** Let \(0<a/e<1\) be reduced, put \(T=\log X/\log(e\log X)\) and \(g=\gcd_{q\mid e}v_q(e)\), and assume \(T\to\infty\) and \(\log(2+g)=o(T)\). Choose any fixed \(0<u<1/2\) and a prime \(\ell\) in a dyadic range of size \(\max(T^u,C\log(2+g))\), with a sufficiently large absolute \(C\), and put
\[
 H=\lfloor b_{\mathcal P}T/\ell\rfloor .
\]
There are \(X^{1-o(1)}\) primes in the dyad with \(p\equiv1\bmod e\) on which every subinterval of the radius-\(H\) window at \(\lfloor ap/e\rfloor\) has at most \(|I|/\ell+1\) constant-target hits and at most \(|I|/\ell+O_{\mathcal P}(1+\log(2+|I|))\) polynomial-target hits. Both \(H\) and \(\ell\) tend to infinity. In particular this works uniformly for \(\log e=o(\log X/\log\log X)\). If \(e\le\exp((\log X)^\gamma)\), \(\gamma<1\) fixed, the chosen parameters also give \(H/(\ell\log(2+H))\to\infty\). The prime set may depend on the center; this statement is not simultaneous for all moving denominators.

## 1. The exact local count

Legendre's formula gives
\[
 F_\ell(n):=v_\ell(n!)=\frac{n-s_\ell(n)}{\ell-1}
    \equiv s_\ell(\lfloor n/\ell\rfloor)\pmod\ell,
\]
where \(s_\ell\) is the base-\(\ell\) digit sum. For \(n=\ell^2 A+\ell t+u\), \(0\le t,u<\ell\), the last expression is \(s_\ell(A)+t\). Hence each aligned block of length \(\ell^2\) has each color exactly \(\ell\) times. An arbitrary interval has color count its length divided by \(\ell\), up to \(O(\ell)\), by deleting at most two partial blocks.

More precisely, on one residue class \(n\bmod\ell^k\), \(k\ge1\), write \(n=n_*+\ell^k j\) with \(0\le n_*<\ell^k\). The color equals a fixed low-digit contribution plus \(s_\ell(j)\). On any interval of consecutive \(j\), each aligned \(\ell\)-block contains every color once, so the discrepancy on the residue class is \(O(1)\). Both statements are invariant under shifts in the index (provided the factorial indices in the digit expression are nonnegative), reversal, and negation or translation of the colors.

## 2. Character selection and prime counts

Take \(K=\mathbb Q(\zeta_\ell)\). For a finite set \(S\) of rational primes including \(\ell\) take \(L=K(q^{1/\ell}:q\in S)\). These radicands are independent in \(K^\times/K^{\times\ell}\) by valuations, because the ramification indices in \(K/\mathbb Q\) are prime to \(\ell\). Choose one active prime \(q_0\in S\), and the Frobenius element in \(\operatorname{Gal}(L/K)\) which is nontrivial at \(q_0^{1/\ell}\) and trivial at every other indicated radical. On its rational conjugacy class the same properties hold. The corresponding character \(\chi\) modulo any unramified selected prime \(p\) satisfies \(\chi(-1)=1\), \(\chi(q_0)\) of order \(\ell\), and \(\chi(q)=1\) for the other primes of \(S\). The Kummer character is just a way to count factorial colors; a hit implies the corresponding character equality, not its converse.

For the first two ranges let \(S\) contain all primes at most \(Y\), and take \(q_0=\ell\). The conductor estimates needed for [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) are as follows. Away from \(\ell\), ramification is tame and supported on \(S\); the conductor exponent of any character is at most one. At the unique prime over \(\ell\) the local logarithm identifies the second principal unit group with its additive ideal, and raising to the \(\ell\)-th power maps it onto the \((\ell+1)\)-st group because \(v_{\mathfrak p}(\ell)=\ell-1\). Order-\(\ell\) characters therefore have conductor exponent at most \(\ell+1\) there. The maximum log conductor norm is
\[
 O\left(\ell\sum_{q\in S}\log q+\ell\log\ell\right).
 \tag{3}
\]
Also \(\log D_K=O(\ell\log\ell)\), so the complete logarithmic parameter \(\log(D_K Q n_K^{n_K})\) in that theorem is \(O(b\log X)+o(\log X)\) in these ranges. The second error term tends to zero since \(n_K=\ell-1=o(\log X)\). Choosing \(b\) small makes the first error term as small as needed uniformly at both endpoints. The only real character of the Kummer group is trivial; a possible exceptional zero is thus from \(\zeta_K\), whose Dirichlet factorization has just one nontrivial real character. One can choose \(\ell\) in its stated dyadic range to avoid the single Landau–Page exception, or use the classical Siegel bound with a fixed exponent since \(\ell\) is a small power of \(\log X\). The dyadic count is then \(\gg X/(\log X\,[L:\mathbb Q])=X^{1-o(1)}\).

For the moving center, choose \(\ell\) in its specified dyadic range not dividing \(g\), and take as \(q_0\) a prime factor of \(e\) with \(\ell\nmid v_{q_0}(e)\). The sum of the logarithms of the primes in the dyadic range exceeds \(\log g\) by the prime number theorem and the choice of \(C\). Use the compositum with \(F=\mathbb Q(\zeta_\ell,\zeta_e)\). The Kummer group's normal subgroup \(\operatorname{Gal}(L/K)\) is the full derived subgroup: conjugation by an element mapping to \(u\ne1\) in \((\mathbb Z/\ell)^\times\) acts on all its coordinates by \(u\), so its commutators cover the subgroup. Thus \(K\) is the maximal rational abelian subfield of \(L\), and \(L\cap F=K\). The selected Frobenius is compatible with being trivial on \(F\), hence with \(p\equiv1\bmod e\). The compositum is abelian over \(K\), and its Hecke characters are products of the Kummer factors and factors from \(F/K\). The latter come by restriction from Dirichlet characters of modulus \(\operatorname{lcm}(e,\ell)\); their conductor divides that rational modulus extended to \(K\) by local norm pullback. This adds only \(O(\ell\log(e\ell))\) to (3).

For these primes \(r=ap-e\lfloor ap/e\rfloor=a\). Include in \(S\) all prime factors of \(e\), the nonzero values \(ei-a\) for \(|i|\le H+1\), and the nonzero cleared polynomial values \(e^{\deg P}P(i-a/e)\) in the same range. These integers have total logarithmic size \(O_{\mathcal P}(H\log(e(H+2))+\log e)\). Thus (3) and the added cyclotomic conductor again give at most \(O_{\mathcal P}(b_{\mathcal P}\log X)+o(\log X)\) for the full log parameter. The logarithm of the compositum degree is \(o(\log X)\): the number of Kummer primes is \(O_{\mathcal P}(\log X/\ell+\log e)\), and each contributes \(\log\ell\) to the log degree.

A real Hecke character in the compositum factors through \(F/K\). Its Hecke \(L\)-function is a product of the Dirichlet \(L\)-functions of its extensions to \(\operatorname{Gal}(F/\mathbb Q)\); a simple real exceptional zero must belong to a real Dirichlet factor, since nonreal extension factors occur in conjugate pairs. Any such conductor is at most \(e\ell=X^{o(1)}\), so Siegel's theorem gives \(1-\beta=X^{-o(1)}\) as a lower bound in exponent scale. Even if the exceptional term is not negligible, the dyadic main term has the required size: for \(D(x)=\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\), \(D(X)/D(2X)\le(1+o(1))/2\) by comparison with \(x(1-x^{\beta-1})/\log x\), and \(D(2X)=X^{1-o(1)}\). The endpoint errors in Theorem 1.4 are relative to these main terms, and made smaller than a fixed constant by the choice of \(b_{\mathcal P}\). The same dyadic conclusion follows.

## 3. Use the same coloring at the anchors

At an interior center \(n_0=\lfloor ap/e\rfloor\), the step at \(n_0+i\) is \((ei-r)/e\bmod p\), where \(1\le r=ap-en_0<e\). In the fully smooth range, the numerator and denominator, together with the cleared polynomial targets, have every prime factor in \(S\).

If \(\ell\nmid e\), choose a nonnegative shift \(D\) large enough and such that \(eD\equiv-r\bmod\ell^k\), with \(\ell^k>e(H+2)\). Then \(v_\ell(ei-r)=v_\ell(D+i)\) at every step in the window. The smooth cumulative color of \((n_0+i)!\) differs by a constant from \(F_\ell(D+i)\). If \(\ell\mid e\) the numerator is a unit, and the color advances by \(-v_\ell(e)\bmod\ell\) at each step. For the simultaneous ranges this is nonzero since \(e<\ell^\ell\). The resulting color cycles with period \(\ell\). At the lower endpoint use the ordinary factorial steps; at the upper endpoint Wilson reflection inverts the character, since all signs have trivial character.

For a fixed polynomial target, if \(\ell\mid e\) its cleared numerator is a unit modulo \(\ell\) (its leading coefficient times \((-r)^{\deg P}\)), so its character color is constant. If \(\ell\nmid e\), factor \(P\) into powers of distinct irreducible polynomials over \(\mathbb Q\). Excluding finitely many \(\ell\) depending only on the fixed list, the primitive factors have simple roots modulo \(\ell\), and distinct ones have no common root. Each root lifts uniquely, and in its root ball the valuation equals its factor multiplicity times the valuation of distance to that root, with the other factors units. Thus the target color is constant outside the root balls, and constant on each shell of each ball. A shell is the difference of two single residue classes modulo consecutive powers of \(\ell\), and the exact residue-class discrepancy in §1 is \(O(1)\). Up to \(\ell^k>|I|\) there are \(O_{\mathcal P}(1+\log_\ell(2+|I|))\) shells, and beyond that at most one point per root. Hence (1) follows, also if the polynomial vanishes at a row (then it cannot give a hit there). The upper endpoint uses the same argument for \(P(-1-i)\) and the reversed color. The stated inequality on the simultaneous parameters ensures both that all prescribed numerator sizes are \(\le Y\) and that the interval radius is much larger than \(\ell^2\).

For (2), only the linear step factors are involved. A step can contain an unprescribed prime \(q>Y\), but there are at most
\[
 O\left(H\sum_{Y<q\le E(H+2)}q^{-1}+\pi(E(H+2))\right)=O(H\rho)
\]
such steps. Indeed \(q>e\) and a step is one class modulo \(q\); prime Mertens with a classical error term gives the stated harmonic sum from \(\log(E(H+2))-\log Y=O(\rho\log Y)\), and \(\pi(E(H+2))=O(H\rho)\). Split at these steps. Between them the exact-radix or cyclic count has \(O(\ell)\) discrepancy, regardless of the color change at a split. Summing gives (2), and \(\ell^2\rho=O(L_2^{-\eta})\) makes the relative error small on the claimed subintervals.

## 4. A constant rotation at the moving center

For the moving-center prescription, \(q_0\mid e\) and \(q_0\nmid a\), so the numerator \(ei-a\) is a unit at \(q_0\) for every step. All other factors are neutral. The factorial color advances by the same nonzero increment \(-v_{q_0}(e)\bmod\ell\) at every step, giving discrepancy at most one on any interval. A polynomial color is likewise constant if its leading coefficient is a \(q_0\)-unit, since the cleared polynomial is then a \(q_0\)-unit at every offset.

For the remaining polynomial cases \(q_0\) is in a fixed finite set and therefore \(q_0\ne\ell\) for large \(X\). Here is a general discrepancy argument that allows ramified roots or repeated roots. Work in a splitting field over \(\mathbb Q_{q_0}\) for the fixed polynomial. Write \(\xi_j\) for its roots shifted by \(a/e\). The valuation of \(P(i-a/e)\) is a constant plus the sum, with multiplicity, of \(v_{q_0}(i-\xi_j)\). Use the valuation normalized on \(\mathbb Q_{q_0}\). A root of negative valuation contributes a constant on integer offsets. For any other root, the threshold \(v_{q_0}(i-\xi_j)\ge t\) on integer \(i\) is empty or a single class modulo \(q_0^{\lceil t\rceil}\), by the ultrametric inequality; the possible finite values have a bounded denominator depending only on the degree. Truncate at a level \(k\) where \(q_0^k>|I|\), deleting at most one offset per root at that height. Below it there are \(O_{\mathcal P}(1+\log(2+|I|))\) distinct threshold balls over all roots. They form a laminar family, since integer residue classes at prime-power moduli are nested or disjoint. Partition into the atoms given by each ball minus its maximal proper child balls, and the complement of the maximal balls. The polynomial color is constant on each atom. Along each constituent residue class the factorial color still rotates primitively: its step is multiplied by a power of \(q_0\), which is coprime to \(\ell\). Each ball therefore has discrepancy at most one for any specified color; inclusion and subtraction over the laminar family incurs total discrepancy at most twice the number of balls plus one, and the deleted offsets cost \(O_{\mathcal P}(1)\). This gives the claimed polynomial bound. The argument also covers the absence of a hit when the polynomial value is zero.

In none of these ranges is a bound obtained for unrestricted square-owning primes at a fixed row.
