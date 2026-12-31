# Two-color capacity and arbitrary fixed period exclusion in actual prime grids

31 December 2026. Further exact follow-up to the elementary prime-seed source theorem and its minimal power-contact classification. The point is to control **selected original contacts reused across auxiliary colors**, without a large-rank or native-bank hypothesis. A separate elementary partition plus the classical gcd theorem excludes every fixed small seed period in almost all prime-seed incidences. These results do not bound unrestricted high-height source banks.

Fix coprime multiplicatively independent integers \(a\ge2,\ |c|>1\), signed \(c\). Let \(L\to\infty\), with prime seed labels \(n\in[L/2,L]\) and available ordinary-to-\(a\) auxiliary primes \(\ell\in[L,4L]\), omitting a coincident endpoint if prime. For every actual odd prime source \(q\ne\ell\) dividing \(\Phi_{2\ell}(a^n,c)\), its ratio \(z=-a^n/c=g^n/c\), where \(g=-a\bmod q\) and \(n\) is odd, has exact order \(\ell\). The following first result does not even require the source to be low-residue or to have nonzero symbol summand.

**Theorem 1 (unrestricted two-color capacity).** If a single prime \(q\) occurs at two distinct auxiliary colors in this prime grid, it occurs on at most two pairs total: precisely one seed at each of those two colors. No actual source prime occurs at three distinct auxiliary colors. In particular every multi-color source is necessarily a selected original contact at all the low-residue occurrences under consideration.

**Proof.** Suppose \(q\) occurs at \((n_1,\ell_1),(n_2,\ell_2)\) with \(\ell_1\ne\ell_2\). The quotient of the two primitive residues \(z_1,z_2\) has exact order \(\ell_1\ell_2\), because they lie in coprime-order subgroups. Since \(z_1/z_2=g^{n_1-n_2}\), it follows that \(\ell_1\ell_2\mid\operatorname{ord}_q(g)\), hence both auxiliaries divide \(\operatorname{ord}_q(a)\). The same seed cannot occur at two colors, since its residue has one exact order.

If another seed \(n'_1\) has the same color \(\ell_1\), then \(g^{n_1-n'_1}\) has order dividing \(\ell_1\), and hence its \(\ell_2\)-primary component is trivial. Since \(\ell_2\mid\operatorname{ord}_q(g)\), this forces \(\ell_2\mid n_1-n'_1\). But the two seeds lie in an interval of width at most \(L/2<\ell_2\), so \(n'_1=n_1\). Similarly there is only one seed at color \(\ell_2\). If a third color \(\ell_3\) occurred, the first-and-third pair would give \(\ell_3\mid\operatorname{ord}_q(g)\). The original difference \(g^{n_1-n_2}\) has exact order \(\ell_1\ell_2\), so \(\ell_3\mid n_1-n_2\), again impossible. This proves the statement. ∎

For a single-color low-residue \(q\) write \(d=\operatorname{ord}_q(a)=\ell^b e,\ b=0\) or 1, \(\ell\nmid e\). If two seeds occur, their ratio quotient has order dividing \(\ell\), so \(e\mid n-n'\). Thus all occurrences lie in one congruence class modulo \(e\); if \(b=0\), this is the exact base-order period. This standard monochromatic condition may allow many seeds, but no second auxiliary color can coexist with two of them by Theorem 1.

## 2. Excluding every fixed small seed period unconditionally

**Theorem 2.** For any fixed real \(T\ge2\), uniformly in the indicated available ordinary auxiliary \(\ell\), all but \(o_{a,c,T}(L/\log L)\) of the prime seeds in \([L/2,L]\) admit an actual low-residue source \(q\) with nonzero weighted contribution in the elementary norm congruence, and with
\[
                 e=\operatorname{ord}_q(a)/\ell^b>T.
\]
More precisely such a \(q\) can be required not to have \(e\mid H\), with \(H=\operatorname{lcm}(1,\ldots,\lfloor T\rfloor)\). The assertion is unconditional in the original eventual-squarefree question; it uses only ordinary availability of \(\ell\) and the named classical gcd theorem. Since it holds for each fixed \(T\), there exists an arbitrarily slowly diverging diagonal cutoff \(T(L)\to\infty\) for which the same almost-all-prime-seed conclusion holds.

**Proof.** Fix \(H\) as above. Partition the entire positive integer prefix \(1\le n\le\lfloor L\rfloor\) into the \(H\) progressions \(n=r+Hj\), \(1\le r\le H,\ j\ge0\). For large \(L\), \(\ell>H\) and all progression lengths are less than or equal to \(\ell\), while \(\ell\nmid H\). In the elementary low-residue mixed-incidence theorem, a low-residue source with \(e\mid H\) is absorbed on this progression. Uniformly across all residue classes, the absorbed prime inventory is small.

In the c-only case \(b=0\), absorbed \(d=e\mid H\) implies \(q\mid a^H-1\). Since \(q>\ell\to\infty\), no such prime remains for sufficiently large \(L\). In the selected case \(b=1\), \(d=\ell e\mid \ell H\). The actual ratio order implies \(-c\in\langle a\rangle\), so \(q\mid a^{\ell H}-1\) and \(q\mid |c|^{2\ell H}-1\). Consequently the total number \(B_\ell\) of absorbed low-residue primes in all progressions is at most
\[
 \frac{\log\gcd(a^{\ell H}-1,|c|^{2\ell H}-1)}{\log(\ell+1)}
                      =o_{a,c,H}(\ell/\log\ell).
\]
This is the same classical Bugeaud–Corvaja–Zannier theorem, Math. Z. 243 (2003), 79–84, [doi:10.1007/s00209-002-0449-z](https://doi.org/10.1007/s00209-002-0449-z), now evaluated at exponent \(\ell H\) with \(H\) fixed. It is uniform for \(\ell\in[L,4L]\). No uniform effective rate as \(H\) grows is asserted.

On each progression, an absorbed \(q\) that has any compatible phase contributes a constant to the elementary norm-sum identity outside at most one hole modulo \(\ell\) and one exact norm-depth exception modulo \(q\). This is precisely the elementary LTE baseline from the previously audited mixed-source theorem (it includes actual arbitrary norm valuations). On the current progression length \(\le\ell<q\), each class occupies at most one position. Incompatible absorbed primes contribute identically zero. Thus their sum on that progression is constant except at most \(2B_\ell\) positions.

The right-hand target is the same affine-exponential function of \(j\), with nonzero linear coefficient \(\beta_\ell(a)H\), since the auxiliary is ordinary and \(\ell\nmid H\). Its matching set with any constant has at most \(2+\sqrt{2\ell}\) positions, by the prior elementary pair-difference bound plus the single singular affine match; the bound holds on every interval of length \(\le\ell\). Higher residue-depth primes have zero weighted contribution. Hence in the absence of a nonzero mixed source with \(e\nmid H\), each progression has at most \(2B_\ell+2+\sqrt{2\ell}\) possible positions. Summing over the fixed \(H\) progressions, the total is
\[
 H(2B_\ell+2+\sqrt{2\ell})=o_{a,c,H}(L/\log L).
\]
This bound over *all integers* in the prefix also bounds excluded prime seeds. Every remaining prime seed requires a genuine nonzero mixed source, and \(e\nmid H\) implies \(e>T\). If the chosen endpoint \(n=\ell=L\) was prime, remove that one position harmlessly.

Finally choose increasing integers \(T_m\) and increasing thresholds \(L_m\) large enough that for all \(L\ge L_m\) the uniform exceptional count for fixed \(T_m\) is at most \(L/(m\log L)\). On \(L_m\le L<L_{m+1}\) use cutoff \(T(L)=T_m\), also choosing thresholds so \(T_m\le L_m^{1/4}\) if desired. This diagonal argument gives an unbounded cutoff but no quantitative growth rate from the ineffective gcd theorem. ∎

## 3. Uniform source-capacity consequence on these surviving incidences

For a surviving source with \(e>T(L)\), if it occurs in multiple colors it supplies at most two incidences by Theorem 1. Otherwise all its prime seeds lie in one class modulo \(e\). If the class is not a unit class, at most one prime seed lies in it (a prime factor common to the class and \(e\)). If the class is a unit class and \(e\le\sqrt L\), Brun–Titchmarsh applied to primes \(n\le L\) gives
\[
                \#\{n\}\ll L/(\varphi(e)\log L)
                       \ll L/(\sqrt{T(L)}\log L),
\]
using the elementary bound \(\varphi(e)\ge\sqrt{e/2}\) (verify prime-power factors, with the only loss at 2). For \(e>\sqrt L\), the simple integer-spacing bound gives \(\#\{n\}\le\sqrt L+1\). Thus every source prime can supply at most
\[
           O\!\left(2+\sqrt L+\frac{L}{\sqrt{T(L)}\log L}\right)
                    =o(L/\log L)
\]
of these selected incidences, uniformly across all auxiliary axes. This is true actual-source capacity, not a uniform distribution heuristic.

For base \(a=2\), the previously verified named Ogarko v2 Theorem 1.1 gives \(\gg L/\log L\) ordinary auxiliaries in \([L,4L]\); together with Theorem 2 this supplies \(\gg (L/\log L)^2\) surviving distinct incidences. Therefore their true union of actual source primes has cardinality \(\omega(L/\log L)\) at logarithmic height \(O_{a,c}(L^2)\). For general base a, the same inference requires that ordinary auxiliary supply; Theorems 1 and 2 themselves hold for each available ordinary auxiliary. The new content is the two-color capacity plus unavoidable diverging prime-to-auxiliary seed period, not a sharp global bank lower bound.

In particular, no high-height upper bound on unrestricted type-1/2/3 source banks is proved, and this does not establish any original fixed-shift repeated square owner or squarefree-infinitude theorem.
