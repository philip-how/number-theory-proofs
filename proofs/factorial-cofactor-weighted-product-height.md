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
