# Joint owner–cofactor rank and coefficient-box systoles for shifted powers

*AI-assisted proof note, 22 December 2026. Sections 1–3 are unconditional. Section 4 explicitly uses the externally reported checked rational abc theorem. These are constraints on actual factorizations, not a resolution of isolated square owners or Erdős #1102.*

Fix coprime integers \(a\ge2,b\ne0\), with \(a,|b|\) multiplicatively independent. Consider the positive values
\[
 F_{n,\sigma}=a^n+\sigma b,\qquad N\le n\le N+H,\quad \sigma\in\{1,-1\},\quad 1\le H\le N
\]
for sufficiently large \(N\). Either sign alone may be used. A selected family consists of distinct row-and-sign labels \(i\), with positive integer divisors \(D_i\mid F_i\) and \(Q_i=F_i/D_i\). Rank means the rational rank of their vectors of rational-prime valuations.

## 1. Arithmetic input: uniform nonowner budget

For each prime select a maximal-valuation label in the full signed block, resolving ties arbitrarily. Write \(S\) for the total logarithmic valuation mass on the remaining labels. Then
\[
 S\ll_{a,b} H^{3/2}.
\]
This is the signed, block-width version of the input to the earlier [large-divisor rank theorem](shifted-powers-asymptotically-full-divisor-rank.md); the underlying rank-two marker bound is in [weighted CRT divisor laws](shifted-power-weighted-crt-divisor-laws.md).

Indeed, a supported layer \(p^j\mid F_i\) with \(t=\operatorname{ord}_{p^j}(a)\le D\) supplies a relation \(\pm b\in\langle a\rangle\) modulo \(p^j\). By pigeonholing a square box of more than \(D\) monomials, \(p^j\) divides a nonzero integer numerator of \(a^u(\pm b)^v-1\), with \(|u|,|v|\ll\sqrt D\). There are \(O(D)\) possible markers for the two signs together, each of logarithmic size \(O_{a,b}(\sqrt D)\). Charging the largest supported depth at each prime to their product gives
\[
 \sum_{\substack{\text{supported }(p,j)\\t\le D}}\log p\ll D^{3/2}.
\]
Primes dividing \(ab\) cannot occur since \(\gcd(a,b)=1\). A layer occurring at two distinct labels has \(t\le2H\): for different indices its lag \(h\) satisfies \(a^h=\pm1\pmod{p^j}\), and equal indices of opposite signs can share only \(p=2,j=1\). Each sign contributes one phase modulo \(t\); hence the number of nonowner hits at such a layer is \(O(H/t)\). Sum the layer bound in dyadic order ranges to obtain \(S\).

A second useful bound is
\[
 \sum_i\sum_p \min\{v_p(F_i),\,\max_{k\ne i}v_p(F_k)\}\log p\le2S.
 \tag{1}
\]
For each prime the nonowner contribution equals its sum off the chosen maximal label, and the contribution at that maximal label is the second-largest valuation, at most that same sum. The maximum in (1) is over all other labels in the full block.

## 2. Joint rank of square-owner primes and their cofactors

Suppose \(h\) selected labels each have an ordinary prime \(p_i>2H\), with \(v_{p_i}(F_i)=2\) and
\[
 Q_i=F_i/p_i^2,\qquad \log Q_i\ge\kappa N
\]
for a fixed \(\kappa>0\). Ordinary means \(\operatorname{ord}_{p_i^2}(a)=p_i\operatorname{ord}_{p_i}(a)\). The \(p_i\) are distinct, and each has valuation at most one at any other label, by the signed period comparison. Then the combined \(2h\) vectors of \(p_i,Q_i\) have rank
\[
 2h-O_{a,b,\kappa}(H^{3/2}/N).
 \tag{2}
\]
In particular they have full rank if \(H=o(N^{2/3})\), or \(H\le cN^{2/3}\) with a sufficiently small fixed \(c>0\).

Strip every designated prime \(p_j\) from each \(Q_i\). Because \(p_j\) uniquely attains its maximal depth at its own label and has zero valuation in its own cofactor, the aggregate stripping cost is at most \(S\). Delete \(O(H^{3/2}/N)\) rows with cost at least \(\kappa N/2\). Each remaining stripped cofactor \(R_i\) has \(\log R_i\ge\kappa N/2\).

For each \(i\) let \(P_i\) be the primes with \(v_p(R_i)>\max_{k\ne i}v_p(F_k)\). These sets are disjoint. By (1), delete a further \(O(H^{3/2}/N)\) rows so that the log mass on \(P_i\) exceeds half of \(\log R_i\). The matrix
\[
 M_{ij}=\sum_{p\in P_i}v_p(R_j)\log p
\]
has strict column diagonal dominance: the diagonal entry contains more than half of the respective column's entire prime mass, whereas all off-diagonal entries use disjoint other-prime sets. Thus it is nonsingular. The surviving stripped vectors are independent. Projection deleting the designated prime coordinates kills the independent vectors of all \(h\) owner primes, so (2) follows.

## 3. Full coefficient boxes and a quotient systole

More generally, suppose \(Q_i=F_i/D_i\) satisfies \(\log Q_i\ge\kappa N\), \(\log D_i\le L\) with \(L\ge1\), and each \(D_i\) has a designated prime not dividing any other \(D_j\). (Such primes are automatically coprime to \(a\).) This includes distinct square-owner primes but does not impose ordinariness. There is \(c=c(a,b,\kappa)>0\) such that all products
\[
 \prod_i Q_i^{u_i},\qquad 0\le u_i\le B,\quad u_i\in\mathbb Z,
 \tag{3}
\]
are distinct whenever \(B\ge1\) and
\[
 B(1+H^{3/2}/N)L\le cN .
 \tag{4}
\]
For polynomial-height \(D_i\), i.e. \(L=O(\log N)\), a full dyad \(H=N\) thus permits \(B\) of order \(\sqrt N/\log N\), with no row deletions.

The stronger quotient formulation is as follows. Let
\[
 s_i=\sum_{\substack{p:\,i\text{ is not}\\\text{the maximal label at }p}}v_p(Q_i)\log p,\quad
 G=\{i:s_i\le\kappa N/4\},\quad E=\{i:s_i>\kappa N/4\}.
\]
There are \(O(H^{3/2}/N)\) labels in \(E\), since \(\sum_i s_i\le S\). The subgroup generated by the \(Q_i\) for \(i\in G\) is free on those generators. In the quotient by this subgroup, the images of the remaining cofactors have distinct products throughout the same coefficient box (4). Equivalently, no nonzero relation has \(|z_i|\le B\) for \(i\in E\), even if the coefficients for \(i\in G\) are arbitrary integers.

Proof. Any relation \(\prod Q_i^{z_i}=1\) implies, at each prime, that the absolute weighted valuation of the maximal label cannot exceed the sum for all other labels. Hence
\[
 \sum_i |z_i|(\log Q_i-2s_i)\le0.
 \tag{5}
\]
If \(z_i=0\) on \(E\), (5) forces every coefficient to vanish, proving the claim about \(G\). If \(|z_i|\le B\) only on \(E\), the good coefficients have
\[
 \frac{\kappa N}{2}\sum_{i\in G}|z_i|\le2B\sum_{i\in E}s_i .
\]
Together with the bound on \(|E|\), this gives \(T=\sum_i|z_i|\ll BH^{3/2}/N\), including the case \(E\) is empty.

Now use the actual reciprocal quotient identity, sharpening the earlier [cross-row entropy argument](plus-three-cross-row-cofactor-entropy.md):
\[
 \Lambda=a^{\sum z_i n_i}\prod D_i^{-z_i}
 =\prod_i(1+\sigma_i b a^{-n_i})^{-z_i},\qquad
 |\log\Lambda|\ll_b T a^{-N}.
\]
The designated prime condition proves \(\Lambda\ne1\) at any active label. Write \(\Lambda=a^m A/C\) where the positive odd-or-even integers \(A,C\le\exp(LT)\) come from the two products of the \(D_i\), subsequently reduced. If \(m\ge0\), integer spacing gives \(|\Lambda-1|\ge1/C\); if \(m<0\), use \(|\Lambda^{-1}-1|\ge1/A\). Under (4) the upper bound on either difference is \(O_b(Ta^{-N})\). Consequently
\[
 LT+\log(O_b(T))\ge N\log a ,
\]
which contradicts (4) for sufficiently small fixed \(c\) and large \(N\). The same argument proves (3) by taking differences of coefficient vectors.

No finite bound on all possible integer relation heights is asserted here.

## 4. Wider complete rank with the checked abc input

Assume the rational abc theorem as reported formally checked on [Sutherland's verification page](https://math.mit.edu/~drew/abc/). Retain the designated-prime condition and fix polynomial-height \(D_i\), \(\log D_i\le C\log N\). Then all selected cofactors \(Q_i\) are absolutely multiplicatively independent, with no coefficient restriction, for
\[
 H\le c_{a,b,C}N^{2/3}(\log N/\log\log N)^{2/3}
 \tag{6}
\]
with a sufficiently small fixed \(c_{a,b,C}>0\).

The abc input gives \(\log\operatorname{rad}(F_i)\ge(1-o(1))\log F_i\), uniformly in the block, since \(a,b\) are fixed and coprime. The log mass of simple prime factors is therefore \((1-o(1))\log F_i\ge(1-o(1))N\log a\). Removing \(D_i\) costs only \(O(\log N)\). A simple prime shared with another label contributes to (1), so all but \(m=O(H^{3/2}/N)\) selected labels have a prime dividing \(Q_i\) exactly once and absent from *every* other label in the full block. Thus in any multiplicative relation the coefficients at these labels vanish identically.

The exceptional labels need not be consecutive. Their remaining subset is covered by the absolute local-log independence argument in [cross-row cofactor independence](cross-row-cofactor-local-log-independence.md), using the real Matveev bound. For clarity: a minimally dependent subset of \(k\) labels admits a nonzero integer relation with coefficients bounded by \((k-1)!(C_aN)^{k-1}\) by signed minors of the prime-valuation matrix. The exact reciprocal identity above gives \(\Lambda\ne1\), with \(\log|\Lambda-1|\le -N\log a+O(k\log(kN))\). Apply the rational-positive-base form of Matveev to \(a,D_i\) with the resulting integer exponents. The explicit bound in [Bugeaud–Mignotte–Siksek, Theorem 9.4](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n3-p05.pdf) has negative exponent bounded by
\[
 \exp(O(k))\, (k+1)^{4.5}\,(1+O(k\log(kN)))\,(C'\log N)^k .
\]
For \(k\le(1-\epsilon)\log N/\log\log N\), this is at most \(N^{1-\epsilon/2}\) for large \(N\), contradicting the reciprocal upper bound. Choose the constant in (6) so that the number \(m\) of exceptional labels is at most this threshold, say with \(\epsilon=1/2\). This proves complete rank.

Compared with the earlier [private simple-prime theorem](dyadic-private-simple-primes-long-blocks.md), (6) widens the block for **rank**, not for the stronger pointwise existence of private simple primes. The arithmetic inputs are credited to the preceding layer-budget, abc and logarithmic-form results; the new deductions are the joint rank, coefficient-box quotient systole, and the combination of sparse exceptions with local-log independence.

These conclusions remain consistent with one distinct isolated square prime on every selected row. They do not show that any full \(F_i\) is squarefree.
