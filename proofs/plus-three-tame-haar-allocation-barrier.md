# A full tame Haar coupling for the fixed shift 2^n+3

22 December 2026. **Scope:** a limitation of purely tame, fixed-congruence Frobenius allocation arguments. The coupling below concerns the formal radical Galois Haar measure. It is not a law for actual square hits, their wild digits, their least positive representatives, or the distribution of first contacts. It gives neither squarefree infinitude nor a new actual square-owner exclusion.

## Statement

Use the radical Galois model for the pair \((2,-3)\). Let \(\mu\) denote normalized Haar measure on the genuine infinite rational radical Galois group. For a group element \(g\), interpret its tame supporting condition locally at every auxiliary prime \(q\) as the congruence
\[
 a_q n_q=b_q\bmod q^{t_q},\qquad
 t_q=v_q(\sigma_q-1),
\]
where \(\sigma_q\in\mathbb Z_q^\times\) is its cyclotomic coordinate and \(a_q,b_q\) are the corresponding Kummer logarithms of \(2,-3\). The case \(t_q=0\) imposes no restriction (the Haar-null case \(t_q=\infty\) can be discarded). For a genuine prime Frobenius at finite level, these congruences are the corresponding components of \(2^n\equiv-3\bmod p\); since the cyclotomic action on the roots of unity of that order is trivial, conjugation scales both logarithms by the same unit, preserving the equation.

Let \(E\) be the event that the congruence is soluble at every \(q\). Let \(E_*\) be the event that it is soluble in units \(n_q\in\mathbb Z_q^\times\) at every \(q\), equivalently the two tame order components are equal everywhere. The two exact *formal* masses from the previous [ordinary cutoff computations](plus-three-ordinary-square-cutoff.md) are
\[
 \delta=\mu(E)=\frac{879}{1456}
       \prod_{q\ge5}\left(1-\frac{q}{q^3-1}\right)
      =\frac{879}{920}\prod_q\left(1-\frac{q}{q^3-1}\right),
 \qquad
 \delta_*=\mu(E_*)=\frac{71}{208}
       \prod_{q\ge5}\left(1-\frac{2q}{q^3-1}\right).
\]

There exists a finite measure on pairs \((g,n)\), where \(g\in E\), \(n\in\widehat{\mathbb Z}\), with first marginal \(\mu|_E\), second marginal \(\delta\lambda\), and supported on pairs satisfying every tame congruence above. Here \(\lambda\) is normalized additive Haar on \(\widehat{\mathbb Z}\).

The analogous statement holds with \(E_*,\widehat{\mathbb Z}^{\times},\delta_*\lambda_*\), where \(\lambda_*\) is normalized multiplicative Haar on the profinite units. In particular, for every clopen exponent set \(A\) in the respective space,
\[
 \mu\{g\in E:\text{some }n\in A\text{ is tame compatible with }g\}
 \ \ge\delta\lambda(A),
\]
and likewise for \(E_*,\delta_*,\lambda_*\).

## 1. Kummer coordinates and entanglement

Apply [Moree–Stevenhagen, Computing higher rank primitive root densities, Theorem 2.5](https://arxiv.org/abs/1203.4313) to the positive saturated generators \(2,3\) (the sign is a root of unity). The ambient automorphism group has Kummer coordinates in \(\widehat{\mathbb Z}^2\) and the cyclotomic coordinate in \(\widehat{\mathbb Z}^{\times}\). The true subgroup is of index four, with the two quadratic compatibility conditions for \(\sqrt2,\sqrt3\), of discriminants eight and twelve. In particular, each fixed cyclotomic coordinate permits exactly one parity for each of the two 2-adic Kummer coordinates, and there is no additional relation on their higher bits or on any odd-primary Kummer coordinates. The two quadratic conditions are entirely at the cyclotomic primes 2 and 3.

Consequently, under true group Haar, the cyclotomic coordinates have independent Haar distributions. Conditional on them, the Kummer coordinates at odd primes are independent uniform \(q\)-adic integers. At 2 they are independent uniform integers of the prescribed parities. Passing from \(3\) to \(-3\) changes no odd-primary logarithm; modulo \(2^t\) it adds \(2^{t-1}\) to the logarithm of \(3\). The parity of the resulting \(b_2\) is the character of \(-3\), namely zero when the cyclotomic coordinate is \(1\bmod3\) and one when it is \(2\bmod3\).

We use reduction of these coordinates modulo \(q^{t_q}\). All the uniformity assertions are on finite residue sets or their inverse limits, so do not require a prime-distribution asymptotic for actual infinite support.

## 2. All odd-primary coordinates

For fixed \(t\ge0\), take independent uniform \(a,b\bmod q^t\). Put \(v=\min(v_q(a),t)\), so the generated subgroup has order \(q^{t-v}\). The congruence \(an=b\bmod q^t\) is soluble exactly when \(q^v\mid b\). Its probability is
\[
 s_q(t)=\sum_{j=0}^{t-1}(1-1/q)q^{-2j}+q^{-2t}
       =\frac{q+q^{-2t}}{q+1}.
\]
The probability of equal orders (the same truncated valuation for \(a,b\)) is \(e_q(t)=2s_q(t)-1\), by symmetry. Given the cyclotomic coordinate, \(a\), and support, if \(v<t\) the quotient \(b/q^v\) is uniform modulo \(q^{t-v}\), and division by the unit \(a/q^v\) yields a uniform solution residue \(n\bmod q^{t-v}\). If \(v=t\) there is no restriction. Upon extending the solution by independent uniform free \(q\)-adic digits, its law is Haar on \(\mathbb Z_q\), even conditional on \(t,a\) and support.

Given equal orders, the identical argument uses a uniform unit \(b/q^v\) if \(v<t\); extend within the local unit group, or choose a Haar unit if \(v=t\). The result is Haar on \(\mathbb Z_q^\times\). This conditional uniformity will also handle the entanglement dependence on the cyclotomic coordinate at 3.

For Haar cyclotomic coordinates at odd \(q\), \(\Pr(t=j)=q^{-j}\) for \(j\ge1\), and \(\Pr(t=0)=1-1/(q-1)\). Thus the averages of \(s_q,e_q\) are respectively \(1-q/(q^3-1)\), \(1-2q/(q^3-1)\). At \(q=3\), conditional on the cyclotomic class \(1\bmod3\) (so \(t\ge1\)), the corresponding averages are \(10/13,7/13\). Conditional on \(2\bmod3\), both are one. The uniform extension law still holds conditional on either class.

## 3. The joint contribution at 2 and 3

Write \(u\) for the cyclotomic coordinate modulo eight and \(v\) for its class modulo three. These are independent and uniform on their unit classes. The parity of \(a_2\), the logarithm of 2, is odd for \(u=3,5\) and even for \(u=1,7\). The parity of \(b_2\), the logarithm of \(-3\), is even for \(v=1\) and odd for \(v=2\), by quadratic reciprocity.

For \(u=3,5\), \(a_2\) is odd, so support at 2 is automatic and the compatible \(n_2\) is uniform within the parity of \(b_2\), after extending uniformly in the free higher digits. For \(u=7\), \(t_2=1\), so support precisely requires \(v=1\); then the order has trivial 2-primary part and the parity and all higher digits may be chosen freely.

For \(u=1\), \(t=t_2\ge3\). Support requires \(v=1\); then both logarithms are even. Dividing both by two reduces to the independent uniform model modulo \(2^{t-1}\). Conditional on \(u=1\), the probabilities for \(t\ge3\) are \(2^{2-t}\). Hence the support probability is
\[
 \sum_{t\ge3}2^{2-t}
        \left(\frac23+\frac13\,4^{-(t-1)}\right)
       =\frac{19}{28}.
\]
Conditional on support the local exponent can be extended to Haar on all \(\mathbb Z_2\), by the same uniform-log argument as in Section 2. The equal-order probability in this component is \(2(19/28)-1=5/14\), and the unit extension is Haar on \(\mathbb Z_2^\times\).

Combining with the conditional 3-primary support probability, the complete table for the integer-exponent sample is:

| Cyclotomic classes \((u,v)\) | Support mass at 2 and 3 | Compatible parity law |
|---|---:|---|
| \(3,5;\ 1\) | \(5/26\) | even |
| \(3,5;\ 2\) | \(1/4\) | odd |
| \(7;\ 1\) | \(5/52\) | freely selectable |
| \(1;\ 1\) | \(95/1456\) | Haar parity |
| remaining classes | zero | — |

The sum is \(879/1456\). In the freely selectable third component, choose parity even with probability \(4/5\) and odd with probability \(1/5\), with subsequent free higher digits independent Haar. Then
\[
 \frac5{26}+\frac45\frac5{52}
   =\frac14+\frac15\frac5{52},
\]
so both integer parities receive exactly the same total mass, including the last component split equally. Conditional on each parity, the 2-adic extension is uniform. Thus the resulting marginal at 2 is precisely Haar after normalizing by the total support mass. The extension at 3, and at every \(q\ge5\), is Haar independent of the selected 2-adic parity and higher digits, by Section 2 and the entanglement description.

For the equal-order event, the first row of this table is excluded because \(a_2\) is odd and \(b_2\) even. The second has mass \(1/4\) unchanged; the third has mass \((1/8)(7/13)=7/104\), and the fourth mass \((1/8)(7/13)(5/14)=5/208\). The total is \(71/208\). In the second and fourth components the local solution within the unit group is uniformly extensible to Haar units, and in the third all unit digits are free. This time no parity balancing is needed.

Independent free-digit extensions across the countable local coordinates now give the required pair measures, by sampling the group element conditional on support, then applying these rules to choose the exponent; multiplying by the mass of support restores the unnormalized first marginal. The second marginal is exactly the stated multiple of Haar.

## 4. Capacity consequence and its limitations

In cutoff arguments for integer exponents through \(X\), a prime above the period cutoff can generally cost one row. At a prime cutoff \(C X\log X\) the formal supplied capacity per \(X\) is \(C\mu|_E\). If \(C\ge1/\delta\), multiplying our pair measure by \(C\) produces an allocation supported on every formal tame compatibility condition with row marginal \(C\delta\lambda\ge\lambda\). Any hypothetical first-contact demand \(f\lambda\), \(0\le f\le1\), including the restriction to the formal-small-prime safe set, is met by retaining the fraction \(f(n)/(C\delta)\) of this pair measure. Thus **all finite congruence Hall capacity inequalities are consistent with full coverage** in this model. The same argument for prime exponent rows at cutoff \(CX\) uses \(C\ge1/\delta_*\).

This is a barrier to raising cutoff constants by tame capacity allocations alone, even if arbitrarily many fixed-level Kummer congruences are enforced. The thresholds are about 1.82 in units of \(X\log X\) and 3.53 in units of \(X\), respectively. It is a sufficiency bound for formal capacity, not a claim that Hall capacity is already saturated for smaller cutoffs.

No equality between actual infinite-support prime densities and the formal Haar masses is needed or claimed. The known Chebotarev theorem for each fixed finite level motivates those capacities; every formal allocation can pass the fixed congruence compatibility tests, even though the actual first contacts may not implement it. Numerical inequalities involving the least representatives of tame or wild logarithms as \(p\) grows, prime heights, or genuine lift data are not constraints of this formal model. In particular, it is entirely consistent with the theorem that actual squarefree rows have positive density. The result merely identifies why a successful stronger argument needs information beyond this allocation mechanism.

## 5. A positive-mass version for general independent fixed shifts

For every fixed rational base \(A>1\) and fixed negative rational target \(B=-c<0\), \(c>0\), with multiplicatively independent \(A,|B|\), the same type of formal barrier holds with some positive constant \(\kappa\) depending on the pair. In this generality we do not claim a coupling of the entire supporting mass, nor an explicit optimal constant; rather, a positive-mass subfamily alone suffices to put a finite ceiling on what purely tame congruence allocation can achieve.

Indeed, let \(r_1,r_2>0\) be a basis of the saturation in \(\mathbb Q_{>0}^{\times}\) of the group generated by \(A,|B|\). This is a rank-two free abelian group: using the rational prime valuations embeds it into a finite-rank integer lattice, and taking saturation amounts to intersecting the rational span of the two independent vectors with that lattice. Write the exponent vectors of \(A,|B|\) as the two rows of a nonsingular integer matrix \(L\) in this basis. Let \(S\) contain 2, the prime divisors of \(\det L\), and every prime dividing the discriminants of \(\mathbb Q(\sqrt{r_i})\) for \(i=1,2\). These are finitely many primes.

Use the same radical-group theorem. Outside \(S\) the local cyclotomic and Kummer coordinates are independent Haar and the matrix \(L\) is invertible over \(\mathbb Z_q\), so the original two logarithms are independent uniform. Their support and equal-order probabilities and uniform exponent extensions are exactly those in Section 2.

At the finitely many primes in \(S\), choose a cylinder of cyclotomic coordinates \(\sigma\) such that \(\sigma\equiv1\) modulo every quadratic discriminant and \(t_q=v_q(\sigma_q-1)\) is fixed and finite. These valuations may be prescribed arbitrarily large subject to the displayed congruence; for each \(q\in S\) it suffices to choose \(\sigma_q=1+q^{t_q}\bmod q^{t_q+1}\) with \(t_q\) at least the exponent of \(q\) in each conductor. The forced parities of the saturated Kummer coordinates at 2 are then both even.

At odd \(q\in S\), set both saturated Kummer logarithms to zero modulo \(q^{t_q}\). This makes both original logarithms zero. At 2 the negative sign contributes \(2^{t_2-1}\) to the second original logarithm. Choose \(t_2\ge v_2(\det L)+2\) and prescribe the saturated logarithm vector
\[
 x=L^{-1}\begin{pmatrix}0\\2^{t_2-1}\end{pmatrix}
       \in 2\mathbb Z_2^2\quad\bmod 2^{t_2}.
\]
The integrality and evenness follow from the adjugate formula for \(L^{-1}\); the choice respects the forced parities. Adding the negative-sign contribution then makes both original logarithms zero modulo \(2^{t_2}\). Each of the finitely many radical congruences selected at \(q\in S\) has positive conditional Haar probability.

Both order components are therefore trivial at every \(q\in S\): no restriction on the exponent remains there. Choose its local coordinate independently Haar in the applicable group. Outside \(S\), impose either support or equal orders and extend the local solution as in Section 2. The infinite product of the corresponding probabilities is positive because \(\sum_{q\notin S}q/(q^3-1)\) converges. The resulting formal subfamily has positive Haar mass \(\kappa\) in the integer case and \(\kappa_*\) in the prime-row unit case. Its compatible exponent coupling is Haar after normalization, by conditional independence. Thus the formal capacities of just these subfamilies already admit every row demand at cutoff coefficients \(C\ge1/\kappa\), respectively \(C\ge1/\kappa_*\), exactly as in Section 4. All restrictions used to define the subfamilies are on tame radical data; no claim is made about their actual square depths, least hits, or prime heights.
