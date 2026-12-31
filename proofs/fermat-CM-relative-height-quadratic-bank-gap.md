# CM rank-bank class killers: exact relative prime-height gap through a quadratic absolute window

31 December 2026. AI-assisted pointwise strengthening of the bounded/logarithmic-coindex split-prime screen. It does not assume any residual-index bound on either the actual owner or rank-bank companion. Rather, in a genuinely quadratic height range it forces every completely split class-killer to lie on a specific relative coindex ray, with a lower bound from the least quadratic nonresidue of the rank prime. This still does not exclude an unrestricted large companion or an actual isolated square owner.

Fix D≥1 and n=D r with r an odd prime sufficiently large. Let p be a full-native-rank actual even-depth repeated owner of \(2^n+1\), so ord_p2=2n, and L/K the appropriate CM torsion field of the audited all-color ray construction (faithful scalar character χ). Consider a good rational prime q≠p dividing \(2^{2n}-1\) and a K-prime above it. For such q with
\[
                             q\le r^2/5
\]
we have the following exact restriction if that K-prime splits completely in L:

1. Both p,q must split in \(K=\mathbb Q(i)\). Writing \(p=\pi\bar\pi\) with the chosen connected \(\pi\), the CM Frobenius is \(\alpha=1+\pi\beta\) with \(\beta\in\mathbb Z[i]\setminus\{0\}\). Put \(m=N(\beta)\). Then
\[
 \boxed{\quad m\ {\rm even},\ m\ge6,\quad
         q=1+m(p-1),\quad
         2\Re(\pi\beta)=-m,\quad
         (2\Im(\pi\beta))^2\equiv m(4-m)\pmod r.\quad}
\]
Thus within the window all potential class-killers lie on an exact integer relative-height ray, not arbitrary q of high index.
2. If \(r\equiv3\bmod4\), let \(g(r)\) denote its least positive quadratic nonresidue. Then necessarily \(m\ge2g(r)\), so
\[
                q\ge 1+2g(r)(p-1).
\]
Equivalently every good rational rank-bank q with any prime over it splitting L satisfies
\[
 \boxed{\qquad q>r^2/5\quad\hbox{or}\quad
                   q\ge 1+2g(r)(p-1).\qquad}
\]
The second alternative is asserted when r≡3 mod4; for general r use \(q\ge1+6(p-1)\) there. On the primorial Linnik rays from the preceding note, \(g(r)>C\gg\log r\), so this excludes all companions below both quadratic absolute height and a logarithmically larger relative height than p. In particular whenever \(p\ge 1+r^2/(10g(r))\) on such a ray, no completely split rank-bank q is in the interior \(q<r^2/5\), with equality endpoints understood from the exact displayed inequalities.

## Proof: exact bracket vanishing without a coindex hypothesis

Since \(d_q=\operatorname{ord}_q2\mid2D r\), either \(d_q\mid2D\) or \(d_q\ge r\). In the former case q belongs to the fixed finite bank of prime factors of \(2^{2D}-1\), so cannot split L for large p≥2D r+1: its inert rational Frobenius \(-q\), or split Gaussian Frobenius of norm q, cannot be identity modulo the growing CM prime. We may assume \(d_q\ge r\).

If q is inert rational, its Frobenius over K is \(-q\) as established above. Complete splitting in either CM type requires \(p\mid q+1\). Write \(q+1=h p\), then \(h\le (r²/5+1)/(2Dr+1)<r\) for large r. Since p≡1 mod d_q and q+1≡2 mod d_q, \(h\equiv2\bmod d_q\) with \(d_q\ge r\), so h=2. This gives \(q=2p-1\equiv1\bmod4\) contrary to inertia of q.

If q is split rational but p inert, complete splitting requires Gaussian Frobenius \(\alpha\equiv1\bmod p\), impossible since
\[
             p\le|\alpha-1|\le\sqrt q+1\le r/\sqrt5+1<2Dr+1.
\]
Thus both p,q split. Write \(\alpha=1+\pi\beta\), m=Nβ≥1, with \(\alpha\) a Gaussian Frobenius of norm q. Since p≥2Dr+1,
\[
 m\le(\sqrt q+1)^2/p\le r/(10D)+O_D(1).
\]
From \(q-1=pm+2\Re(\pi\beta)\), and the congruences on p,q modulo d_q, the integer \(m+2\Re(\pi\beta)\) is divisible by d_q. But
\[
 |m+2\Re(\pi\beta)|\le m+2|\alpha-1|
      \le (1/(10D)+2/\sqrt5)r+O_D(1)<r
\]
for all large r, since even at D=1 the coefficient is \(0.1+0.894427\ldots<1\). Hence it vanishes exactly. This gives \(m\) even, relative height \(q=1+m(p-1)\), and, with \(w=\Im(\pi\beta)\),
\[
                    w^2=pm-m^2/4 .
\]
If m=2 then \(\alpha\) is purely imaginary, its norm a square. If m=4 then \(w²=4(p-1)\), forcing \(r^2\mid p-1\). With full rank \(p-1=2Dr k_p\) and r∤2D this means \(k_p\ge r\), i.e. \(p\ge2Dr²+1\); the relative norm \(q=1+4(p-1)\) is outside the quadratic window. Thus m≥6. Reduction modulo r gives the claimed congruence.

When \(r\equiv3\bmod4\), put \(k=m/2\ge3\). Then the norm equation gives \(w²\equiv m-m²/4=2k-k²=k(2-k)\) exactly. If \(k<g(r)\), both k and k−2 are positive quadratic residues, so k(2−k) is a nonresidue because −1 is a nonresidue. (Their residues are nonzero here because m≤r/(10D)+O(1).) This contradiction proves \(k\ge g(r)\). The result follows upon substituting \(m=2k\) into the relative height.

## Consequence for the actual S-ray rank obstruction

At exact b=1 the χ-multiplicity of the actual S-ray group modulo P² is \(r_\chi-r_S+1\), and only completely split K-primes can contribute to r_S as established earlier. Every good rational q contributing to that class-killing span must now be a genuine actual rank-bank prime **outside the displayed relative/absolute window**. On the even Dirichlet prime rays where rχ≥1, either χ S-ray multiplicity ≥2, or at least one such larger q is necessary. Quantitatively a drop of h ordinary χ dimensions by the rank-bank classes requires at least \(\lceil h/2\rceil\) distinct rational completely split companions because each rational split prime has at most two K-prime orbits. Bad q and the opposite split place have already been excluded as class-killers for large p.

No universal estimate of the class multiplicity or of all large rank-bank factors is proved. The class dichotomy, even with the exact relative ray and logarithmic gap, allows companions of arbitrary larger height and no direct squarefree-infinitude conclusion.
