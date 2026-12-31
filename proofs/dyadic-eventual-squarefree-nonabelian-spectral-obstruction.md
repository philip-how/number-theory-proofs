# A 0.501-quasi-GRH corollary, and a spectral obstruction to eventually-squarefree dyadic shifts

This follows the finite-Kummer compatibility and ordinary residual-index obstruction in [the companion proof](dyadic-eventual-squarefree-ordinary-residual-tail.md). Write \(N\) for the base-2 non-Wieferich primes, \(r(p)=(p-1)/\operatorname{ord}_p(2)\), and \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\) for odd prime \(\ell\). Put \(F_\ell=\mathbb Q(\zeta_\ell)\), \(M_\ell=\mathbb Q(2^{1/\ell})\), and \(L_\ell(s)=\zeta_{M_\ell}(s)/\zeta_{\mathbb Q}(s)\). This last function is the unique nonabelian irreducible Artin factor for the Frobenius group of \(K_\ell\); it is an entire Hecke L-function, as proved below. The cited inputs are Ogarko, arXiv:2612.36233v2, Proposition 7.1, and the classical finite Chebotarev/Kummer calculation supplied in the companion. The result concerns the distinct **eventual-squarefree-shift** question, not the fixed-shift squarefree-infinitude P case of Erdős #1102.

## 1. Statements

For any fixed \(\eta>0\), define the exceptional field-index set
\[
E_\eta=\{\ell\text{ odd prime}:L_\ell(\rho)=0\text{ for some nontrivial zero }\rho=\beta+i\gamma,\ 
\beta>0.501,\ |\gamma|\le\eta\sqrt{\log\ell}\}.
\]
Here nontrivial zeros are counted in the critical strip.

**Unconditional spectral obstruction.** If there exists any positive integer \(c\) such that \(2^n+c\) is squarefree for all sufficiently large \(n\), then for every fixed \(\eta>0\),
\[
\sum_{\ell\in E_\eta}\frac1\ell=\infty.
\]
Thus such a shift would entail a harmonically divergent family of prime-radical base-2 fields whose *nonabelian Artin factor* has a zero to the right of \(0.501\), already at heights at most \(\eta\sqrt{\log\ell}\). This is not an implication arising merely from common zeros of the rational zeta function or the cyclotomic abelian factors; those are removed in the proof. It does not claim that zeros in different nonabelian factors must be distinct.

**Conditional converse at the level needed here.** If \(\sum_{\ell\in E_\eta}1/\ell<\infty\) for even one fixed \(\eta>0\), then for each fixed odd \(c>1\) and all sufficiently large \(X\), at least \(0.001X/\log X\) distinct ordinary primes \(p\in(X,11X)\) satisfy \(p^2\mid 2^n+c\) for infinitely many \(n\). In particular no positive integer shift is eventually squarefree, including the elementary cases \(c=1\), \(4\mid c\), and \(c=2d\) with \(d\) odd.

A sufficient but stronger assumption is \(0.501\)-quasi-GRH for the nonabelian factors \(L_\ell\) alone. In particular \(0.501\)-quasi-GRH for the Dedekind zeta functions of prime-radical base-2 fields suffices. This is strictly weaker than RH for those fields and assumes no RH for any shift-dependent field. More strongly, the nonabelian-factor criterion requires no hypothesis on rational zeta or Dirichlet L-function zeros. Its exceptional-field version allows infinitely many violations of that zero-free strip, provided their low-height field indices have convergent reciprocal sum.

The spectral obstruction is an unconditional implication using the cited determinant theorem; it does not establish whether the exceptional set actually has a divergent or convergent reciprocal sum.

## 2. Sharpening the explicit local cutoff

In the companion proof, the lower finite-compatible density for any fixed odd \(c>1\) is bounded below by
\[
B=(855/1288)D,\qquad D=\prod_{q\ge3,\ q\ {\rm prime}}(1-q/(q^3-1)).
\]
Using the 94 odd primes \(q\le499\) and the same elementary tail integral gives
\[
D\ge \left(\prod_{3\le q\le499,\ q\ {\rm prime}}(1-q/(q^3-1))\right)(1-1001/998000)>0.80575,
\quad B>0.53487.
\]
Indeed \(q/(q^3-1)\le (1001/1000)q^{-2}\) for odd \(q\ge501\), and \(\sum_{m\ge501,\ m\ {\rm odd}} m^{-2}\le1/998\). Both strict rational comparisons were checked exactly by the following reproducible pseudocode:

~~~text
a=b=1
for q in odd primes 3..499:
    a *= q**3-1-q
    b *= q**3-1
A=a*996999; C=b*998000
assert A*100000 > C*80575
assert A*855*100000 > C*1288*53487
~~~

Ogarko's profile
\[
F(t)=\max(0,\min(11t/12-1,t/3,1-t/12)),\quad
I=\int F=1728/385,\quad R/I<0.5254231
\]
has support \([12/11,12]\), maximum \(4/5\), and the Wieferich set \(W\) satisfies \(\sum_{p\in W}F(p/n)\log p\le(R+o(1))n\).

For a large fixed cutoff \(Z\), including the odd squarefree-part primes of \(c\), take the finite-compatible Chebotarev set \(C_{Z,H}\) from the companion, with depth \(H\) large enough that its natural density \(\delta>0.53487\). In particular all tested valuations \(v_\ell(p-1)\) are at most \(H\), and all compatibility tests through \(Z\) hold for the actual target \(-c\). The tests for odd primes are stronger than required, but that is harmless. By scaled Chebotarev/PNT and subtracting the Wieferich profile,
\[
\sum_{p\in C_{Z,H}\cap N}F(p/n)\log p\ge(\delta I-R-o(1))n .
\]

Now set \(\alpha=4989/10000=0.4989\). Remove **all** primes \(p\) in this weighted support with some prime \(\ell\ge p^\alpha\) dividing \(r(p)\). The weighted interval Brun–Titchmarsh argument of the companion applies unchanged with this \(\alpha\). Explicitly, for \(\ell\) between \((12n/11)^\alpha\) and \(\sqrt{12n}\log(12n)\), partition the support into fixed bins of width \(\Delta\). In each bin, the count of primes \(p\equiv1\bmod\ell\) is at most \((4+o(1))\Delta n/(\ell\log n)\), uniformly in those \(\ell\). Weight each bin by its maximum \(F\) and by \(\log(12n)\), sum \(\ell\) using Mertens, then refine the partition. The upper asymptotic weighted cost is \(4I\log(1/(2\alpha))n+o(n)\). The larger \(\ell\) range has weighted cost \(o(n)\) by the product bound on primes of order at most \(\sqrt{12n}/\log(12n)\).

Here \(\log(1/(2\alpha))=\log(5000/4989)<11/4989\). The ordinary-compatible weighted survivors, after removing all these large-index-factor possibilities, have lower asymptotic weight per \(n\) strictly exceeding
\[
I(0.53487-0.5254231-44/4989)>0.002816.
\]
This comparison is rational. With \(n=\lfloor11X/12\rfloor\), dividing by \((4/5)\log(12n)\) and allowing the bounded rounding endpoints shows that there are more than \(0.003X/\log X\) survivors in \((X,11X)\), all ordinary, satisfying the local tests through \(Z\), with every prime factor of \(r(p)\) strictly less than \(p^\alpha\). No assertion of actual activity yet.

If desired, an entirely unconditional intermediate consequence under the hypothesis that \(c\) is eventually good is the following stronger local rank obstruction. Remove also primes with any \(\ell>Z\) having \(\ell^2\mid p-1\); their weighted cost is \(O(n/Z)\) by the Brun–Titchmarsh/elementary count from the companion. Take \(Z\) sufficiently large that the loss is \(<0.001n\). The remaining weight exceeds \(0.0018n\), giving \(>0.002X/\log X\) ordinary primes in every sufficiently large \((X,11X)\), each carrying an actual failed first-power test at \(Y<\ell<p^{0.4989}\), for any prescribed fixed \(Y\le Z\). (A good shift cannot have an active ordinary prime, so each survivor must fail some untested comparison.)

For the spectral arguments below there is no need to remove the high-depth exceptions: all untested prime factors of the residual index, regardless of exponent, will be removed.

## 3. Uniform splitting bound when low nonabelian zeros are controlled

For odd prime \(\ell\), \(K_\ell\) is Galois of degree \(m_\ell=\ell(\ell-1)\). The degree follows by Eisenstein for \(x^\ell-2\) and the coprime degree \(\ell-1\) of the cyclotomic factor. Its root discriminant satisfies \((\log|\Delta_\ell|)/m_\ell\ll\log(2\ell)\): the compositum discriminant bound follows by using the product integral-basis order in the compositum, together with the polynomial discriminant bound for \(x^\ell-2\) and the cyclotomic discriminant. For an unramified rational prime \(p\), \(\ell\mid r(p)\) is equivalent to complete splitting in \(K_\ell\).

### 3.1. Separating the nonabelian factor

The Galois group of \(K_\ell\) is \(C_\ell\rtimes C_{\ell-1}\), acting as the full affine group on the \(\ell\) roots of \(x^\ell-2\). Indeed all \(\ell(\ell-1)\) substitutions \(2^{1/\ell}\mapsto\zeta_\ell^b2^{1/\ell}\), \(\zeta_\ell\mapsto\zeta_\ell^a\) occur, by the degree just computed. The action is 2-transitive, so its permutation representation is the sum of the trivial representation and one irreducible representation \(\rho_\ell\) of dimension \(\ell-1\). Equivalently \(\rho_\ell\) is induced from any nontrivial character of the normal subgroup \(C_\ell=\operatorname{Gal}(K_\ell/F_\ell)\): the complement acts transitively and freely on its nontrivial characters, giving irreducibility. The remaining irreducibles are the \(\ell-1\) one-dimensional characters of the cyclic quotient; their squared dimensions together with \((\ell-1)^2\) exhaust the group order.

Artin factorization and induction now give
\[
\zeta_{K_\ell}(s)=\zeta_{F_\ell}(s)L_\ell(s)^{\ell-1},\qquad
\zeta_{M_\ell}(s)=\zeta_{\mathbb Q}(s)L_\ell(s),
\]
where \(L_\ell\) is the Artin L-function of \(\rho_\ell\). Since this representation is induced from a nontrivial one-dimensional character of the abelian extension \(K_\ell/F_\ell\), Artin reciprocity identifies its L-function with the corresponding nontrivial Hecke L-function over \(F_\ell\). It is entire by the usual Hecke theory (no Artin holomorphy conjecture needed). Its nontrivial zeros occur in \(\zeta_{K_\ell}\) with at least \(\ell-1\) times their own multiplicity. These factorization identities follow from induction formalism, including the ramified Euler factors.

### 3.2. Smoothed explicit formula

Fix \(\eta>0\), put \(a=\eta^2/32\), and choose the positive smoothing function
\[
\phi(t)=C_\eta e^{-a(\log t)^2}, \qquad C_\eta=e^{a(\log11)^2}.
\]
It is at least 1 on \([1,11]\). Its Mellin transform is entire:
\[
\widehat\phi(s)=C_\eta\sqrt{\pi/a}\,e^{s^2/(4a)},
\qquad |\widehat\phi(\beta+i\gamma)|\ll_\eta e^{-8\gamma^2/\eta^2}\quad(0\le\beta\le1).
\]

For a number field \(K\) of degree \(m\) and discriminant \(\Delta\), let \(S_K(X)=\sum_{\mathfrak p}\sum_{j\ge1}\log N\mathfrak p\,\phi(N\mathfrak p^j/X)\). The smoothed prime-ideal-power explicit formula gives
\[
S_K(X)
=X\widehat\phi(1)-\sum_{\rho}X^\rho\widehat\phi(\rho)
+O_\eta(\log|\Delta|+m).
\]
For clarity, the formula follows from Mellin inversion against \(-\zeta'_K/\zeta_K(s)\) at \(\Re(s)=2\) and shifting to \(\Re(s)=-1/2\). The pole at 1 gives the main term, nontrivial zeros give their negative residues with multiplicities, and the possible zero at 0 contributes \(O_\eta(m)\). No negative-integer trivial zero is crossed. The functional equation and absolute convergence at \(1-s\) give \(|\zeta'_K/\zeta_K(-1/2+it)|\ll\log|\Delta|+m\log(2+|t|)\), so the remaining integral is \(O_\eta(X^{-1/2}(\log|\Delta|+m))\); the Gaussian Mellin decay justifies the horizontal contour limit through heights avoiding zeros. The standard unit-interval zero-counting bound is \(\#\{\rho:T\le|\Im\rho|<T+1\}\ll\log|\Delta|+m\log(2+T)\), uniformly in \(K\). It can also be obtained from the real part of the logarithmic derivative of the completed zeta function at \(2+iT\) (positive zero terms in the Hadamard product and bounded \(\zeta'_K/\zeta_K(2+iT)\)). Thus the zero sum after smoothing is absolutely convergent and all constants here depend on the fixed smoothing, not on \(m,\Delta\).

Subtract the explicit formula for \(F_\ell\) from that for \(K_\ell\). The two simple-pole main terms cancel exactly, and the factorization above leaves the nontrivial zeros of \(L_\ell\), counted \(\ell-1\) times. Thus
\[
S_{K_\ell}(X)
=S_{F_\ell}(X)-(\ell-1)\sum_{\rho:\,L_\ell(\rho)=0}X^\rho\widehat\phi(\rho)
+O_\eta(\log|\Delta_\ell|+m_\ell+\log|\Delta_{F_\ell}|+[F_\ell:\mathbb Q]).
\]
The zero sum is over nontrivial zeros only. Coinciding zeros in the two factors are handled by their exact multiplicities. No estimate on the zeros of \(\zeta_{F_\ell}\) was assumed.

For \(\ell\notin E_\eta\), the nontrivial zeros of \(L_\ell\) with \(|\gamma|\le\eta\sqrt{\log\ell}\) have \(\beta\le0.501\). Their total contribution, multiplied by \(\ell-1\), in absolute value is \(O_\eta(X^{0.501}(\log|\Delta_\ell|+m_\ell))\), because these weighted multiplicities are bounded by those of \(\zeta_{K_\ell}\). For the higher zeros, use only \(\beta\le1\), and
\[
e^{-8\gamma^2/\eta^2}\le\ell^{-4}e^{-4\gamma^2/\eta^2}.
\]
Their weighted contribution is \(O_\eta(X\ell^{-4}(\log|\Delta_\ell|+m_\ell))\).

### 3.3. Bounding the cyclotomic term with no zeta-zero hypothesis

Uniformly for odd primes \(\ell\le(11X)^\alpha\),
\[
\frac{S_{F_\ell}(X)}{m_\ell}\ll_\eta \frac{X}{\ell^2}+\frac{\sqrt X\log(2X)}{\ell}.
\]
To prove this, for each rational unramified prime \(p\), let \(f\) be its residue degree in \(F_\ell\). The \(g=(\ell-1)/f\) prime ideals over \(p\) together contribute \((\ell-1)\log p\) at each power \(p^{fj}\). Apart from the degree-one \(j=1\) term, all these contributions are bounded by
\[
(\ell-1)\sum_{p,\ k\ge2}\log p\,\phi(p^k/X)\ll_\eta(\ell-1)\sqrt X\log(2X).
\]
Indeed \(\sum_{p^k\le T,\ k\ge2}\log p\ll\sqrt T\log(2T)\), by summing the elementary Chebyshev bound over \(2\le k\le\log_2T\). Partitioning into dyadic \(T\)-bands and using Gaussian decay in \(\log(T/X)\) proves the displayed smoothed estimate. The single ramified prime \(p=\ell\) is harmless: its prime-ideal power terms with rational exponent at least 2 obey the same bound, and the \(j=1\) term is \(O_\eta((\ell-1)\log\ell)\), absorbed into it for the stated \(\ell\)-range.

The degree-one \(j=1\) terms correspond to \(p\equiv1\bmod\ell\). Uniformly in that range of \(\ell\),
\[
\sum_{p\equiv1\bmod\ell}\log p\,\phi(p/X)\ll_\eta X/\ell+\sqrt X.
\]
For \(p\le\sqrt X\) use Chebyshev and boundedness of \(\phi\). For the remaining dyadic bands \(p\in[2^jX,2^{j+1}X]\), the upper endpoint \(T=2^{j+1}X\) is at least \(\sqrt X\). Brun–Titchmarsh gives \(O(T/(\ell\log X))\) primes in the progression up to that endpoint, because \(\ell\le(11X)^\alpha\) and \(\alpha=0.4989<1/2\) is fixed. Multiply by the maximum \(\phi\) on the band and by \(\log T\); the sum converges with bound \(O_\eta(X/\ell)\) since \(\sum_j 2^j(1+|j|)e^{-a(\log2)^2(|j|-1)^2}<\infty\). Multiplying by \(\ell-1\) and dividing by \(m_\ell=\ell(\ell-1)\), and similarly dividing the higher-degree term, proves the cyclotomic bound.

### 3.4. Summing over the nonexceptional fields

Each completely split \(p\in(X,11X)\) in \(K_\ell\) contributes at least \(m_\ell\log p\) to the nonnegative \(S_{K_\ell}(X)\). Combine §§3.2–3.3, divide by \(m_\ell\), and use the root-discriminant bounds. For \(\ell\notin E_\eta\) and \(\ell\le(11X)^\alpha\) this gives
\[
\sum_{\substack{X<p<11X\\p\ {\rm split\ in}\ K_\ell}}\log p
\ll_\eta \frac{X}{\ell^2}+\frac{\sqrt X\log(2X)}{\ell}
+X^{0.501}(1+\log\ell)+X\ell^{-4}(1+\log\ell).
\]
Sum over \(Z<\ell\le(11X)^\alpha\), \(\ell\notin E_\eta\). Since \(0.501+\alpha=0.9999<1\), and \(\sum_{\ell\le T}1/\ell=O(\log\log(3T))\), the sum of weighted prime counts is
\[
O_\eta\!\left(X/Z+\sqrt X\log(2X)\log\log(3X)+X^{0.9999}\log X+X(1+\log Z)/Z^3\right).
\]
Thus, after dividing by \(\log X\), the union of all medium-index-factor primes from these nonexceptional fields has count as a fraction of \(X/\log X\) bounded by a term tending to zero as \(Z\to\infty\), plus \(o(1)\) for each fixed \(Z\). The nontrivial gap in the exponent of \(X\) is small but fixed. All cyclotomic contributions have been controlled unconditionally.

As a consistency check and a simpler proof under the stronger universal quasi-GRH assumption, Murty and Saidak, *Non-abelian generalizations of the Erdős–Kac theorem*, Canadian J. Math., remark after Theorem 1 (p. 359), explicitly give \(P(x,\ell)=\operatorname{Li}(x)/(\ell(\ell-1))+O(x^\theta\log(2\ell x))\) under the quasi-GRH zero-free condition \(\Re(s)>\theta\) for the prime-radical fields of a squarefree base. With base 2 and \(\theta=0.501\), summing this estimate over \(\ell<(11X)^{0.4989}\) gives the same small count. Source: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F1B00261424635372F9BCE34B8BF9D81/S0008414X00031771a.pdf/div-class-title-non-abelian-generalizations-of-the-erd-s-kac-theorem-div.pdf#page=3 . The smoothed and cyclotomic-subtracted argument above is needed for the stronger low-height, fieldwise nonabelian exceptional-set assertion.

## 4. Exceptional fields and conclusion

For \(\ell\in E_\eta\), use no zeta information. If \(\ell\mid r(p)\), then \(p\equiv1\bmod\ell\). Brun–Titchmarsh on primes up to \(11X\), for \(Z<\ell\le(11X)^\alpha\), gives at most
\[
\frac{2(11X)}{(\ell-1)\log(11X/\ell)}
\le 100\,\frac{X}{\ell\log X}
\]
for all sufficiently large \(X\). (Use \(\ell-1\ge 2\ell/3\), \(1-\alpha>1/2\).) Union-bound over the exceptional fields. If \(\sum_{\ell\in E_\eta}1/\ell<\infty\), then for large fixed \(Z\) this costs less than \(0.0005X/\log X\), uniformly in \(X\). Choose \(Z\) larger if necessary so the nonexceptional-field count in §3 is also less than \(0.0005X/\log X\) for all sufficiently large \(X\). Choose finite \(H\) as in §2 after fixing \(Z\).

From the \(>0.003X/\log X\) ordinary-compatible survivors of §2, remove the primes having any \(\ell>Z\) dividing \(r(p)\); these must all have \(\ell<p^\alpha\) because the larger factors were already removed. The combined field bounds lose \(<0.001X/\log X\). Every remaining survivor is actually active: its entire residual index has prime factors at most \(Z\), and all local compatibility conditions including their full relevant depths were imposed. Since it is ordinary, the active relation mod \(p\) lifts to a complete exponent progression with \(p^2\mid2^n+c\). This leaves in particular \(>0.001X/\log X\) distinct actual ordinary recurring square owners in every sufficiently large \((X,11X)\), proving the conditional assertion. The unconditional spectral obstruction follows by contraposition, separately for every fixed \(\eta>0\).

For \(c=1\), the simple recurring divisor \(9\) already excludes eventual squarefreeness. In fact the even-order primes have natural density \(17/24\) by the elementary finite 2-adic Kummer calculation (companion §4), so the same Ogarko profile subtraction gives many ordinary active primes locally even unconditionally. For \(c=2d\) with \(d\) odd, shift the exponent and divide by 2, and \(4\mid c\) has the trivial square factor for all \(n\ge2\). Thus no positive shifts were omitted. The sign extension to negative fixed shifts follows from the compatibility calculation at the end of the companion, with \(-1\) an elementary active target.

No claim of unconditional scarcity of the zeta-zero exceptional set, or of a resolution of the separate squarefree-infinitude P question, is made.


## Supplement: fixed-height nonabelian spectral obstruction for eventually-squarefree dyadic shifts

This strengthens the exceptional-field conclusion of the spectral proof above, based on [the ordinary residual-index obstruction](dyadic-eventual-squarefree-ordinary-residual-tail.md). Use the same notation \(r(p)=(p-1)/\operatorname{ord}_p(2)\), \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(F_\ell=\mathbb Q(\zeta_\ell)\), \(M_\ell=\mathbb Q(2^{1/\ell})\), and
\[
L_\ell(s)=\zeta_{M_\ell}(s)/\zeta_{\mathbb Q}(s).
\]
The spectral proof establishes that \(L_\ell\) is the entire monomial nonabelian Artin factor and \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\). No assumption about rational-zeta or cyclotomic-factor zeros is imposed.

## Theorem

Define the fixed-height exceptional prime-index set
\[
E_*=\{\ell\text{ odd prime}:L_\ell(\beta+i\gamma)=0
      \text{ for a nontrivial zero with }\beta>0.501,\ |\gamma|\le120\}.
\]
If any positive integer shift \(c\) makes \(2^n+c\) squarefree for every sufficiently large \(n\), then
\[
\sum_{\ell\in E_*}\frac1\ell=\infty.
\]
In particular the exceptional zero height is **bounded by one absolute constant, independent of the field index \(\ell\)**. Conversely, if \(\sum_{\ell\in E_*}1/\ell<\infty\), then every fixed odd \(c>1\) has more than \(0.001X/\log X\) distinct ordinary primes \(p\in(X,11X)\), for all sufficiently large \(X\), each yielding a recurrent square divisor \(p^2\mid2^n+c\). Elementary reductions handle \(c=1\), \(c=2d\) with odd \(d\), and \(4\mid c\). This stronger conditional hypothesis concerns only the bounded-height zeros of the nonabelian factors, allows other zeros anywhere in the critical strip, and allows harmonically sparse exceptional fields even at that bounded height.

This statement implies the earlier exceptional-height version \(|\gamma|\le\eta\sqrt{\log\ell}\) for every fixed \(\eta>0\), since 120 is eventually less than that cutoff. As before this is an unconditional necessary condition using the cited determinant theorem, not a proof that the exceptional set is sparse, and not a resolution of the separate squarefree-infinitude P question. Distinct exceptional fields need not have distinct zeros.

## Proof: a degree-index-dependent Mellin smoothing

From §2 of the spectral proof, for every sufficiently large fixed \(Z\), choose finite depth \(H\) so the Chebotarev test of ordinary prime compatibility through \(Z\), after deleting all primes \(p\) with some prime index factor \(\ell\ge p^\alpha\), \(\alpha=0.4989\), supplies more than \(0.003X/\log X\) survivors in \((X,11X)\) for all sufficiently large \(X\). All that remains is to remove primes with any index factor \(Z<\ell<p^\alpha\). The goal of this supplement is to make that removal with zero control only at fixed height.

Put \(\theta=0.501\), \(\kappa=1/2500=0.0004\), and \(h_\ell=\log\ell\). Instead of the fixed Gaussian use
\[
\phi_\ell(t)=C_\ell \exp(-(\log t)^2/(4\kappa h_\ell)),\qquad
C_\ell=\exp((\log11)^2/(4\kappa h_\ell)).
\]
It is positive and at least 1 for \(1\le t\le11\). The constants \(C_\ell\) have an absolute upper bound depending only on the fixed \(\kappa\) because \(\ell\ge3\). The entire Mellin transform is
\[
\widehat\phi_\ell(s)=C_\ell\sqrt{4\pi\kappa h_\ell}\,\ell^{\kappa s^2}.
\]
Thus \(|\widehat\phi_\ell(\beta+i\gamma)|\ll_\kappa
\sqrt{h_\ell}\ell^{\kappa(\beta^2-\gamma^2)}\) for any fixed real \(\beta\).

### 1. Uniform explicit formula after cyclotomic subtraction

For a number field \(K\) of degree \(d_K\) and discriminant \(\Delta_K\), let
\[
S_{K,\ell}(X)=\sum_{\mathfrak p}\sum_{j\ge1}\log N\mathfrak p\,
\phi_\ell(N\mathfrak p^j/X).
\]
The same contour proof as in §3.2 of the spectral proof gives
\[
S_{K,\ell}(X)=X\widehat\phi_\ell(1)-\sum_{\rho_K}X^{\rho_K}\widehat\phi_\ell(\rho_K)
+O_\kappa\left((\log|\Delta_K|+d_K)\sqrt{h_\ell}
(1+X^{-1/2}\ell^{\kappa/4})\right).
\]
Specifically the residue at \(s=0\) is \(O_\kappa(d_K\sqrt{h_\ell})\). On \(\Re(s)=-1/2\), the functional equation gives the uniform bound \(O(\log|\Delta_K|+d_K\log(2+|t|))\) for the zeta log derivative, and the Mellin transform has modulus \(O_\kappa(\sqrt{h_\ell}\ell^{\kappa/4}e^{-\kappa h_\ell t^2})\). The integral of the displayed log factor times the Gaussian is bounded by a \(\kappa\)-dependent constant for all \(\ell\ge3\). For each field the contour can be shifted through heights avoiding zeros to infinity because the Mellin transform decays Gaussian-fast in vertical strips. This proves the stated uniform remainder. The standard unit-height zero count \(O(\log|\Delta_K|+d_K\log(2+T))\) gives
\[
\sum_{\rho_K}\ell^{-\kappa(\Im\rho_K)^2/2}\ll_\kappa\log|\Delta_K|+d_K
\]
uniformly, since \(\ell\ge3\).

Subtract the explicit formula for \(F_\ell\) from that for \(K_\ell\); the two pole main terms \(X\widehat\phi_\ell(1)\) cancel, and only \((\ell-1)\) times the nontrivial zeros of \(L_\ell\) remain. Their multiplicities are bounded by the corresponding zero multiplicities of \(\zeta_{K_\ell}\) with this factor \(\ell-1\) included. The degree \(d_{K_\ell}=\ell(\ell-1)\), root discriminant bound \((\log|\Delta_{K_\ell}|)/d_{K_\ell}\ll\log(2\ell)\), and the similar cyclotomic bound give, after division by \(d_{K_\ell}\), a uniform remainder
\[
O_\kappa\big((1+h_\ell)^{3/2}(1+X^{-1/2}\ell^{\kappa/4})\big).
\]

For \(\ell\notin E_*\), the low zeros of \(L_\ell\), \(|\gamma|\le120\), have \(\beta\le\theta\). Their total absolute weighted contribution, including the factor \(\ell-1\) and dividing by \(d_{K_\ell}\), is at most
\[
O_\kappa(X^\theta\ell^{\kappa\theta^2}(1+h_\ell)^{3/2}).
\]
For the higher zeros, use only \(\beta\le1\). Because \(|\gamma|>120\),
\[
\ell^{\kappa(\beta^2-\gamma^2)}
\le \ell^{\kappa(1-120^2/2)}\ell^{-\kappa\gamma^2/2}.
\]
The corresponding normalized, absolute zero sum is
\[
O_\kappa(X\ell^{-2.8796}(1+h_\ell)^{3/2}),
\]
using \(\kappa(1-120^2/2)=-2.8796\). This exponent is strictly below \(-1\), so the error tail is summable over all integer \(\ell\), not just primes.

### 2. Unconditional uniform bound for the varying cyclotomic smoothing

For \(v=1\) or \(v=1/2\), completing the square gives a useful uniform dyadic sum estimate:
\[
\sum_{j\in\mathbb Z}(1+|j|)\,2^{vj}
\exp\!\left(-\frac{(j\log2)^2}{4\kappa h_\ell}\right)
\ll_\kappa \ell^{\kappa v^2}(1+h_\ell)^{3/2}.
\]
Indeed the exponent equals \(\kappa v^2h_\ell-(j\log2-2\kappa vh_\ell)^2/(4\kappa h_\ell)\); the Gaussian is centered at a point of size \(O_\kappa(h_\ell)\) with width \(O_\kappa(\sqrt{h_\ell})\), so its sum with the linear weight is \(O_\kappa((1+h_\ell)^{3/2})\). The same bound holds for maximum \(\phi_\ell\) on each dyadic band \(2^j\le t\le2^{j+1}\): for \(j\ge0\) the maximum uses \(j\), for \(j<0\) it uses \(j+1\), changing the geometric and linear weights by at most fixed factors, and \(C_\ell\) is bounded uniformly.

For \(\ell\le(11X)^\alpha\), the splitting degree-one terms of \(S_{F_\ell,\ell}\) use \(p\equiv1\bmod\ell\). The part \(p\le\sqrt X\) is \(O_\kappa(\sqrt X)\) before multiplying by \(\ell-1\), using Chebyshev and bounded \(\phi_\ell\). For the bands \(p>\sqrt X\) with upper endpoint \(T=2^{j+1}X\ge\sqrt X\), Brun–Titchmarsh gives \(O(T/(\ell\log X))\) such primes up to \(T\), uniformly since \(\log(T/\ell)\ge(1/2-\alpha)\log X-O(1)\). Multiplying by \(\log T\ll \log(2X)(1+|j|)\) and the band maximum of \(\phi_\ell\), then applying the \(v=1\) Gaussian bound, gives total degree-one weighted sum, before the multiplicity factor \(\ell-1\),
\[
O_\kappa\big(\sqrt X+X\ell^{\kappa-1}(1+h_\ell)^{3/2}\big).
\]

The higher rational prime powers \(p^k\), \(k\ge2\), including residue-degree contributions, are bounded before the factor \(\ell-1\) by
\[
\sum_{p,\ k\ge2}\log p\,\phi_\ell(p^k/X)
\ll_\kappa \sqrt X\log(2X)\ell^{\kappa/4}(1+h_\ell)^{3/2}.
\]
Here use \(\sum_{p^k\le T,k\ge2}\log p\ll\sqrt T\log(2T)\), split into dyadic bands, and apply the \(v=1/2\) Gaussian estimate. The single ramified prime \(p=\ell\) has its exponent-one term bounded by \(O_\kappa((\ell-1)\log\ell)\), absorbed by this latter estimate after including the factor \(\ell-1\). For unramified \(p\), the \(g=(\ell-1)/f\) ideals of residue degree \(f\) together contribute exactly \((\ell-1)\log p\) at each \(p^{fj}\), so the rational prime-power upper bound is valid without omitting multiplicity.

Divide by \(d_{K_\ell}=\ell(\ell-1)\), obtaining the claimed unconditional bound
\[
\frac{S_{F_\ell,\ell}(X)}{d_{K_\ell}}\ll_\kappa
 X\ell^{\kappa-2}(1+h_\ell)^{3/2}
+\sqrt X\log(2X)\ell^{\kappa/4-1}(1+h_\ell)^{3/2}.
\]

### 3. Summing nonexceptional field counts

Each completely split \(p\in(X,11X)\) contributes at least \(d_{K_\ell}\log p\) to the nonnegative sum \(S_{K_\ell,\ell}(X)\) because \(\phi_\ell(p/X)\ge1\). Combine §§1–2. Summing the resulting weighted count inequalities over \(Z<\ell\le(11X)^\alpha\), \(\ell\notin E_*\), the cyclotomic leading term and the high-zero term give
\[
O_\kappa(X b_\kappa(Z)),\qquad
b_\kappa(Z)=\sum_{m>Z,\ m\in\mathbb N}
(1+\log m)^{3/2}(m^{\kappa-2}+m^{-2.8796})\longrightarrow0.
\]
The cyclotomic remaining term is
\[
O_\kappa(X^{1/2+\alpha\kappa/4}(\log X)^{5/2})=o(X)
\]
by the ordinary sum bound on \(m^{\kappa/4-1}(1+\log m)^{3/2}\); \(1/2+\alpha\kappa/4=0.50004989\). The low-zero term is bounded even summing all positive integers \(m\le(11X)^\alpha\):
\[
O_\kappa(X^{\theta+\alpha(1+\kappa\theta^2)}(\log X)^{3/2})=o(X),
\]
since the exact exponent is \(0.99995008975956<1\). The normalized explicit-formula remainders sum to
\[
O_\kappa\left((\log X)^{3/2}
(X^\alpha+X^{-1/2+\alpha(1+\kappa/4)})\right)=o(X),
\]
with second exponent \(-0.00105011\). These fixed strict gaps justify every logarithmic loss. Therefore the total nonexceptional-field weighted prime count is \(O_\kappa(Xb_\kappa(Z))+o(X)\), and the union count is obtained by dividing by \(\log X\).

### 4. Exceptional-field removal

Exactly as in §4 of the spectral proof, for \(\ell\in E_*\), \(\ell\le(11X)^\alpha\), use \(p\equiv1\bmod\ell\) and Brun–Titchmarsh to bound the count by \(100X/(\ell\log X)\). If \(\sum_{\ell\in E_*}1/\ell\) converges, choose \(Z\) large enough so the exceptional count is \(<0.0005X/\log X\), and enlarge it further so the nonexceptional-field count in §3 is \(<0.0005X/\log X\) for sufficiently large \(X\). Remove all these medium index factors from the \(>0.003X/\log X\) finite-compatible ordinary survivors. Every remaining prime is actually active, since all prime factors of its residual index are tested and all test depths are fully imposed. Each ordinary active prime lifts to a recurrent square-divisor progression, so there are more than \(0.001X/\log X\) actual such primes. Contraposition proves the unconditional fixed-height spectral obstruction.

No external novelty or priority claim; no human independent review is asserted.

## Additional-input positive logarithmic-density strengthening using an additional uniform zero-free theorem

This is an optional strengthening of the fixed-height nonabelian spectral obstruction in the separate eventually-squarefree-shift question of Erdős #1102. It uses **an additional recent preprint theorem as an input**, not independently reproved here: OpenAI, *Primitive roots for every admissible integer base*, 4 October 2026, Theorem 1.2 and §9.1–9.2 (especially Lemmas 9.1–9.2). Primary source: [pinned October 4 preprint](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf), [PDF mirror](https://mathcommunity.github.io/oai-math-revised/papers/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf). The earlier fixed-height reciprocal-divergence conclusion does not need this input.

Use the notation and exact results of the ordinary residual-index, spectral, and fixed-height companion proofs. In particular let \(\alpha=.4989\), \(r(p)=(p-1)/\operatorname{ord}_p(2)\), \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(L_\ell=\zeta_{\mathbb Q(2^{1/\ell})}/\zeta_{\mathbb Q}\), and
\[
E_*=\{\ell\text{ odd prime}:L_\ell(\beta+i\gamma)=0\text{ for a nontrivial zero with }\beta>.501,\ |\gamma|\le120\}.
\]

**Additional-input theorem.** If an eventually-squarefree positive shift \(2^n+c\) exists, then the lower logarithmic density among prime indices of \(E_*\) is positive:
\[
\liminf_{y\to\infty}\frac{\sum_{\ell\le y,\ \ell\in E_*}1/\ell}{\log\log y}
\ge 10^{-5}/\log(10^7)>6.2\times10^{-7}.
\]
Consequently the harmonic divergence condition from the fixed-height theorem can be strengthened to positive lower logarithmic density, upon accepting the additional cited zero-free theorem.

Proof. The cited §9.1 descends Theorem 1.2 to a uniform zero-free strip \(\Re(s)>1-\delta_0\) for each Dedekind zeta function of \(K_\ell\), \(\delta_0=10^{-6}\), for all odd prime \(\ell\ge5\). The field bounds (9.1) are \([K_\ell:\mathbb Q]=\ell(\ell-1)\) and \(\log|\Delta_\ell|+[K_\ell:\mathbb Q]\ll [K_\ell:\mathbb Q]\log(2\ell)\) uniformly. Lemma 9.2 and its proof give the smooth uniform split estimate, for any nonnegative compactly supported smooth majorant of \([1,11]\),
\[
\#\{X<p<11X:p\text{ splits in }K_\ell\}
\ll X/(\ell(\ell-1)\log X)+X^{1-\delta_0}\log(2\ell)/\log X.
\]
This formula has constants independent of \(\ell,X\). Although Proposition 2.2 states a weaker corollary for \(\ell\le\exp((\log X)^{.3})\) in the primitive-root application, the underlying actual estimates (9.1), (9.5) and the splitting argument immediately give the displayed bound for polynomial ranges as well. We are explicitly using the stronger §9 input, not silently extrapolating the restricted Proposition 2.2.

Take \(\delta=10^{-7}\). The number of primes \(p\in(X,11X)\) with some \(Z<\ell\le X^\delta\) dividing \(r(p)\) is bounded, by summing complete splitting over \(\ell\), by
\[
O(X/(Z\log X))+O(X^{1-\delta_0+\delta})=O(X/(Z\log X))+o(X/\log X)
\]
for large fixed Z≥5. This is the entire small-ℓ range, even for fields in \(E_*\).

From the fixed-height spectral proof, for every sufficiently large fixed \(Z\), choose finite depth and compatibility tests through \(Z\) so that more than \(0.003X/\log X\) ordinary survivors remain in \((X,11X)\) for sufficiently large \(X\), each satisfying those tests and having every prime factor of \(r(p)\) below \(p^\alpha\). That proof's unconditional fieldwise smoothed nonabelian estimate bounds the number of primes with some nonexceptional field index \(Z<\ell<(11X)^\alpha\), \(\ell\notin E_*\), dividing \(r(p)\), by a relative \(X/\log X\) coefficient tending to zero as \(Z\to\infty\), plus \(o(1)\). Enlarge \(Z\) so both removals cost \(<0.001X/\log X\) in total (each \(<0.0005X/\log X\)) for all sufficiently large \(X\). If \(c\) is eventually good, no ordinary survivor is active. Hence each remaining ordinary prime has some failed local test at an index factor
\[
X^\delta<\ell<(11X)^\alpha,\qquad \ell\in E_*.
\]
There are more than \(0.002X/\log X\) such distinct primes \(p\). Brun–Titchmarsh applied to the necessary congruence \(p\equiv1\bmod\ell\) bounds the union count by \(100(X/\log X)\sum_{\ell\in E_*,\ X^\delta<\ell<(11X)^\alpha}1/\ell\). Therefore for all sufficiently large \(X\),
\[
\sum_{\ell\in E_*,\ X^\delta<\ell<(11X)^\alpha}1/\ell>10^{-5}.
\]
This bound is weaker than the immediate 0.00002 but convenient and robust.

Now put \(q=10^7\), \(X_j=\exp(q^j)\). For all sufficiently large j the bands \((X_j^\delta,(11X_j)^\alpha)\) are pairwise disjoint, since \(\delta q=1>\alpha\). Write \(U_j=(11X_j)^\alpha\), so \(\log\log U_j=j\log q+O(1)\). For any \(y\) between \(U_j\) and \(U_{j+1}\), the accumulated exceptional reciprocal sum is at least \((j-j_0)10^{-5}\) and \(\log\log y\le(j+1)\log q+O(1)\). Taking the lower limit proves the theorem. No assertion about natural density of \(E_*\), distinct zeros across fields, or the separate fixed-shift squarefree-infinitude P question is made.

The significance is only an enhancement of the rigorous necessary spectral condition: if the additionally cited uniform zero-free theorem is accepted, an eventual good shift forces nonabelian GRH failures at fixed height in a positive logarithmic proportion of prime-radical field indices. Neither the fixed-height divergence theorem nor this strengthening proves that such spectral failures are impossible.
