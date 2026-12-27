# Cross-owner minor divisibility and shared recurrences for actual shifted-power cofactor words

AI-assisted partial result, 27 December 2026. The argument compares actual quotient words even from different exponent rows, different bounded shifts and different positions. It is deterministic and unconditional. It gives an arithmetic lower bound on rank and on the dimension of a common linear-recurrence model; it is not a proof that unrestricted private square owners cannot appear.

Fix an integer base \(b\ge2\), a finite integer digit alphabet \(\mathcal A\), and put \(A=\max(1,\max_{\alpha\in\mathcal A}|\alpha|)\). Let \(i\) run through a finite list of actual divisibilities
\[
 H_i=\frac{b^{n_i}+c_i}{D_i}\in\mathbb Z,\qquad
 D_i>1,\quad (D_i,b)=1,\quad 0<|c_i|\le C,
\]
where \(C\ge1\). Each quotient is assumed represented in a padded length-\(n_i\) base-\(b\) digit word over \(\mathcal A\), possibly signed and noncanonical. Such a representation is automatic with canonical digits for positive sufficiently large shifted powers and \(D_i>|c_i|\). All matrices below are integer matrices, and ranks are over \(\mathbb Q\). No order, ordinary-prime or square-root splitting assumption is needed.

## 1. Suffix vectors, exact denominator excess and all nonzero basis minors

Take \(m\le\min_i n_i\). For each \(i\), take the last \(m\) digits, in the same decreasing-significance order for all words, as a row vector \(w_i\). Let the matrix of these row vectors have rank \(r\), and set
\[
 D_{\max}=\max_i D_i,\qquad
 E_i=\frac{D_i}{(D_i,c_i)},\qquad
 L=\operatorname{lcm}_i E_i .
\]
Assume \(r\ge1\), and the explicit strict height condition
\[
        (r+1)C(A\sqrt r)^r D_{\max}^{\,r}<b^m.               \tag{1}
\]
For **every** set \(B\) of \(r\) independent rows and every nonzero \(r\times r\) minor \(\Delta\) on those rows, put \(L_B=\operatorname{lcm}_{i\in B}E_i\). Then
\[
              \boxed{\qquad L/L_B\mid\Delta,\qquad
              \log (L/L_B)\le r\log A+\tfrac r2\log r. \qquad} \tag{2}
\]
In fact the height bound (1) may be replaced separately for each outside row by \((r+1)C(A\sqrt r)^r\) times the largest \(r\)-fold denominator product from the \(r+1\) indices \(B\cup\{i\}\). If \(r=0\), nonzero shifts and \(C<b^m\) already exclude the situation because a zero suffix would force \(b^m\mid c_i\).

For proof, fix those \(B\) and columns. For every outside row \(i\), Cramer's rule gives the exact whole-vector equality
\[
          \Delta w_i=\sum_{k\in B}\Delta_{ik} w_k,             \tag{3}
\]
where each integer coefficient is a corresponding replacement-row minor, up to the fixed sign convention. The absolute value of each of \(\Delta,\Delta_{ik}\) is at most \((A\sqrt r)^r\) by Hadamard. Evaluation of an \(m\)-digit suffix at \(b\) gives the original quotient \(H_i\bmod b^m\), even for signed digits, since the discarded more significant digits have powers at least \(b^m\). Multiplying (3) after evaluation by \(D_i\prod_{k\in B}D_k\), and using \(D_j H_j\equiv c_j\bmod b^m\), gives
\[
 b^m\mid \Delta c_i\prod_{k\in B}D_k
      -\sum_{k\in B}\Delta_{ik} c_k D_i
                            \prod_{\ell\in B\setminus\{k\}}D_\ell.
\]
Each of the \(r+1\) terms is bounded by \(C(A\sqrt r)^r D_{\max}^{r}\), so (1) forces this integer to be exactly zero. Therefore
\[
               \Delta c_i/D_i
                       =\sum_{k\in B}\Delta_{ik} c_k/D_k.       \tag{4}
\]
The denominator on the right divides \(L_B\), so \(E_i\mid\Delta L_B\). This holds for every outside index, and holds trivially for the basis indices. Hence \(L\mid\Delta L_B\), equivalent to \(L/L_B\mid\Delta\), proving (2). Notice the denominator product in the strict height check only involves one outside row and the chosen basis: **the total number of owners does not enter (1)**. The divisibility conclusion, however, is simultaneous for all of them.

In particular when \(D_i=p_i^{e_i}\) for pairwise distinct primes \(p_i\) coprime to their corresponding \(c_i\), each \(E_i=D_i\), and
\[
         \sum_{i\notin B}e_i\log p_i
                   \le r\log A+\tfrac r2\log r.               \tag{5}
\]
Thus the product of the actual outside owner powers divides **every** nonzero column minor of the chosen basis word family. This is a lower bound on the dimension of any common rational linear subspace containing those exact words, with all coefficients and subspace choices allowed to depend on the actual owners.

## 2. Arbitrary local words, arbitrary offsets and different actual exponent rows

The same conclusion as (2) holds for arbitrary \(m\)-digit contiguous words, at separate positions within the different actual quotient strings, with \(E_i=D_i\), if the height condition is
\[
 (r+1)C_1(A\sqrt r)^r D_{\max}^{\,r+1}<b^m,\qquad
                    C_1=A/(b-1)+C+1.                        \tag{6}
\]
Again \(r\ge1\); for \(r=0\) the corresponding individual separation check \(C_1 D_{\max}<b^m\) excludes identically zero words. This version does not require \(c_i\) coprime to its owner.

Indeed let the block start at its position \(j_i\), counting the leading padded position as 0. Let \(S_i\) be the integer encoded by the first \(j_i\) digits, and \(U_i=b^{j_i}-D_iS_i\). The exact remaining fractional tail is
\[
 \sum_{\ell=j_i}^{n_i-1}d_{i,\ell}b^{-(\ell-j_i+1)}
              =U_i/D_i +c_i/(D_i b^{n_i-j_i}),
        \qquad (U_i,D_i)=1.                                 \tag{7}
\]
The normalized \(m\)-digit word value \(V_i=\sum_{\ell=0}^{m-1}w_{i,\ell}b^{-\ell-1}\) therefore satisfies
\[
               |V_i-U_i/D_i|
                   \le (A/(b-1)+C/D_i)b^{-m}
                   < C_1 b^{-m},                             \tag{8}
\]
because \(n_i-j_i\ge m\); the omitted coefficient tails are bounded by a geometric series even for signed digits. Evaluate the same exact Cramer equality (3) at these normalization weights. Its left minus right is identically zero in the \(V\)-values, so replacing each by \(U_i/D_i\) changes the resulting rational number by less than \((r+1)C_1(A\sqrt r)^r b^{-m}\). If this rational expression were nonzero, its absolute value would be at least \(1/(D_i\prod_{k\in B}D_k)\ge D_{\max}^{-(r+1)}\). Condition (6) forbids that. Hence
\[
                 \Delta U_i/D_i
                       =\sum_{k\in B}\Delta_{ik}U_k/D_k.
\]
All these fractions are reduced with denominators exactly \(D_i\). Thus \(D_i\mid\Delta L_B\) for the lcm of the basis denominators, yielding (2) with the new definition \(E_i=D_i\). When \(r=0\), \(V_i=0\) and the same separation bound on the nonzero reduced rational \(U_i/D_i\) gives impossibility, since \(D_i>1\) and \((U_i,D_i)=1\).

This arbitrary-block result treats each prime at its true local word and true row, not an ensemble of independent digit samples.

## 3. Direct consequences for private ordinary-owner rows and adaptive subspaces

Suppose now \(n_i\in[X,2X]\), \(b=2,c_i=3\), and each chosen owner is an odd ordinary square prime \(p_i>X\) (ordinary means \(v_{p_i}(2^{\operatorname{ord}_{p_i}2}-1)=1\)). If one owner is selected at each distinct hit row, the primes are automatically distinct: each has a unique true square-hit class modulo \(p_i\operatorname{ord}_{p_i}2>X\). Thus the assumption of distinct primes in (5) is automatic on this actual private-owner row interval.

More generally, suppose a collection of pairwise distinct prime-power owners has \(p_i\ge P_-\), \(e_i\ge e_-\ge1\), and \(D_i\le D_+\), and take any fixed alphabet with constant \(A\). At any common suffix length or arbitrary local word length \(m\), if the respective height condition holds, the total number \(K\) of selected owners satisfies
\[
           K\le r+
          \frac{r\log A+\tfrac r2\log r}{e_-\log P_-}.          \tag{9}
\]
This follows by bounding each of the \(K-r\) outside-owner logarithmic weights in (5). It also holds if merely the corresponding words lie in any adaptive \(r\)-dimensional rational subspace, by taking their true rank (using the monotonicity of the bounds); no subspace is assumed chosen before the owners.

For a particularly concrete private-owner regime, fix \(B>1\), \(0<\nu\le1\), and restrict \(X<p_i\le X^B\) at square depth \(e_i=2\), with binary words of length \(X^\nu\ll m\le X\). For every fixed \(0<\delta<1\), set
\[
 R=\left\lfloor
       \frac{(1-\delta)m\log 2}{(2B+\tfrac12)\log X}
     \right\rfloor.
\]
For large \(X\), all ranks \(1\le r\le R\) satisfy (1) or (6), respectively, since \(D_{\max}\le X^{2B}\), \(\log r\le\log X\), and the additive \(O(\log r+\log D_{\max})\) error is \(o(m)\). Consequently either the selected words have rank \(r>R\), or their \(K\) distinct actual high owners satisfy \(K\le(5/4)r\), by (9) with \(A=1\), \(\log P_-\ge\log X\). Equivalently, every such set of hit rows/owners satisfies
\[
                         r\ge\min\{R+1,\ \lceil4K/5\rceil\}.    \tag{10}
\]
The word positions may be different for each owner. In particular a cover of a positive fraction of an \(X\)-row interval by these private ordinary owners requires rank \(\gg_{B,\nu}m/\log X\) in **every** such choice of actual word vectors, including the longest common suffix. When \(\log P_-\gg\log r\), the multiplicative factor in (9) improves to \(1+o(1)\) whenever the height condition holds. This is an arithmetic rank-spread restriction on any such cover, not a proof that the required rank is unavailable.

## 4. A common recurrence across different owners must supply the combined cyclotomic degree

There is also a stronger obstruction specific to a shared recurrence model. Stack vertically any number of \(M\times N\) local Hankel matrices of the respective actual words, with each matrix entirely contained in its particular padded quotient. Let \(r\) be the column rank of the stacked matrix. The matrices may use different positions, exponent rows, bounded shifts and true denominators. Let \(L=\operatorname{lcm}_i D_i\), and let \(\mathcal K_b^*(L)\) be the exact odd-prime cyclotomic valuation-capacity minimum from [the local Hankel-rank theorem](shifted-power-actual-cofactor-hankel-rank.md), §2.1. For clarity, it is the minimum of \(\sum_{k\in I}\varphi(k)\) over finite index sets \(I\) satisfying \(\sum_{k\in I}v_p(\Phi_k(b))\ge v_p(L)\) for every odd \(p\mid L\).

Assume \(|\mathcal A|=q\ge2\); set \(\epsilon=\mathbf1_{\{0\in\mathcal A\}}\). Define \(t_0\) as the largest nonnegative integer satisfying
\[
 \begin{split}
 M+t_0&\ge \binom{t_0+q}{q}-\epsilon
                         &&\text{if }t_0\ge1,\\
 C_2 D_{\max}(1+1/b)^{t_0}&<b^M,\qquad
                   C_2=2A/(b-1)+C+1 .
 \end{split}                                                  \tag{11}
\]
When even \(t_0=0\) fails, make no claim. Otherwise,
\[
               \boxed{\quad r\ge
                 \min\{N,t_0+1,\mathcal K_b^*(L)\}.\quad}       \tag{12}
\]
The individual denominator height bound in (11) is on \(D_{\max}\), **not on \(L\)**, even though the combined degree bound is for \(L\).

To prove (12), suppose \(r<N,r\le t_0,r<\mathcal K_b^*(L)\). In the stacked matrix take a nontrivial dependence among the first \(r+1\) columns; let \(t\le r\) be the last index with nonzero coefficient. That common relation holds on all \(M\) rows of each separate Hankel block. If \(t=0\), each block has \(M\) initial zero digits and (11) makes the rational-tail separation impossible as in §2. Otherwise it gives one and the same normalized homogeneous order-\(t\) recurrence extending each block's own first \(t\) digits. Its first \(M+t\) terms agree with the respective actual word. The symmetric-power Cayley–Hamilton argument of the local Hankel note, §1, and the first inequality of (11) then force each extension to stay in \(\mathcal A\) forever and become eventually periodic. Each extension has rational value given by its generating function evaluated at \(1/b\) and divided by \(b\); the general recurrence denominator bound from that note, §2, bounds its reduced rational denominator by \((b+1)^t\), including transients. The individual actual tail approximation (7) and matching \(M+t\) digits give a difference from \(U_i/D_i\) of less than \(C_2 b^{-(M+t)}\). The second inequality in (11), valid also for \(t\le t_0\), forces exact equality by rational separation. In particular each extension's represented rational denominator is exactly its actual \(D_i\).

Write \(B_0(z)\) for the one reversed recurrence denominator normalized at zero, \(\deg B_0\le t\). Every reduced generating function denominator \(Q_i(z)\) divides \(B_0(z)\) over \(\mathbb Q[z]\) and also divides \(1-z^{T_i}\) for some genuine eventual period; hence each \(Q_i\) is a squarefree cyclotomic product with integer coefficients. Their monic lcm \(Q(z)\), up to normalization at zero, is likewise a squarefree cyclotomic product, and divides \(B_0\), so \(\deg Q\le t\). All odd-prime denominator valuations of \(D_i\) must be supplied by the factors of \(Q_i\) after reciprocal evaluation at \(b\), since \((D_i,b)=1\); they therefore are supplied by \(Q\). Taking maximum valuations over the streams, \(Q\) satisfies the exact finite valuation constraints for \(L=\operatorname{lcm}_i D_i\). This gives \(t\ge\deg Q\ge\mathcal K_b^*(L)\), contradicting the assumption. Thus (12) follows.

For binary ordinary square owners, the combined-cost lower bound includes \(\sum_i (p_i-1)\varphi(\operatorname{ord}_{p_i}2)\) when their primes are distinct, from the disjoint lifting-index estimate of the local Hankel note. Thus a common low-order model cannot use a single inexpensive generating denominator to explain all the different actual reciprocal tails, even when their rows and shifts differ. This is stronger than checking separate individual recurrence denominators, while the finite match threshold in (11) still caps the deterministic local rank conclusion at the square-root scale. It neither assumes nor proves that arbitrary actual quotient blocks admit low-rank or common-recurrence representations. The unrestricted fixed-shift squarefree-infinitude problem remains open.

### Exact finite checks on genuine multiple-owner rows

For a nontrivial rank-one check with noncanonical bounded digits, use the actual exponent rows \(437,857,1277\), at all of which \(1225=5^2 7^2\) divides \(2^n+3\). For denominators \(25,49,1225\), one at each of the three rows respectively, take the usual padded binary expansion of \((2^n+3)/1225\) and scale each digit by \(1225/D_i\). This is an exact representation of the corresponding actual quotient by the alphabet \(\{0,1,25,49\}\); it is not claiming these are canonical binary digits. The three length-64 suffix vectors have rank one, as do the three length-64 words beginning at padded position 20. Checking every nonzero basis minor gave 78 suffix and 108 local minors, all divisible by the required denominator excess \(1225/D_i\). Both strict height conditions hold. This directly checks the nontrivial divisibility assertion while comparing different actual exponent rows.

For the common-recurrence result, at the genuine row \(n=857\) use denominators \(25,49\) with canonical binary digits. The stacked \(300\times26\) local Hankel matrices from each word, both beginning at position 10, give a stacked column rank of 26 by elimination over \(\mathbb F_{65521}\), against the compulsory lower bound 24. At the genuine row \(n=2453\) use denominators \(49,121\) and stacked \(1800\times60\) matrices, again at position 10; modular column rank is 60 against the required 58. Here the combined capacity is larger than either individual bound, and all block, divisibility and height conditions hold. Rank over that prime field is a rigorous lower bound for rational rank. These explicit examples are checks, not inputs to the proofs.
