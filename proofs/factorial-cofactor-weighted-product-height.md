# Global weighted product-height separation for actual shifted-factorial cofactors

AI-assisted proof note, 22 December 2026. This is an unconditional restriction on exact products of actual cofactors in arbitrary long blocks, not a fixed-shift squarefree-infinitude theorem.

Fix a nonzero signed squarefree integer \(c\), with \(\sigma=\operatorname{sgn}(c)\). For a finite collection of actual rows \(n_0<\dots<n_{K-1}\), sufficiently large depending on \(c\), put
\[
 F_i=n_i!/|c|,\qquad S_i=F_i+\sigma.
\]
Suppose at each selected row there is an actual exterior prime-power divisor \(p_i^{e_i}\mid S_i\), where \(p_i>n_i\) and \(e_i\ge2\). Set \(Q_i=S_i/p_i^{e_i}>0\). The same prime may occur at more than one row, and neither the prime sizes nor the length of the selection are capped.

For a positive rational number \(u=A/B\) in lowest terms use the logarithmic height \(h(u)=\log\max(A,B)\).

**Theorem.** For any nonzero vector \(a=(a_i)\) of integers, let \(n_*\) be the first active index (the first row with \(a_i\ne0\)); discard leading inactive rows and relabel so \(n_*=n_0\). Define \(b_j=\sum_{i\ge j}a_i\), \(b_K=0\), and the weighted budget
\[
 W(a)=\sum_i e_i|a_i|\log p_i+
               \sum_{j=1}^{K-1}|b_j|\log(F_j/F_{j-1}).
\]
Then for the actual product \(R(a)=\prod_i Q_i^{a_i}\),
\[
 \boxed{\displaystyle h(R(a))+W(a)\ge
                  \log F_0-\log n_0-O_c(1).}               \tag{1}
\]
The constant is uniform in the number of rows, the chosen exterior primes, their depths, and the coefficient vector. In particular a nonzero exact multiplicative relation among these cofactors cannot have budget below the right side.

## Proof

Telescoping gives the exact identity
\[
 \prod_i F_i^{a_i}=F_0^{b_0}
              \prod_{j=1}^{K-1}(F_j/F_{j-1})^{b_j},
 \qquad
 R(a)=\prod_i F_i^{a_i}p_i^{-e_i a_i}
                         \prod_i(1+\sigma/F_i)^{a_i}.       \tag{2}
\]
If \(W(a)\ge\log F_0\), (1) is immediate. Otherwise \(p_i>n_0\), \(e_i\ge2\) and \(F_0\le n_0!\) imply
\[
                  \sum_i |a_i|
            \le \frac{W(a)}{2\log(n_0+1)}< n_0/2.
\]
Let \(E=\sum_i a_i\log(1+\sigma/F_i)\). Its first active term has absolute value at least \((1-O(1/F_0))/F_0\). Every later factor satisfies \(F_i\ge(n_0+1)F_0\), so their combined contribution has absolute value at most
\[
       \frac{(1+O(1/F_0))\sum_{i>0}|a_i|}{(n_0+1)F_0}
                  \le \frac{1/2+o(1)}{F_0}.
\]
Consequently \(E\ne0\), uniformly, while \(|E|=O(n_0/F_0)\).

If \(b_0\ne0\), (2) gives
\[
 h(R(a))\ge|\log R(a)|\ge |b_0|\log F_0-W(a)-|E|,
\]
which implies (1). If \(b_0=0\), the exact positive rational \(U=\exp(E)\) satisfies \(U\ne1\) and \(|U-1|=O(n_0/F_0)\). By (2) its height is at most \(h(R(a))+W(a)\), using subadditivity of rational heights and the positive integral factorial ratios. A rational \(U\ne1\) has \(|U-1|\ge \exp(-h(U))\). Combining the two bounds proves (1).

## Coefficient boxes

For a fixed selection define \(w_0=e_0\log p_0\) and, for \(j\ge1\),
\[
 w_j=\log(F_j/F_{j-1})+e_{j-1}\log p_{j-1}+e_j\log p_j.
\]
Independently vary each integer \(b_j\) through \(0,\dots,B_j\), taking \(b_K=0\) and \(a_i=b_i-b_{i+1}\). For any difference vector between two choices the weighted budget is at most \(\sum B_jw_j\), including after rebasing to its first active row (earlier gap terms are simply dropped). If
\[
         \sum B_j w_j\le \log F_0-\log n_0-C_c
\]
with a sufficiently large fixed constant and strict margin, then all \(\prod_j(B_j+1)\) products are distinct. Indeed equality of two gives \(R(a)=1\) for a nonzero difference vector, contradicting (1); the first active row only increases the lower bound for large indices. More strongly their pairwise ratios have height at least \(\log F_0-\log n_0-\sum B_j w_j-O_c(1)\).

This applies with variable actual prime heights, gaps and depths, and arbitrary signed integer exponents of the cofactors. It uses no conjectural input, no averaging over translated factorials, and no independent-residue assumption. It proves that suitably low-budget relations or rationally small products cannot occur even after removing an actual squared-prime owner at each row. It does not imply one row lacks an owner: unrelated large cofactors are fully compatible with (1). In particular the fixed positive translate cases of Erdős #1102 remain open.


## Support entropy in long blocks

Suppose \(n\le n_i<n+L\), \(L\le n\), and \(K\ge\rho L\) actual chosen rows, with fixed maximum depths \(e_i\le e\) and \(p_i\le n^A\). For \(L=n^{\beta+o(1)}\), \(0<\beta<1\), take every \(B_j=B=\lfloor n^{1-\beta-\eta}\rfloor\), where \(0<\eta<1-\beta\) is fixed. The box budget is
\[
        D\le BL\log(2n)+2eABK\log n=o(\log F_0),
\]
so there are at least \((B+1)^K\) distinct rational products.

Let \(M\) be the number of distinct primes dividing at least one \(Q_i\). Since \(c\) is fixed squarefree, every prime at most \(n_i\) divides \(F_i\) for large enough \(n_i\); hence \(Q_i\) is \(n\)-rough, with \(\Omega(Q_i)=O_c(n)\). Every signed prime-exponent vector of a box product has \(\ell_1\) norm at most \(T=O_c(BKn)\). The number of such vectors over \(M\) primes is at most \(2^M\binom{T+M}{M}\). If \(M>K\) the following bound is automatic; otherwise taking logarithms and setting \(x=M/K\le1\) yields
\[
 \log(B+1)\le x\bigl(\log B+\log n+O_c(1)\bigr)
                   +x\log(1/x).
\]
As \(x\log(1/x)\) is bounded, letting \(\eta\) tend to zero gives
\[
                 M\ \ge\
        \left(\frac{1-\beta}{2-\beta}-o(1)\right)K.
\]
This is uniform over dense adaptive selections and their actual moderate-height owner assignments.

For \(L=n\) a sparse binary coefficient box still gives \(M\gg_{\rho,e,A} K/\log n\). At least half the gaps between chosen rows have length \(O_\rho(1)\); among these gap indices choose binary variables with at most \(\delta K\) ones, for a sufficiently small fixed \(\delta=\delta(\rho,e,A)>0\). Every pair of such patterns has difference budget \(O_{\rho,e,A}(\delta K\log n)<(1-\varepsilon)\log F_0\), so exponentially many patterns in \(K\) yield distinct products. Their signed exponent vectors have norm \(O(Kn)\), and the same counting argument proves the assertion.

These support bounds are weaker than some previously proved exact-once prime matchings in their own range of applicability. The primary new feature is the weighted height restriction itself: unlike an ordinary-prime matching on the full shifted factorials, it survives the removal of the selected square owner, and applies to arbitrarily long blocks and signed coefficient profiles without prime equidistribution or abc.


### The same lower bound holds for multiplicative rank

The preceding entropy argument actually bounds the \(\mathbb Q\)-rank \(r_0\) of the prime-valuation vectors of the chosen \(Q_i\), not just the number of primes in their union. Indeed, in the \(M\)-coordinate prime valuation space, choose \(r_0\) coordinate functionals whose restrictions to the span of these vectors are linearly independent. Restriction to these coordinates is injective on that span. Its signed integer vectors still have \(\ell_1\) norm at most \(T\). Thus the same upper count \(2^{r_0}\binom{T+r_0}{r_0}\) applies directly to all box products, and the proof with \(M\) replaced by \(r_0\) gives
\[
 r_0\ge\left(\frac{1-\beta}{2-\beta}-o(1)\right)K
 \quad (L=n^{\beta+o(1)},\ 0<\beta<1),
 \qquad
 r_0\gg_{\rho,e,A}K/\log n\quad(L=n).
\]
This rules out concentration of the actual cofactors in a low-rank multiplicative group even when the union of their prime supports is large. As above, it is a necessary property of hypothetical moderate-owner covers, not a contradiction.
