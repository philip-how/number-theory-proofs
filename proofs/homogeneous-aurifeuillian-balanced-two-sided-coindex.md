# Homogeneous Aurifeuillian balance and two-sided dominant-prime coindex digits

AI-assisted partial theorem, 1 January 2027. This is the fixed-coprime-base extension of the integer-target theorem. The two-sided congruence is a useful extra when neither input is 1. It is a restriction on actual primitive contacts for a fixed rational base, not a moving menu or a proof of singleton rarity.

Fix coprime integers \(A>B\ge1\). Let \(D\) be the positive fundamental discriminant of \(\mathbb Q(\sqrt{AB})\), with \(D=1\) for square \(AB\). Let \(f>2\) satisfy \(D\mid f\) with \(f\) odd, or \(D\mid2f,D\nmid f\) with \(f\) even. Set
\[
 K=\mathbb Q(\zeta_f),\quad K'=\mathbb Q(\zeta_{2f}),\quad q=[K':K],\quad
 d_*=\frac{2f}{\mathrm{lcm}(\mathrm{rad}(2f),D)},\quad
 d=\frac{f}{2^{v_2(f)}\mathrm{rad}(f_{\rm odd})}.
\]
Define \(\alpha=\sqrt{AB}\,\zeta_{2f}\in K\) by the classical quadratic conductor argument, and
\[
 G_\pm=\frac{N_{K/\mathbb Q}(\alpha\pm B\zeta_f)}{B^{\varphi(f)/2}}.
\]
Then \(G_\pm\) are positive integers and
\[
 \boxed{G_-G_+=\Phi_f(A,B),\qquad
 \left|\log G_\pm-\tfrac12\varphi(f)\log A\right|
 \le \frac{\sqrt D}{q}\frac{(B/A)^{d_*/2}}{1-(B/A)^{d_*/2}}.}  \tag{1}
\]
Moreover the following simultaneous exact congruences hold:
\[
 \boxed{\begin{aligned}
 G_\pm&\equiv B^{\varphi(f)/2}\pmod{\prod_{\ell\mid A}\ell^{\lceil d v_\ell(A)/2\rceil}},\\
 G_\pm&\equiv A^{\varphi(f)/2}\pmod{\prod_{\ell\mid B}\ell^{\lceil d v_\ell(B)/2\rceil}}.
 \end{aligned}}                                             \tag{2}
\]
They include the integer-base congruence when \(B=1\).

For any actual odd prime \(p\nmid AB\) with \(\operatorname{ord}_p(A/B)=f\) and \(h=v_p(A^f-B^f)\), exactly one of \(G_\pm\) contains the entire \(p^h\), so
\[
 h\log p\le\tfrac12\varphi(f)\log A+O_{A,B}((B/A)^{d_*/2}).       \tag{3}
\]
Thus the two-sided congruences may additionally constrain \(p-1\) if it dominates a clean half, as detailed below.

## Proof

The same conductor argument as for the integer base gives \(\alpha\in K\): \(f\) odd means both factors in \(K\); \(f\) even means both negated by the unique nonidentity automorphism of \(K'/K\). Norms of \(\alpha\pm B\zeta_f\) are positive (complex pairings and no zero). For a rational prime \(\ell\mid B\), normalized valuations in every conjugate satisfy \(v_\ell(\alpha)=v_\ell(B)/2<v_\ell(B\zeta_f)\) because \(A,B\) are coprime. Thus the norm valuation equals \(\varphi(f)v_\ell(B)/2\), which is integral and exactly removed by the denominator. All other valuations remain nonnegative. Hence \(G_\pm\in\mathbb Z_{>0}\). The product of the raw conjugate factors is \(B\zeta_f(A-B\zeta_f)\), with norm \(B^{\varphi(f)}\Phi_f(A,B)\), proving the factorization.

For balance, factor \(\alpha\) in each embedding of the norm. Its magnitude is \(\sqrt{AB}\), and normalization by \(B^{\varphi(f)/2}\) leaves \(A^{\varphi(f)/2}\). The residual term has argument \(z=B\zeta_f/\alpha\) of magnitude \(\sqrt{B/A}<1\). Its conjugates over \(K'\) are \(\sqrt{B/A}\chi_D(a)\zeta_{2f}^a\), \(a\in U_{2f}\), with every embedding of \(K\) repeated \(q\) times. Expanding \(\log|1\pm z|\), the coefficient sum at \(k\) is the same induced quadratic Gauss/Ramanujan sum as in the integer-base theorem. Its magnitude is at most \(\sqrt D\gcd(2f,k)\le\sqrt D k\) and it vanishes unless \(d_*\mid k\). The local proof is unchanged: for a local conductor exponent \(b_0>0\), induction from \(\ell^{b_0}\) to \(\ell^a\) requires \(\ell^{a-b_0}\mid k\), then primitive Gauss magnitude at most \(\ell^{a-b_0+b_0/2}\); at trivial components and even \(k\) use the Ramanujan bound. This gives (1) by summing the geometric series.

For (2), put \(f_0=f/d\), odd \(d\), \(K_0=\mathbb Q(\zeta_{f_0})\). We have \(D\mid2f_0\), so the relative automorphisms of \(K/K_0\) are lifted by exponents \(1+2f_0 j\) fixing both \(\sqrt{AB}\) and \(\zeta_{2f_0}\), also rotating \(\zeta_{2f}\) by all \(d\)-th roots. Their product gives exactly
\[
 N_{K/K_0}(\alpha\pm B\zeta_f)
 =(\sqrt{AB})^d\zeta_{2f_0}\pm B^d\zeta_{f_0}.
\]
At primes over \(\ell\mid A\), factor the second term. After remaining norm and normalization, this writes
\(G_\pm=B^{\varphi(f)/2}N_{K_0/\mathbb Q}(1\pm u)\), with \(u=(A/B)^{d/2}\zeta_{2f_0}^{-1}\in K_0\). All its conjugates have normalized valuation \(d v_\ell(A)/2>0\), so the norm is congruent to 1 to at least that depth, giving the rounded first congruence as \(B\) is an \(\ell\)-unit. At \(\ell\mid B\), instead factor the first term and obtain \(G_\pm=A^{\varphi(f)/2}N_{K_0/\mathbb Q}(1\pm u^{-1})\). The valuation \(d v_\ell(B)/2>0\) gives the second congruence.

For primitive \(p\), it splits completely in \(K\). Reduction \(\zeta_f=A/B\pmod p\) occurs at exactly one embedding, and only there can either \(\alpha\pm B\zeta_f\) vanish, by squaring. There, \(\alpha^2=A^2\pmod p\) and \(B\zeta_f=A\), so exactly one sign vanishes. The normalizing denominator is a p-unit. The other cyclotomic factors are p-units by the order condition, proving the whole-depth assertion and (3).

## Exact dominant-factor coindex consequence

If \(p\) is ordinary for the rational target and occupies a factor \(G\) with no imprimitive prime divisors, then \(p>G/(f+1)\) implies \(G=p\): every other prime factor would be primitive and congruent to 1 modulo \(f\). As in the integer case, at most one imprimitive factor of \(\Phi_f(A,B)\) occurs, the largest prime of \(f\), to valuation one, by the standard cyclotomic LTE identity (including the pure 2-power index special case).

When \(G=p\), fix any \(\ell\mid A\), and let \(a_\ell=\lceil d v_\ell(A)/2\rceil\). If
\[
 v_\ell(B^{\varphi(f)/2}-1)<a_\ell,
\]
then (2) forces *exactly*
\[
 v_\ell(p-1)=v_\ell(B^{\varphi(f)/2}-1).
\]
Otherwise \(v_\ell(p-1)\ge a_\ell\). This includes \(B=1\) via the infinite valuation convention. Swap \(A,B\) for \(\ell\mid B\). Consequently if \(p-1=rft\) is an actual private-rank coindex representation, these exact or lower valuations constrain \(v_\ell(t)\) after subtracting \(v_\ell(rf)\); a resulting negative exact value makes that dominant case impossible.

As a concrete fixed rational base, \(A/B=3/2\) has discriminant 24, and the Aurifeuillian condition is \(3\mid f,v_2(f)=2\). Put \(s=\varphi(f)/2\) (even) and \(d_0=f/[4\mathrm{rad}(f_{\rm odd})]\). Then \(a_2=a_3=(d_0+1)/2\). LTE gives \(v_3(2^s-1)=1+v_3(s)=1+v_3(\varphi(f))\) and \(v_2(3^s-1)=2+v_2(s)=1+v_2(\varphi(f))\). Thus if \(d_0\) is sufficiently large compared with these valuations, an ordinary primitive dominating \(p\) must satisfy
\[
 v_2(p-1)=1+v_2(\varphi(f)),\qquad
 v_3(p-1)=1+v_3(\varphi(f)).
\]
This can fix low coindex digits in this special actual target sector; it does not assert dominance or prevalence of any such prime.
