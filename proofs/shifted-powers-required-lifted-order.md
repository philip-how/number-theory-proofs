# The actual lifted order required by a fixed shifted-power divisor

*AI-assisted proof note. This excludes only a small-order branch, and some explicit residue windows in a given order. It does not control the remaining high-order isolated squares or prove fixed-shift squarefree infinitude.*

Fix an integer \(c>1\) that is not a power of 2. Suppose \(p\) is odd and
\[
       p^e\mid 2^n+c,\qquad e\ge1.
\]
In particular \(p\nmid 2c\). Write \(T=\operatorname{ord}_{p^e}(2)\) and \(T_\pm=T/\gcd(2,T)\), the order after quotienting by signs. Then
\[
 T_\pm\ \ge\
   \frac{3}{4\log 2\,\log c}\,(e\log p-\log 2)^2.
 \tag{1}
\]
More strongly, for each fixed \(c\) as above,
\[
        \frac{T_\pm}{(e\log p)^2}\longrightarrow\infty
        \quad\text{along the actual incidences as }p^e\to\infty .
 \tag{2}
\]
Thus no fixed quadratic-log constant in lifted order suffices for infinitely many such incidences. This qualitative improvement uses two independent simultaneous relations and the Subspace Theorem, not just a tame-order collision. For a base-2 Wieferich square, \(e=2\) and \(T=\operatorname{ord}_p(2)\), so the statement restricts the ordinary order itself. For ordinary squares, the lifted order is \(p\operatorname{ord}_p(2)\) and the small-order bound need not be restrictive.

## A signed lattice and its hexagon

Consider
\[
 \Lambda=\{(u,v)\in\mathbb Z^2:2^u c^v\equiv1\ \text{or }-1\bmod p^e\}.
\]
Here negative powers are legitimate units modulo \(p^e\). The actual incidence gives \(c\equiv-2^n\bmod p^e\), so this condition is \(u+nv\equiv0\bmod T_\pm\); in particular the lattice index is exactly \(T_\pm\).

Put \(a=u\log2,\ b=v\log c\). The two positive integers obtained after clearing denominators have logarithms \(a_++b_+\) and \((-a)_++(-b)_+\). Their maximum is
\[
 \|(a,b)\|=\max(|a|,|b|,|a+b|).
\]
A signed difference of these integers is divisible by \(p^e\), and is nonzero for any nonzero lattice vector, because \(2,c\) are multiplicatively independent. Its absolute value is at most \(2\exp(\|(a,b)\|)\). Consequently the first minimum of the hexagonal unit ball for the scaled lattice is at least \(e\log p-\log2\). That ball has area \(3\) (a square of area \(4\) with two half-square triangles removed), and the covolume is \(T_\pm\log2\log c\). Minkowski's convex body theorem proves (1).

## Two independent relations and the qualitative gain

Let \(\lambda_1\le\lambda_2\) be the successive minima for this unit ball. Minkowski's second theorem gives
\[
  \lambda_1\lambda_2\le \frac{4}{3}T_\pm\log2\log c .
\]
Choose two independent scaled lattice vectors of norms at most \(\lambda_2\), and take the corresponding \(S\)-units \(U=\pm2^u c^v,\ V=\pm2^{u'}c^{v'}\) with signs chosen so that \(U,V\equiv1\bmod p^e\); \(S\) is the fixed rational prime support of \(2c\), together with the infinite place. They are multiplicatively independent by independence of their integer vectors, and
\[
 h(U),h(V)\le\lambda_2.
\]
Use [Corvaja–Zannier, Corollary 1 and inequality (1.3)](https://arxiv.org/pdf/math/0311030). For every \(\epsilon>0\), apart from finitely many pairs of multiplicatively independent \(S\)-units,
\[
  -\sum_w\log^- \max(|U-1|_w,|V-1|_w)
       \ \le\ \epsilon\max(h(U),h(V)).
\]
The term at \(p\) alone is at least \(e\log p\). The finite exceptional pairs cannot occur for unbounded \(p^e\), since each fixed pair has fixed nonzero rational numerators \(U-1,V-1\). Hence \(e\log p=o(\lambda_2)\) along any unbounded sequence of the actual prime powers. Combine this with \(\lambda_1\ge e\log p-\log2\) and the second-theorem upper bound to obtain (2). No effective rate of divergence is asserted.

The same reasoning works for several fixed targets: if \(2,c_1,\ldots,c_k>1\) are jointly multiplicatively independent and each \(2^{n_i}+c_i\) is divisible by the same \(p^e\), the signed relation lattice has index \(T_\pm\) in \(\mathbb Z^{k+1}\). Scale coordinates by the corresponding logarithms. The symmetric unit ball is defined by both the positive-coordinate sum and the negative-coordinate absolute sum being at most one. In dimension \(r=k+1\) its volume is \(\binom{2r}{r}/r!\), by summing \(1/(j!(r-j)!)\) in each sign orthant. In particular Minkowski gives a constant times \((e\log p)^r\) as a lower bound for \(T_\pm\); choosing two independent vectors again makes the second and higher minima grow faster than \(e\log p\), so \(T_\pm/(e\log p)^r\to\infty\). This extension is for simultaneous actual shared owners, not average occurrence in a market of varying shifts.

## Complementary residue markers

These independent necessary tests localize the phase even when the order is much larger than the lower bound. Let \(q\mid T\) with \(p\nmid q\), put \(\Delta=T/q\), and write \(n=j\Delta+t\) with \(0\le t<\Delta\). Then \(\zeta=2^\Delta\) has order \(q\) modulo \(p^e\), and
\[
 (-c)2^{-t}\equiv\zeta^j,\quad
 (-c)2^{\Delta-t}\equiv\zeta^{j+1}\pmod{p^e}.
\]
Put \(q_0=q/\gcd(q,j)\) and \(q_1=q/\gcd(q,j+1)\). These are the exact orders also modulo \(p\), because reduction has a \(p\)-power kernel. In the factorization of \(X^{q_i}-1\), all factors except \(\Phi_{q_i}\) are units mod \(p\) at the corresponding residue. Consequently both nonzero integers
\[
  2^{t\varphi(q_0)}\Phi_{q_0}(-c/2^t),\qquad
  \Phi_{q_1}(-c\,2^{\Delta-t})
\]
are divisible by \(p^e\). Nonvanishing follows because a rational root of unity is \(\pm1\) and \(c\) is not a power of 2. Factoring the cyclotomic polynomials over the complex numbers bounds the absolute values by \(2^{t\varphi(q_0)}(1+c)^{\varphi(q_0)}\) and \(2^{(\Delta-t)\varphi(q_1)}(1+c)^{\varphi(q_1)}\), respectively. In particular
\[
 \begin{aligned}
  e\log_2p &\le \varphi(q_0)\bigl(t+\log_2(1+c)\bigr),\\
  e\log_2p &\le \varphi(q_1)\bigl(\Delta-t+\log_2(1+c)\bigr),\\
  2e\log_2p &\le \varphi(q)\bigl(T/q+2\log_2(1+c)\bigr).
 \end{aligned}
\]
The individual tests depend on the actual \(j\) as well as proximity to the endpoints of the block. At \(q=2\) they are the two signed elementary exponential markers. The divisor factor can sharpen the complementary two-marker test on specified blocks; these tests do not generically improve the quadratic-log lower bound (2).

## A summable budget on genuine order-rational phase cones

Keep \(c>1\) fixed and not a power of 2, and restrict to square divisors (\(e=2\)). For each actual owner prime \(p\), write \(r_p\) for its least positive square-owner exponent. The full set of owners is the one class \(r_p\bmod T\), and \(1\le r_p\le T\). A signed period is not itself an owner period; it is only used to define the phase condition below.

Fix \(L>0\) and \(0\le\alpha<1\). Screen primes for which, for at least one label,
\[
  1\le b\le(\log p)^\alpha,\quad |u|\le L\log p,\qquad
  b r_p=u+jT_\pm,\quad j\in\mathbb Z .
  \tag{3}
\]
The index \(T_\pm\) here is the actual signed lifted order, not \(p\) or the tame order. This permits both ordinary and common-Wieferich square owners. From \(2^{b r_p}\equiv(-c)^b\bmod p^2\) and the definition of the signed period,
\[
 p^2\ \big|\ 2^{\max(u,0)}\ \pm\ c^b2^{\max(-u,0)}
\]
for one sign. The marker is nonzero by independence, and has logarithmic height at most \(|u|\log 2+b\log c+\log 2\). Hence \(|u|\asymp_{c,L}\log p\) for all sufficiently large screened \(p\): the upper bound is in (3) and the lower bound follows from \(b\log c=o(\log p)\).

For each fixed integer \(u\), the number of \(b\)'s is \(O_{c,L}((1+|u|)^\alpha)\). For each \(b\) and sign, the marker has log-height \(O_{c,L}(1+|u|)\), and every counted prime is at least \(\exp(|u|/L)\). Thus each such marker contributes \(O_{c,L}(1)\) primes \(p\). Counting a prime more than once can only enlarge the bound. The hexagon inequality gives \(T\gg_{c,L}u^2\), so
\[
 \sum_{\text{screened }p} T^{-1+\eta}<\infty
      \qquad\left(0\le\eta<\frac{1-\alpha}{2}\right).
 \tag{4}
\]

For a screen with a nonzero-winding label \(j\ne0\), positivity of \(b r_p\) and \(T_\pm\gg u^2\) force \(j\ge1\) for large \(p\). Hence \(r_p\gg_{c,L}|u|^{2-\alpha}\). For this part of the screen we have the stronger actual least-owner budget
\[
 \sum_{\substack{\text{screened }p\\
                  \text{some label has }j\ne0}}
 r_p^{-1+\eta}<\infty
 \quad\left(0\le\alpha<\tfrac12,\quad
              0\le\eta<\frac{1-2\alpha}{2-\alpha}\right).
 \tag{5}
\]
For example, the number of integer rows \(1\le n\le X\) receiving a witness from these primes with \(r_p>Z\) is \(O_{c,L,\alpha,\eta}(XZ^{-\eta})\) for \(\eta>0\): each contributes nothing if \(r_p>X\), and otherwise at most \(X/T+1\le2X/r_p\) actual owners. For (4) one can likewise bound *repeated* occurrences \(n\ge r_p+T\) from periods \(T>Z\) by \(O(XZ^{-\eta})\), regardless of winding.

The logarithmic endpoint for (5) at \(\eta=0\) is also valid with \(b\le\sqrt{\log p}/(\log\log p)^\theta\) for any \(\theta>1/2\), since the summed weights are \(O(1/[|u|(\log |u|)^{2\theta}])\). In the zero-winding branch \(b r_p=u\) there is no comparable least-owner bound: the true first hit can be only logarithmic in the size of its prime square. Thus (4)–(5) control specific incidence cones and the repeated tail, not unconditioned squarefreeness.
