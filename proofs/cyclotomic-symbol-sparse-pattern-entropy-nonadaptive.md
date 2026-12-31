# Sparse-pattern rational rigidity and nonadaptive saturated cyclotomic source proliferation

31 December 2026. AI-assisted follow-up to the exact rational-function cyclotomic symbol capacity theorem. Same scope: assume the fixed positive odd integer \(c>1\) is all-good, meaning \(2^n+c\) is eventually squarefree; no contradiction or fixed-shift squarefree-infinitude theorem. This new argument gives an explicit many-source lower bound at all auxiliary-primary levels in a **single nonadaptive block**, with no dependence of the step on the actual sources and no ERH or Wieferich density input.

We use the exact reciprocity identity and selected-prime consequences from §§1–2 of the companion rational-function theorem (itself a specialization of [higher/composite cyclotomic reciprocity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md)). Restate relevant notation. Fix ordinary auxiliary prime \(\ell\ge5\), \(\beta_\ell=(2^{\ell-1}-1)/\ell\not\equiv0\bmod\ell\). On \(n=n_0+Hj,\ j=0,\ldots,\ell-1\), with \(\ell\nmid H\), the actual active primes \(q\) dividing \(\Phi_{2\ell^s}(2^n,c)\) with nonzero symbol are base-2 Wieferich, exact depth one, satisfy
\[
 b_q=v_\ell(d_q)=v_\ell(q-1)\ge s,\quad
 d_q=\operatorname{ord}_q(2)=\ell^{b_q}e_q,\quad\ell\nmid e_q,
\]
and have contact phase \(r_q\) with \(2^{r_q}\equiv-c\bmod q\). The exact normalized sum of their symbols equals
\[
 y(j)=\begin{cases}x_j/(x_j+c),&x_j+c\not\equiv0\pmod\ell,\\
 1/2,&x_j+c\equiv0\pmod\ell,\end{cases}
 \quad x_j=2^{n_0}(2^H)^j\bmod\ell .
\]
A source contributes if and only if \(d_q/\ell^s\mid n-r_q\) and \(u_q=(n-r_q)/(d_q/\ell^s)\not\equiv0\bmod\ell\). Its unnormalized coefficient there is \(A_q/u_q\), \(A_q=(q-1)/d_q\). All these are actual divisibilities and exact symbol values, not free interpolation variables.

## 1. One level: arbitrary pattern fibres, not just adjacent matches

Fix \(s\). Let \(K\) be the number of distinct active primes with \(b_q=s\) anywhere in this block, and \(M\) the number with \(b_q>s\). Each latter prime occurs at at most one position by the above condition. For each former \(q\), write \(E_q=e_q/\gcd(e_q,H)\). Its support is one residue class modulo \(E_q\), except for the possible zero-denominator position at
\[
 a_q=(r_q-n_0)/H\in\mathbb F_\ell .
\]
Indeed at actual compatible positions \(u_q=(n-r_q)/e_q\equiv e_q^{-1}(n-r_q)\pmod\ell\), using \(\ell\nmid e_q\) even if \(e_q\nmid H\). Thus the normalized coefficient at every active position is
\[
 \frac{A_q e_q}{\beta_\ell H}\cdot\frac1{j-a_q}.
\]
This formula holds for mixed as well as full labels; it is not applied off their actual support.

Delete the at most \(K\) pole positions of these exact-primary labels and the at most \(M\) positions with higher-primary sources. Let \(\mathcal J\subseteq\{0,\ldots,\ell-1\}\) be the remaining positions, \(|\mathcal J|\ge\ell-K-M\). On \(\mathcal J\), each exact-primary label's indicator is exactly its single compatible phase modulo \(E_q\), including \(E_q=1\). No singular-target positions need be deleted.

For each realized indicator pattern \(\mathcal P\) on \(\mathcal J\), the normalized sum is a fixed rational function \(R_{\mathcal P}(X)\), the sum of its selected inverse labels. Group identical poles, delete zero sums, and write \(k\le K\) for its nonzero pole count. It is nonzero for a realized pattern since the target is nonzero at every sampled point. Its relatively prime numerator \(P\) and denominator \(Q\) have degrees at most \(k-1\) and exactly \(k\). Every point in this pattern's fibre satisfies \(R_{\mathcal P}(j)=y(j)\), and is not a pole.

If the whole target is constant (in particular if \(H\) is divisible by \(\operatorname{ord}_\ell(2)\), or \(\ell\mid c\)), the fibre has at most \(k\) points: \(P-yQ\) is nonzero of degree \(k\). This includes an all-singular constant target.

In the nonconstant case, \(c\ne0\) and \(G=2^H\ne1\bmod\ell\). The singular subset of the fibre has at most \(k\) points by the same polynomial bound with \(y=1/2\). For nonsingular points, put \(V=P/(Q-P)\). This is nonzero rational, has denominator degree \(k\), finite poles, and \(V(j)=x_j/c\). For **every nonzero integer difference** \(h\) between two sampled positions, \(-\ell+1\le h\le\ell-1\), any matched nonsingular pair \(j,j+h\) satisfies \(V(j+h)=G^hV(j)\). If \(k<\ell\), this rational identity cannot hold identically, for invariant finite poles under translation by the nonzero residue \(h\) would force a full orbit of \(\ell\) poles, exceeding denominator degree. This is valid even for \(G^h=1\). Each fixed integer difference therefore has at most \(2k\) matching starting residues by cross multiplication. Taking integer rather than residue differences avoids a wraparound ambiguity in \(G^j\).

If there are \(m\) nonsingular fibre points, their ordered distinct pairs obey \(m(m-1)\le4k(\ell-1)\). Hence every fibre has size at most
\[
             k+1+2\sqrt{k\ell}\ \le K+1+2\sqrt{K\ell}.            \tag{1}
\]
No consecutive-pair condition is imposed; points may be distributed arbitrarily. If \(K\ge\ell\) the final lower bound below is already trivial, so the required \(k<\ell\) causes no restriction.

## 2. Exact-primary source alternative via grouped phase entropy

Define \(f(\ell)=(\log\ell)^2/\log\log\ell\) for sufficiently large \(\ell\), all logarithms natural. The following estimates are uniform in \(s,n_0,H,c\) within their stated hypotheses. For every such block and level, either
\[
 M>\ell^{1/3}\qquad\text{or}\qquad
 K\ge(a-o(1))f(\ell),                                         \tag{2}
\]
where \(a=1/4\) if the target is constant, and \(a=1/16\) in general. In the small-\(K\) branch of the proof, the bound in fact counts exact-primary primes with large residual step period as described below, not just total \(K\).

Proof: assume \(M\le\ell^{1/3}\); if \(K\ge f(\ell)\), the asserted count is immediate. Otherwise \(K<f(\ell)\), so \(|\mathcal J|=\ell(1-o(1))\). The case \(K=0\) is impossible because the remaining block is nonempty and the target nonzero. Choose a uniform random \(j\in\mathcal J\). Its selected-source pattern has entropy at least \(\log|\mathcal J|\) minus the logarithm of the largest fibre: this follows by the elementary chain rule since the pattern is a deterministic function of \(j\). By the constant-target cap \(k\) or by (1), respectively,
\[
 H(\text{pattern})\ \ge\
 \begin{cases}
 (1-o(1))\log\ell,&\text{constant target},\\
 (1/2-o(1))\log\ell,&\text{general target}.
 \end{cases}                                                   \tag{3}
\]
In the second case we used \(\log K=O(\log\log\ell)\), so the bound \(\log(K+1+2\sqrt{K\ell})\le(1/2+o(1))\log\ell\) is uniform. This estimates the actual symbol-support pattern, not a generic assertion of target injectivity.

For integer \(T\ge1\), all labels with \(E_q\le T\) have indicators jointly determined by \(j\bmod \operatorname{lcm}(1,\ldots,T)\), with entropy at most \(\psi(T)=\log\operatorname{lcm}(1,\ldots,T)\). The deletion of poles ensured this exact dependence despite the original inverse label's zero at its pole. Any other label has probability at most
\[
 \frac{\lceil\ell/E_q\rceil}{|\mathcal J|}
 \le(1+o(1))(1/(T+1)+1/\ell)
\]
on the remaining sample. For \(T\asymp\log\ell\) this tends to zero, so its binary entropy is at most \((1+o(1))\log T/T\), uniformly. Indeed \(h(u)=-u\log u-(1-u)\log(1-u)=u\log(1/u)+O(u)\) and is increasing for \(u\le1/2\). Let \(K_T\) count actual exact-primary labels with \(E_q>T\). Grouped entropy subadditivity gives
\[
 H(\text{pattern})\le\psi(T)+(1+o(1))K_T\log T/T .               \tag{4}
\]
No label independence is used, and repeated phase patterns only lower entropy.

For the constant case set \(T=\lfloor\frac12\log\ell\rfloor\); for the general case set \(T=\lfloor\frac14\log\ell\rfloor\). PNT gives \(\psi(T)=T+o(T)\). Combining (3) and (4) yields
\[
 K_T\ge(a-o(1)) f(\ell),\qquad
 a=1/4\ \text{or}\ 1/16,
\]
in the branch \(K<f(\ell)\). This proves (2). The use of PNT can be replaced by elementary Chebyshev bounds at a smaller positive coefficient. No extra density theorem for ordinary auxiliary primes has been used here.

## 3. Nonadaptive additive proliferation simultaneously at all levels

Take the SAME block \(n=n_0+Hj,\ 0\le j<\ell\), for arbitrary \(S\ge1\) levels \(s=1,\ldots,S\). Let \(m_\ell=(a-o(1))f(\ell)\) from (2), chosen uniformly over the blocks and levels and positive for sufficiently large \(\ell\). At every level, either its exact-primary bank \(b_q=s\) has at least \(m_\ell\) distinct actual primes, or its higher-primary singleton bank has more than \(\ell^{1/3}\) distinct actual primes.

Call the numbers of levels in the first and second classes \(g,h\), respectively, assigning levels satisfying both to the first, so \(g+h=S\). Exact-primary banks in the first class are mutually disjoint since the same prime has only one valuation \(b_q\). Higher-primary singleton banks in the second class are also mutually disjoint: if \(b_q>s\), any occurrence at that lower level requires \(\ell\mid n-r_q\), which is true at at most ONE sampled position in the complete block. At that position \(-2^n/c\) has one exact order, so only one such lower level can occur. Thus the union of all actual active primes across the block and levels is at least
\[
 \max(m_\ell g,\ell^{1/3}h)
 \ge\frac{m_\ell\ell^{1/3}}{m_\ell+\ell^{1/3}}S
   =(a-o(1)) S f(\ell).                                        \tag{5}
\]
A prime could occur once in the exact-primary bank and once in a lower singleton bank, so the maximum, not the sum, is taken. There is no factor-two loss asymptotically because a level using the singleton alternative has polynomially many sources, vastly exceeding \(f(\ell)\).

To make (5) a controlled prime-height statement, take either:

- \(H=\operatorname{ord}_\ell(2)\), \(1\le n_0\le H\) chosen nonsingular. The target is constant, \(n\le\ell H\le\ell^2\), and \(a=1/4\). All the distinct actual native primes counted by (5) have \(\log q\le C_c\ell^{S+2}\), from the true norm bound.
- \(H=n_0=1\). Then \(1\le n\le\ell\), \(a=1/16\) always, and all these primes have \(\log q\le C_c\ell^{S+1}\). If \(\ell\mid c\), the constant-target coefficient \(1/4\) is available as well.

The error in (5) only depends on \(\ell\to\infty\), not on the number \(S\) of levels. In particular for every sufficiently large ordinary auxiliary prime and arbitrary growing \(S\), all-good forces this many distinct actual saturated primes in one common nonadaptive finite block of homogeneous norms at the indicated height. Unlike the earlier adaptive linear-in-\(\ell\) bound, this avoids any enlargement of \(H\) based on the discovered primes. It does not claim that all of those primes have exact primary valuation matching their selected level; the alternatives and mixed sharing are accounted for explicitly.

Large native banks can still satisfy these constraints. This is a genuine necessary proliferation theorem, not elimination of an arbitrary all-good shift or of a singleton square owner.
