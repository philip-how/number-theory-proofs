# Clusters of primes at a fixed shifted factorial endpoint

*AI-assisted proof note. The results concern packets of distinct actual prime divisors, including square divisors. They do not exclude isolated prime squares.*

Fix a finite set \(\mathcal C\) of nonzero integer shifts and an integer \(J\ge2\). At a single row \(n\), suppose that \(J\) distinct odd primes
\[
  X\le q_0<\cdots<q_{J-1}\le 2X,\qquad q_i>n
\]
divide \(n!+c_i\), with \(c_i\in\mathcal C\). Put \(s_i=q_i-1-n\), \(s=s_0\), \(K=s_{J-1}\). Exclude the degenerate Wilson markers \((s_i,c_i)=(0,1),(1,-1)\). Fix \(\eta>0\) and impose
\[
 K!\le X^{J-\eta},\qquad K!/s!\le X^{1-\eta}.
 \tag{1}
\]
The number of rows in the block with such a packet is \(O_{\mathcal C,J,\eta}(1)\), uniformly in \(X\). For large \(X\), no packet is possible if \((-1)^n c_0<0\). Every packet also satisfies the deterministic obstruction
\[
 \frac{K!}{s_{J-2}!}\ \bigg|\ \frac{M}{c_{J-1}}
     \prod_{0\le a<b\le J-2}(s_b-s_a),
 \tag{2}
\]
where \(M\) is any fixed positive common multiple of the \(|c|\) in the menu. In particular, for a single shift there are no such packets with \(J=2\) or \(J=3\); when \(J\ge4\), their span must satisfy
\[
 (K-s)^{\binom{J-1}{2}}\ge \frac{K!}{s_{J-2}!}.
\]
There is no bounded-gap assumption in (1). All square divisors in the same geometry are covered because the proof uses first-power divisibility only. The companion square-specific phase method is not needed here.

## Proof

Set \(T=n+1\), so \(q_i=T+s_i\). Wilson's theorem gives \(c_i s_i!\equiv(-1)^{s_i}=(-1)^n\bmod q_i\). As the marker is nonzero, \(s!\gg_{\mathcal C}X\), and by (1), \(K=O_J(\log X/\log\log X)\) and \(s\to\infty\). Let
\[
 V=\prod_{a<b}(s_b-s_a),\quad
 \Delta_i=\prod_{j\ne i}(s_j-s_i),\quad
 R(T)=(-1)^n \sum_i\frac{M}{c_i}\frac{K!}{s_i!}
       \frac{V}{\Delta_i}\prod_{j\ne i}(T+s_j).
\]
Every coefficient of \(R\) is integral because \(\Delta_i\mid V\) up to sign. Evaluating modulo \(q_i\) substitutes \(T=-s_i\); the \(i\)-term gives \(V\,(M/c_i)(K!/s_i!)\,(-1)^n\equiv VMK!\bmod q_i\). Distinctness of the primes yields
\[
 \prod_i q_i\ \big|\ VMK!-R(T).
 \tag{3}
\]
By (1), the left-multiple candidate on the right has absolute value at most \(O_{\mathcal C,J}(V X^{J-\eta})=o(X^J)\), since \(V\le K^{\binom{J}{2}}\). Thus equality \(VMK!=R(T)\) is forced.

Modulo \(A=K!/s_{J-2}!\), the left and every term except the last vanish. Each \(q_i>K\) is a unit mod \(A\); cancel the product of the other \(q_i\). Since \(V/\Delta_{J-1}\) is the signed Vandermonde product on the other \(J-1\) nodes, this gives (2). When all shifts coincide, choose \(M=|c|\). For \(J=2\) the product on the right is empty; for \(J=3\) it is \(s_1-s_0<K\), whereas \(A\ge K\).

For cardinality and parity, compare the \(i\)-term to the \(0\)-term. Write \(d=s_i-s\ge2\) (the primes are odd). The ratio in absolute value is at most
\[
 O_{\mathcal C}(s+1)^{-d}(1+d)^{J-2},
\]
because \(q_0/q_i\le1\) and 
\(\Delta_0/|\Delta_i|=\prod_{j\ne0,i}(s_j-s)/|s_j-s_i|\le(1+d)^{J-2}\).
For fixed \(J\), the sum is \(O_{\mathcal C,J}(s^{-2})\), uniformly even for growing gaps. Thus the sign of \(R(T)\) is the sign of \((-1)^n/c_0\), giving the parity obstruction. Taking magnitudes in the equality yields
\[
  |c_0|s!\prod_{j>0}(s_j-s)
       =\left(1+O_{\mathcal C,J}(s^{-2})\right)\prod_{j>0}q_j.
 \tag{4}
\]
In particular \(X^{J-1}/K^{J-1}\ll_{\mathcal C,J}s!\ll_{\mathcal C,J}X^{J-1}\). The window for \(\log(s!)\) has width \(O_J(\log\log X)\), while successive values of \(\log(s!)\) are spaced by \(\asymp_J\log\log X\) there (by Stirling and (1)). Hence only \(O_{\mathcal C,J}(1)\) integers \(s\) are possible. For each \(s\) and \(c_0\), \(q_0\) divides the fixed nonzero integer \(c_0s!-(-1)^s\) of size \(O_{\mathcal C,J}(X^{J-1})\), and so there are \(O_J(1)\) choices of \(q_0\ge X\). Each determines \(n=q_0-1-s\). This proves the claimed bound on rows, not merely a density bound.

## A full logarithmic endpoint corridor

For fixed integer \(L\ge2\) and \(0<\epsilon<1\), consider all nondegenerate contacts on a row with \(q_i\in[X,2X]\) and
\[
 s_i!\le X^{L-\epsilon}.
\]
Outside \(O_{\mathcal C,L,\epsilon}(1)\) rows, the number of distinct primes in this whole corridor is at most \(L(L-1)/2\). The same bound holds on every sufficiently large row of the parity opposite to the shift sign if all shifts have the same sign. To prove this let \(\delta=\epsilon/(4L)\), and partition \(\log(s_i!)/\log X\) into \(L-1\) consecutive bands of width \(1-2\delta\) from \(1-\delta\). Nondegeneracy gives the lower endpoint for large \(X\), and the upper endpoint \(L-(2L-1)\delta\) is above \(L-\epsilon\). The \(i\)-th band (\(1\le i\le L-1\)) has upper endpoint \(i+1-(2i+1)\delta\); if it contains \(i+1\) primes, apply (1) with \(J=i+1,\eta=2\delta\). Each band therefore contributes at most \(i\) primes off a bounded number of exceptional rows (and with no exceptions on the stated parity). A degenerate Wilson marker can contribute one additional candidate for a fixed shift, and is deliberately outside the theorem.

For \(J=2\) the exact obstruction includes the same-row portion of the earlier [two-contact endpoint argument](factorial-cross-prime-endpoint-spacing.md) when the factorial-height ratio also meets (1). That earlier two-contact argument remains stronger for wider height ratios and gives cross-row spacing; the higher-dimensional and parity statements above concern same-row packets.
