# Full-factorial congruence and a logarithmic gain in actual cross-row cofactor rank

*AI-assisted proof note, 22 December 2026. Uses the explicitly named externally kernel-checked effective rational abc inequality. This is a necessary restriction on an actual moderate-owner cover, not an exclusion of a singleton or a fixed-shift infinitude theorem.*

Fix \(c\ne0\), \(s=\operatorname{sgn}(c)\), and distinct rows \(X\le n_i\le2X\) for large integer \(X\). Write
\[
 M_i=n_i!/|c|,\qquad S_i=M_i+s,\qquad Q_i=S_i/p_i^{e_i},
\]
where \(p_i>n_i\) are pairwise distinct actual prime divisors, \(e_i\ge2\) and \(p_i^{e_i}\mid S_i\). No assumptions are made on the remaining prime factors of \(Q_i\). Put \(M_0=X!/|c|\) and \(L_0=\log M_0\). All these numbers are integers for large \(X\).

The new restriction is independent of gaps among the selected rows. It strengthens the long-block case of [the earlier weighted product-height separation](factorial-cofactor-weighted-product-height.md), when assigned primes are distinct and their total radical budget is sufficiently small.

## 1. Exact congruence and radical deficit

Fix \(\eta>0\), and assume
\[
                  \sum_i\log p_i\le(1-\eta)L_0.                  \tag{1}
\]
For any nontrivial integral multiplicative relation
\[
                         \prod_i Q_i^{a_i}=1,
\]
the extracted prime product \(P=\prod_i p_i^{e_i a_i}\) is a nonunit positive rational, by unique factorization and distinct assigned primes. Since \(Q_i p_i^{e_i}\equiv s\pmod{M_0}\) and \(Q_i,p_i\) are units at this modulus, exactly
\[
             P\equiv s^{\sum_i a_i}\pmod{M_0}
\]
in the rational unit group. Write \(P=u/v\) with coprime positive integers \(u,v\), and \(\sigma=s^{\sum_i a_i}\). The integer \(D=u-\sigma v\) is nonzero and divisible by \(M_0\); \(u,v,|D|\) form a primitive abc triple after ordering the positive entries. Its maximum \(H\) satisfies \(\log H=h(P)+O(1)\), where \(h\) is logarithmic rational height. Also \(\log H\ge L_0-O(1)\).

The radical of \(D\) satisfies \(\operatorname{rad}D\le\operatorname{rad}(M_0)|D|/M_0\), and the radical of \(uv\) consists only of assigned primes. Thus
\[
 \log H-\log\operatorname{rad}(uvD)
 \ge L_0-\sum_i\log p_i-\vartheta(X)
 \ge(\eta-o(1))L_0.                                             \tag{2}
\]
This is a full-factorial congruence, not a congruence merely modulo the chosen owner primes or modulo one small prime.

As an external input use the checked explicit rational abc inequality of Alpöge–Anonymous–Claude, [statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean) and [independent kernel verification](https://math.mit.edu/~drew/alpoge-anon-claude/). The parameter calculation in [the checked radical-deficit note](factorial-radical-deficit-checked-abc.md), equation (4), applies unchanged to every primitive integer triple of maximum \(H\to\infty\): putting \(L=\log H\), its logarithmic radical deficit is at most
\[
                  (12\log2+o(1))L/\log\log L.                   \tag{3}
\]
In particular (2) and (3), with \(L\ge L_0-O(1)\), prove
\[
 \boxed{\displaystyle
 \sum_i e_i |a_i|\log p_i
       \ge \left(\frac{\eta}{12\log2}-o(1)\right)
                        L_0\log\log X .}                        \tag{4}
\]
Here \(h(P)\le\sum_i e_i|a_i|\log p_i\), and \(\log\log L_0\sim\log\log X\). The \(o(1)\) is uniform over the selected rows, primes and relation, with fixed \(c,\eta\). No assumption that \(\log H\) is polynomial is needed: the asymptotic inequality (3) is uniformly valid for all sufficiently large \(L\).

The same argument gives a small-product restriction. If \(R=\prod_i Q_i^{a_i}\) is a rational number of height \(o(L_0)\), and \(PR\ne\sigma\), then \(PR\equiv\sigma\bmod M_0\). The additional radical contribution is at most \(2h(R)=o(L_0)\), so
\[
 h(R)+\sum_i e_i|a_i|\log p_i
    \ge \left(\frac{\eta}{12\log2}-o(1)\right)L_0\log\log X.
\]
The exact exception \(PR=\sigma\) represents a relation among the *full* shifted factorials and is not ruled out by this argument. For a relation \(R=1\) the exception cannot arise.

## 2. A cross-row rank consequence on the full dyad

Suppose \(p_i\le (2X)^A\), \(e_i\le e\) with fixed \(A,e\), and \(h\) denotes the number of rows. We may choose any representative per distinct assigned prime, and restrict to \(h\le\delta X\) with \(A\delta<1\). Then (1) holds with a positive constant \(\eta\) depending only on \(A,\delta\). By (4) every nonzero relation obeys
\[
                  \sum_i|a_i|\gg_{A,e,\delta}X\log\log X.        \tag{5}
\]

Let \(J=\lfloor c_0 X\log\log X/h\rfloor\), with fixed \(c_0>0\) sufficiently small. All \((J+1)^h\) products with exponents independently chosen from \(0,\ldots,J\) are distinct, because a difference vector has \(\ell_1\) norm at most \(hJ\), smaller than the bound (5).

Let \(d\) be the multiplicative rank over \(\mathbb Q\) of the valuation vectors of these \(Q_i\). Choose \(d\) prime-coordinate functionals whose restriction to their span is injective. Each product remains distinct under this projection, and its nonnegative exponent vector has \(\ell_1\) norm at most \(T=O_c(JhX)\). Indeed \(Q_i\) is \(X\)-rough, and \(\log Q_i=O(X\log X)\). Thus
\[
 (J+1)^h\le\binom{\lfloor T\rfloor+d}{d}
     \le \left(\frac{e(T+d)}{d}\right)^d.
\]
If \(d<h\), writing \(x=d/h\) gives the bound
\[
 \log(J+1)\le x(\log J+\log X+O_c(1))+x\log(1/x).
\]
This also holds with the stated lower-rank conclusions if \(d=h\), trivially.

Two useful consequences follow:
- If \(h\asymp X\), necessarily (after taking a fixed positive fraction satisfying \(A\delta<1\))
  \[
                 d\ge(1-o(1))\,\frac{h\log_3 X}{\log X}.
  \]
  The earlier unconditional arbitrary-long-block entropy yields \(d\gg h/\log X\); the extra growing factor comes from the full factorial congruence and (3).
- If \(h=X^{\beta+o(1)}\), \(0<\beta<1\), then
  \[
                 d\ge\left(\frac{1-\beta}{2-\beta}-o(1)\right)h.
  \]
  Here the selected rows can be dispersed over the entire dyad rather than restricted to a consecutive interval of length \(X^\beta\).

The number of residual primes is at least this rank, but the rank assertion is stronger than the corresponding support count. These bounds rule out low-rank cofactor inventories of certain hypothetical moderate-height square covers. They do not establish that such a cover is impossible or that any fixed shift has infinitely many entirely squarefree terms.


## 3. Uniform short relations at every actual owner height, with repeated labels allowed

There is a complementary restriction with no distinct-prime assumption and no polynomial height cutoff. For a fixed signed \(c\), every nontrivial relation among chosen actual exterior repeated-prime-power cofactors in \(X\le n_i\le 2X\) has
\[
                         \sum |a_i|\gg_c\log\log X.              \tag{6}
\]
This version allows an arbitrary number of selected distinct rows, arbitrary depths \(e_i\ge2\), and the same exterior prime at several rows.

First consider a relation among the *full* normalized shifted values, \(\prod_i S_i^{a_i}=1\). Set \(T=\sum|a_i|\), \(V=\prod_i M_i^{a_i}\), and \(E=\sum_i a_i\log(1+s/M_i)\). For \(T=o(\log\log X)\), the earliest active row dominates: its term has absolute size at least \((1-o(1))/M_*\) while all later terms contribute \(O(T/(XM_*))\). Thus \(E\ne0\), but \(|E|\ll T/M_0\). The relation would give \(V=\exp(-E)\ne1\). In lowest terms \(U/W=V\), its height satisfies
\[
 L=\log\max(U,W,|U-W|)\le (2+o(1))T L_0+O(1),
 \qquad |U-W|\ll (T/M_0)e^L.
\]
All primes in \(UW\) are at most \(2X\). The logarithmic radical deficit of the primitive triple \((U,W,|U-W|)\) is therefore at least
\[
 L_0-\log T-\vartheta(2X)-O(1)=(1-o(1))L_0.
\]
Also \(L\ge L_0-\log T-O(1)\). The effective bound (3) forces \(L\gg L_0\log\log X\), contradiction. The same calculation, with a small enough fixed implied constant, shows \(T\gg_c\log\log X\) for every full-value relation.

Now suppose \(\prod_i Q_i^{a_i}=1\) for \(T=o(\log\log X)\). The actual repeated-factor deficit theorem in the [checked abc note](factorial-radical-deficit-checked-abc.md), equation (5), gives \(e_i\log p_i=O_c(L_0/\log\log X)\) uniformly over every chosen depth and height (use \(e_i\le2(e_i-1)\)). Consequently \(P=\prod p_i^{e_i a_i}\) has height \(o(L_0)\), whereas \(P\equiv s^{\sum a_i}\pmod{M_0}\). A rational of height \(o(L_0)\) with denominator coprime to \(M_0\) cannot differ from this sign: its nonzero numerator difference would be divisible by \(M_0\). Hence \(P=s^{\sum a_i}=1\). This would be a relation among the full \(S_i\), already excluded. The small-fixed-constant version of the same argument proves (6).

The argument also allows a rational product \(R=\prod Q_i^{a_i}\) with \(h(R)=o(L_0)\) when \(T=o(\log\log X)\): apply the congruence to \(PR\), then the full-value contradiction. In particular no such nontrivial product can have subfactorial logarithmic height. This last restriction retains arbitrary gaps and all actual owner heights, but its coefficient budget is much smaller than (4) in the polynomial-height distinct-prime setting.

An independent AI audit confirmed Sections 1–2. The effective abc input is precisely the one specified there; no new proof of that input is asserted.


## 4. Logarithmic rank gain even with repeated assigned primes

The distinct-prime hypothesis in the dense moderate-height rank bound can be removed. We combine the height method of the [previous weighted-product theorem](factorial-cofactor-weighted-product-height.md) with the same effective radical deficit.

Suppose a collection of distinct rows in \([X,2X]\) has fixed maximum chosen depth \(e\) and \(p_i\le(2X)^A\); assigned primes may repeat. Restrict the collection to a small fixed fraction \(h\le\delta X\), \(A\delta<1\), and require gaps at least two (one of the two parities suffices). More generally assume (1), counting distinct assigned primes only. For a nonzero integer coefficient vector \(a\), discard leading inactive indices so that \(F_* = M_*\) at the earliest active row. Write \(b_j=\sum_{i\ge j}a_i\) and
\[
 \mathcal W(a)=\sum_i e_i|a_i|\log p_i+
    \sum_{j\ge1}|b_j|\log(M_j/M_{j-1}).
\]
Let \(T=\sum |a_i|=o(X^2)\). With gap at least two, the earliest active term in
\(E=\sum_i a_i\log(1+s/M_i)\) has magnitude \((1-o(1))/F_*\) or greater, while all later terms contribute \(O(T/(X^2F_*))\). Thus \(E\ne0\), and \(|E|\ll T/M_0\).

If \(R=\prod Q_i^{a_i}=1\), then the rational \(U=\exp E=P/V\ne1\), where \(P=\prod p_i^{e_i a_i}\), \(V=\prod M_i^{a_i}\). Its numerator and denominator use only primes through \(2X\) and the assigned primes. Its numerator difference has magnitude at most \(O(T/M_0)\exp h(U)\). Consequently the logarithmic deficit in its primitive abc triple is at least
\[
 L_0-\log T-\vartheta(2X)-\sum_{p\ {\rm assigned}}\log p-O(1)
 \ge(\eta-o(1))L_0.
\]
As before, (3) gives \(h(U)\ge(\eta/(12\log2)-o(1))L_0\log\log X\).
On the other hand telescoping yields
\[
 h(U)\le |b_0|\log F_*+\mathcal W(a).
\]
The real identity \(\log(V/P)=-E\) implies
\(|b_0|\log F_*\le\mathcal W(a)+|E|\). We obtain
\[
 \boxed{\displaystyle
 \mathcal W(a)\ge
       \left(\frac{\eta}{24\log2}-o(1)\right)L_0\log\log X,
              \qquad T=o(X^2).}                              \tag{7}
\]
The corresponding earlier elementary estimate had right side on the scale \(L_0\). Distinctness of the assigned primes is *not* needed for (7); nontriviality of \(U\) follows from earliest-active dominance, not from unique factorization of the owner product. A useful variant for a rational product \(R\) of height \(o(L_0)\) follows by adding \(2h(R)\) to the radical budget and replacing the left side by \(h(R)+\mathcal W(a)\). Here \(U=RP/V\), still equal to \(\exp E\).

For a dense bounded-height block choose \(h\asymp X\) after the gap and radical-budget restriction, and independently let each suffix coordinate \(b_j\) range from \(0\) to \(J=\lfloor c_1\log\log X\rfloor\), with \(c_1>0\) sufficiently small and \(b_h=0\). For the difference of two choices, the total absolute coefficient sum is \(O(X\log\log X)=o(X^2)\) and
\[
 \mathcal W(a)
 \le J\log(M_{\rm last}/M_{\rm first})
       +2Je\sum_i\log p_i
 \ll_{A,e}J X\log X.
\]
By (7) these boxes give \((J+1)^h\) distinct cofactor products. The exponent-vector count of Section 2 also holds for signed products, using \(2^d\binom{T'+d}{d}\) with \(T'=O(JhX)\) in the injective rank projection. Thus their rank is at least
\[
                 (1-o(1))h\,\frac{\log_3 X}{\log X}.
\]
This dense-block improvement now applies without any restriction on repetitions of the actual assigned owner primes. It remains a structural necessary condition, not a contradiction to the existence of a dense cover.
