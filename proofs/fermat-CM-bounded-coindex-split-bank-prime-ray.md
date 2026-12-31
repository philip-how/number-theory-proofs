# A bounded-coindex whole-rank bank whose classes cannot kill the CM ray character, on explicit prime rays

31 December 2026. AI-assisted refinement of the preceding all-color ray and relative class-rank obstruction. This removes the possibility of completely split prime classes from the entire bounded-coindex dyadic rank bank on suitable explicit prime rays, for both CM splitting types. The class-rank condition is therefore strengthened at actual split native owners in the even color. Still not a contradiction to an unrestricted square owner: the resulting ray class multiplicity is not universally bounded above.

## 1. Exact root parity of the actual all-color curve

For the curve
\[
 E:y^2=x^3-4AT^2x,\quad n=4k+j,\quad A=2^j,\quad
 2^n+1=Tz^2
\]
of the prior all-color construction, for every n≥3 the squarefree T satisfies T≡1 mod8 because z is odd and its square is 1 mod8. The global root number is exactly
\[
                        \omega(E)=(-1)^n.
\]
This uses the explicit published quartic-twist local root formulas (J. Desjardins, *Root number of the twists of an elliptic curve*, J. Théorie Nombres Bordeaux 32 (2020), 73–101, [arXiv:1801.05262](https://arxiv.org/abs/1801.05262), Lemma 3.8 and Theorem 4.5 in the preprint). For the coefficient \(t=-4AT^2\), every odd prime q|T has valuation 2, hence local root contribution \((-1/q)\), including q=3 by the separate 3-adic formula. Their product is \((-1/T)=+1\). At 2 the normalized odd coefficient is \(t_{(2)}=-T²\equiv15\bmod16\); the 2-valuation modulo 4 is \(2+j\bmod4\) (removing a fourth power if needed). The local 2-adic formula gives \(W_2=-1\) when j is even and \(W_2=+1\) when j odd. Including the infinite factor −1 proves the claim. Thus for even n, the non-torsion explicit Q guarantees \(r_\chi\ge1\) by the named De–Rubin relative class/Selmer comparison from the previous note. For native inert p, n must be odd since ord_p2=2n divides p−1≡2 mod4; in that native case the previous conditional root-number-positive strengthening is vacuous. The exact χ-ray multiplicity formula remains valid.

## 2. No completely split bounded-coindex rank-bank primes on an appropriate prime ray

Fix a positive integer D and a constant C≥1. Set n=D r with r a large odd prime. Let p be any actual full-rank native prime (so ord_p2=2n), assuming p≫1, and L the relevant CM half-field for split p or full p-torsion field for inert p, as in the previous note. Let q≠p be a good rational prime dividing \(2^{2n}-1\) with \(k_q=(q-1)/d_q\le C\), \(d_q=\operatorname{ord}_q2\). This gives \(d_q\mid2n\), \(q\le1+2Cn\), while \(p\ge1+2n\). There is **no separate bound required on the coindex of p**.

Take an integer J divisible by 4 and by every positive quadratic discriminant belonging to a squarefree part of \(m(m-4)\), for integers \(4<m\le\lceil C\rceil+3\). If a positive squarefree part is 1 no condition is needed. We may also include 8 and every fixed prime divisor of D; the residue −1 is coprime to J. Restrict r to the infinite Dirichlet progression
\[
                             r\equiv-1\bmod J.
\]
Dirichlet is the only prime-distribution input here (or all conclusions hold for any sufficiently large such prime r).

**Claim.** For every sufficiently large such r, none of the K-primes over the above good q splits completely in L/K. The claim is automatic in the inert-p bounded case by the earlier proof, but here we show it uniformly.

If q is inert in K, its rational trace is zero by the odd-polynomial character sum and its Frobenius over the residue field of K is therefore multiplication by \(-q\). If a prime over q splits in L, whether p split or inert, its action on the CM torsion line must be trivial. For a rational integer this is equivalent to \(p\mid q+1\). Put \(q+1=hp\) with h positive integer, bounded in terms of C since \(q\le1+2Cn\) and \(p\ge1+2n\). Moreover \(q\ge p-1\), so the coindex bound entails \(d_q=(q-1)/k_q\gg_C n\). As \(p\equiv1\bmod d_q\) and \(q+1\equiv2\bmod d_q\), we get \(h\equiv2\bmod d_q\), hence h=2 for large n. Then \(q=2p-1\equiv1\bmod4\), contrary to q inert.

If q splits in K but p is inert, a CM Frobenius Gaussian integer \(\alpha\) of norm q would need \(\alpha\equiv1\bmod p\), so \(|\alpha-1|\ge p\) while \(|\alpha-1|\le\sqrt q+1\ll_C\sqrt n\). Impossible.

It remains to consider both p and q split in K. At a K-prime over q that splits completely in L, its CM Frobenius Gaussian integer has
\[
       \alpha=1+\pi\beta,\quad \beta\in\mathbb Z[i]\setminus\{0\},
                                  \quad N(\alpha)=q
\]
where \(N(\pi)=p\) is the chosen connected prime. Write \(m=N(\beta)\). The bound
\[
             |\beta|\le(\sqrt q+1)/\sqrt p
\]
shows \(m\le \lceil C\rceil+3\) for all large n. It also bounds \(p\le(\sqrt q+1)^2=O_C(n)\), because \(m\ge1\). Conversely \(q\ge(\sqrt p-1)^2\gg n\), so \(d_q\gg_C n\). Expanding q gives
\[
                 q-1=p m+2\Re(\pi\beta).
\]
Since \(d_q\mid2n\) and \(p\equiv1\pmod {d_q}\), this makes \(m+2\Re(\pi\beta)\) divisible by \(d_q\). But its magnitude is \(O_C(\sqrt n)\), strictly smaller than \(d_q\) for large n. Thus
\[
                   2\Re(\pi\beta)=-m.
\]
In particular m is positive even, and if \(w=\Im(\pi\beta)\in\mathbb Z\), its norm equation becomes
\[
                     w^2=p m-\frac{m^2}{4}.
\]
If m=2, the real part of \(\alpha=1+\pi\beta\) is zero, so q is a nonzero square of an integer, impossible for a rational prime. If m=4, \(w^2=4(p-1)\). As \(r\mid p-1\) and r odd, this forces \(r^2\mid p-1\). Since \(p-1=2D r k_p\) with \(r\nmid2D\), we obtain \(r\mid k_p\), contrary to boundedness of \(k_p=(p-1)/(2n)=O_C(1)\), which was already derived from this purported split q.

Finally if m>4 then reducing the norm equation mod r (where p≡1) gives
\[
                      (2w)^2\equiv m(4-m)\pmod r .
\]
For r sufficiently large the right side is nonzero. By our fixed progression, \((-1/r)=-1\), whereas \((m(m-4)/r)=+1\): the latter is the even quadratic Dirichlet character of a positive discriminant evaluated at −1 modulo its conductor. Their product is −1, contradicting the square symbol. This proves the claim for every possible m and at either K-prime over q.

## 3. Whole-bank χ consequence at exact b=1

If the coindex bound holds for **every good** q≠p in the rank bank, the claim eliminates all complete-splitting prime classes in that part of S. Bad odd q|T have nontrivial quadratic twist inertia −1 and 2 cannot split for growing p by the bounded-good-extension reduction argument in the previous note. The additional opposite p prime for split p cannot split in L either for large p: its E[π] is the étale line, and complete splitting there would give a nonzero p-torsion point in the special fiber over Fp. This forces \(p\mid\#E(\mathbb F_p)\), impossible for p≥13 because the order is even (rational 2-torsion present) and Hasse bounds it strictly below 2p.

Thus every S-prime ordinary class has zero projection onto the faithful χ-representation, by the decomposition-group argument in the preceding relative class note. In that notation \(r_S=0\) and the χ-multiplicity of the entire actual whole-rank S-ray group modulo P² at exact b=1 is
\[
                        r_\chi+1 .
\]
If D is even, n is even; §1 gives root number +1, and the non-torsion explicit point and De–Rubin comparison imply \(r_\chi+1\ge2\). This applies pointwise on the stated infinite prime ray of n-values whenever an actual owner occurs and the sibling/lower-bank coindices are bounded as required. The extra class direction is not merely a ray local unit direction. At b≥2 the actual unramified quotient requires \(r_\chi\ge1\), as before; no extra multiplicity is claimed.

No class-rank upper bound, nor universal residual-index bound for actual rank-bank q, is proved here. In particular the unrestricted native owners may produce larger residual coindices or the stipulated class ranks. This theorem therefore does not establish squarefree infinitude on this prime ray or elsewhere.
