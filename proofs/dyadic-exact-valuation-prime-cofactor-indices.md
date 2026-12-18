# Exact square factors at dyadic indices with a prime cofactor

*AI-assisted proof note. Uses the checked Dedekind ERH for the stock of ordinary primes, Artin index tails, and prime counts in progressions. No assertion of squarefree infinitude.*

Let \(A>0,B\ne0\) be fixed coprime integers, and put \(t=-B/A\), \(U_n=A2^n+B\). Assume \(t\ne\pm1\). Fix a depth bound \(J\ge2\) and \(0<\sigma<1/2\). Then for all sufficiently large \(R\) one can choose
\[
 k=\left\lfloor\kappa\frac{\log R}{\log\log R}\right\rfloor
\]
distinct ordinary odd primes \(p\le(\log R)^L\) and one \(g\) from a fixed finite set of positive integers (depending on \(t\)). For any prescribed depths \(e_p\in\{1,\ldots,J\}\), there is a number \(P\) supported entirely on the selected primes for which at least \(\gg R^{1-\sigma}/\log R\) exponents \(n\in[R,2R]\) have
\[
                 n=gPr,\qquad r\ \mathrm{prime},\qquad v_p(U_n)=e_p
                 \quad\text{for every selected }p .
\]
Here \(v_p(P)\le e_p-1\), and \(P\) is fixed on each of these exponent families. In particular, for exact squares \(P\) is squarefree; a selected prime \(p\) belongs to \(P\) **if and only if** \(t^{p-1}\equiv 1\bmod p^2\). This handles, without a rarity assumption, the primes where the target's Fermat quotient vanishes.

## 1. One bounded tame common divisor

The [ordinary-prime supply for each fixed rational target](dyadic-every-fixed-shift-recurring-squares.md) gives a set of positive lower relative prime density on which \(p\nmid2AB\), \(Q_p(2)\ne0\), and \(t\bmod p\in\langle2\bmod p\rangle\). Because \(t\ne\pm1\), the density of primes with target residual index \((p-1)/\operatorname{ord}_p(t)\) at most \(K\) tends to one as \(K\to\infty\) under Dedekind ERH. See the rational-base formulation and Hooley references at the end of Section 4 of [Sgobba, *Unified treatment of Artin-type problems*](https://doi.org/10.1007/s40993-022-00418-6). Choose \(K\) sufficiently large that deleting higher indices preserves a positive lower relative density.

Write \(d_p=\operatorname{ord}_p(2)\) and \(a_p\) for the tame logarithm of \(t\bmod p\). Then
\[
 g_p=\gcd(a_p,d_p)=d_p/\operatorname{ord}_p(t)
      \le (p-1)/\operatorname{ord}_p(t).
\]
In a suitable window \([aX,X]\) at every large \(X\), pigeonhole one value \(g=g_p\) for \(\gg X/\log X\) ordinary primes. Exclude the finitely many primes dividing \(g\). Put \(d'_p=d_p/g\). The condition \(n=gm\) reduces the tame phases to \(m\equiv a_p/g\bmod d'_p\), which are reduced classes. Apply the [polynomial-sized phase compatibility lemma](shifted-prime-index-polynomial-square-pools.md#2-polynomial-sized-compatible-collections-by-bruntitchmarsh-alone). It supplies \(X^\beta\) jointly compatible reduced phases for some fixed \(\beta>0\), and no selected prime divides any selected \(d'_p\). Let \(D'\) be the least common multiple of the \(d'_p\) of the primes retained below. The phase of \(m\) mod \(D'\) is a unit.

## 2. Absorb the wild zeros into the exponent

For each selected ordinary \(p\), at the stated tame phase there is a unique wild residue of \(n\bmod p^{e_p-1}\) giving \(v_p(U_n)\ge e_p\); there is a single deeper lift mod \(p^{e_p}\). This follows from the lifted order \(d_p p^h\) modulo \(p^{h+1}\), and the moduli \(d_p,p^h\) are coprime. Choose a residue \(z_p\) mod \(p^{e_p}\) that has the required depth but is not the deeper lift, and is nonzero mod \(p^{e_p}\). If the depth-\(e_p\) residue mod \(p^{e_p-1}\) is not zero, all such choices have its same \(p\)-adic valuation. If it is zero, choose \(z_p\) of valuation \(e_p-1\), avoiding the deeper lift; there are at least two nonzero possibilities before this last exclusion since \(p\) is odd. This also covers depth 1.

Put \(j_p=v_p(z_p)\in[0,e_p-1]\) and \(P=\prod_p p^{j_p}\). Since \(P\) is coprime to \(D'\), the tame congruences remain compatible and reduced after replacing \(m\) by \(Pr\). At each \(p\), the wild congruence \(gPr\equiv z_p\bmod p^{e_p}\) now reduces, after division by \(p^{j_p}\), to a **unit** residue for \(r\bmod p^{e_p-j_p}\). These wild moduli are mutually coprime and coprime to \(D'\). Thus \(r\) is in a single reduced progression of modulus
\[
       W=D'\prod_p p^{e_p-j_p},
        \qquad gPW=gD'\prod_p p^{e_p}\le gX^{(J+1)k}.
\]
For \(e_p=2\), the root mod \(p\) for the square condition is \(Q_p(t)/Q_p(2)\); this explains the exact support criterion for \(P\) in the theorem. If the target is ordinary at every selected prime then \(P=1\); this occurs automatically for \(t=\pm2^u,\ u\ne0\), once primes dividing the fixed \(u\) are dropped.

## 3. Count the remaining prime cofactor

Choose \(X=(\log R)^L\), \(L\beta>1\), and trim the compatible set to \(k\) primes. Take \(\kappa\) sufficiently small that \(gPW\le R^\sigma\), which is possible uniformly over the depth lists. Count primes \(r\in[R/(gP),2R/(gP)]\) in the reduced class above. Under Dirichlet GRH (a consequence of checked Dedekind ERH for cyclotomic fields) the main term is \(\gg R/(gP\varphi(W)\log R)\gg R^{1-\sigma}/\log R\), and the error is \(O(\sqrt R\log^2 R)\). Distinct primes \(r\) give distinct positive exponents, proving the result. One \(g\) in the finite menu recurs at arbitrarily large scales. On replacing \([R,2R]\) with \([R,R+H]\), the same construction gives \(\gg H/(R^\sigma\log R)\) exponents whenever \(R^{1/2+\sigma+\epsilon}\le H\le R\), for fixed \(\epsilon>0\), by the same prime count.

With every prescribed depth equal to one, \(P=1\) for all targets covered by the theorem. Thus there are exponents \(n=gr\), with prime \(r\), at which \(U_n\) has this many prescribed **simple** prime factors. It may have additional prime squares.

The exponent structure differs from the [additively shifted prime-index result](shifted-prime-index-polynomial-square-pools.md): here the fixed tame multiplier is \(g\) and there is a large prime cofactor, with no additive offset. One cannot in general drop \(P\) in this proof; when the target's Fermat quotient vanishes at \(p\), exact depth at least two forces \(p\mid n\).
