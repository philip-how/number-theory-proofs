# Distinct large prime divisors in blocks of shifted powers

*AI-assisted proof note. This is an unconditional first-power prime-divisor result, not a squarefree-value theorem.*

Fix an integer \(a\ge2\) and distinct nonzero integers \(c_1,\ldots,c_r\), each coprime to \(a\). Write \(B_{n,i}=a^n+c_i\), and denote the largest prime factor by \(P^+\). The main point is a **near-full matching of labels to distinct primes**, simultaneously across a fixed menu, on blocks of length on the order of \(N/\sqrt{\log N}\). For each fixed \(0<\varepsilon<1/2\),
\[
 \#\{n\le X:\min_i P^+(a^n+c_i)\le n(\log n)^{1/2-\varepsilon}\}
          \ll_{a,\mathbf c,\varepsilon} X(\log X)^{-2\varepsilon/3},
\]
with finitely many small or nonpositive terms omitted. This applies in particular to \(2^n+3\) and arbitrary finite menus of fixed odd shifts. [Stewart's theorem for general nondegenerate binary recurrences](https://arxiv.org/abs/2206.01275), Theorem 2, already supplies a stronger density-one lower bound on the largest prime of an individual term, including these shifted powers. The additional feature here is distinct-prime matching across the whole block. For divisibility sequences such as \(a^n-1\), much stronger largest-prime bounds use their cyclotomic structure; for example [Jaswal's almost-all result](https://arxiv.org/abs/2612.21348). The proof here does not rely on a divisibility sequence. The valuation-counting step is related to [Convariance's factorial matching](https://hexagonmath.org/pdf/2612.01395v1); the high-order polynomial step below is different.

## 1. Extract many exact moments

Fix a prime \(\ell\mid a\). Let \(N\le n\le N+H\), and consider
\[
     R_{n,i}=1+c_i a^{-n} .
\]
Suppose \(\prod R_{n,i}^{e_{n,i}}=1\), where \(|e_{n,i}|\le 2N^K\), \(K\ge1\), and all exponents are integers. For a fixed \(\mathbf c\), assume \(K\log N=o(N)\). Let \(q\) be at most \(C_1\sqrt{K\log N}\), where \(C_1\) is a fixed constant to be chosen below, and \(qH\le N/2\). Then for every \(1\le k\le q\),
\[
          M_k=\sum_{n,i}e_{n,i}c_i^k a^{-kn}=0.
\]
Indeed take real logarithms (all \(R_{n,i}\) are positive for large \(N\)). If moments at orders \(1,\ldots,k-1\) vanish, the remaining absolutely convergent series gives
\[
 |M_k|\ll_{\mathbf c} r(H+1)N^K(Ca^{-N})^{k+1}
\]
with \(C=\max(1,|c_1|,\ldots,|c_r|)\); absorb the factors \(k/j\le1\) for \(j>k\). But \(a^{k(N+H)}M_k\) is an integer, with absolute value at most
\[
 O_{\mathbf c}\big((H+1)N^K C^{k+1} a^{-N+kH}\big)<1.
\]
This proves the induction.

## 2. A polynomial that reads the highest active row

Let \(m\) be the greatest row with some exponent nonzero, choose such a shift \(i\), and put \(J=\lfloor q/r\rfloor-1\). For
\[
 F_i(y)=y\prod_{j\ne i}(y-c_j)\prod_{l=1}^J\prod_{j=1}^r(y-a^l c_j)
\]
the constant term is zero and \(\deg F_i=r(J+1)\le q\). Thus the moment equalities, multiplied by \(a^{km}\), imply
\[
             \sum_{n,j} e_{n,j} F_i(c_j a^{m-n})=0.
\]
At row \(m\) only the label \(i\) survives; \(F_i(c_i)\ne0\). Its \(\ell\)-adic valuation is the fixed value \(v_\ell(\prod_{j\ne i}(c_i-c_j))\), since the other factors evaluated at \(c_i\) are \(\ell\)-adic units. The next \(J\) rows vanish. For \(m-n=d>J\), the factors \(c_j a^d-a^l c_{j'}\) have valuation at least \(l v_\ell(a)\), giving divisibility of every deeper term by \(\ell^{r v_\ell(a)J(J+1)/2}\). Consequently
\[
 v_\ell(e_{m,i})\ge \tfrac12 r v_\ell(a)J(J+1)-
                     v_\ell\!\left(\prod_{j\ne i}(c_i-c_j)\right).
\]
Choosing \(q=\lceil C_1\sqrt{K\log N}\rceil\) with \(C_1=C_1(a,r)\) sufficiently large (and adjusting the immaterial upper constant in Section 1) makes the right side exceed \(\log_\ell(2N^K)\). This contradicts the nonzero exponent. Thus the products with exponent vectors in \([0,\lfloor N^K\rfloor]\) are all distinct.

## 3. Distinct prime matching and the threshold

Take \(H=\lfloor N/(3q)\rfloor\). For any subset \(S\) of \(s\) labels in the block, let \(d\) count the distinct primes \(p>Z\) dividing at least one of the \(B_{n,i}\) in \(S\). We may suppose \(d<s\). Consider the prime valuations of the distinct normalized products supported on \(S\). At primes at most \(Z\), the number of possible vectors has logarithm \(O_{a,\mathbf c}((K+2)\pi(Z)\log N)\): each coordinate is an integer of size \(O(N^{K+2})\), including primes dividing \(a\). At primes \(p>Z\ge N^{1/2}\), write \(V_p=\sum_{(n,i)\in S}v_p(B_{n,i})\). The total \(\sum_{p>Z}V_p\ll_{a,\mathbf c}sN/\log Z\) follows by bounding the product of the \(B_{n,i}\). Concavity gives
\[
 \sum_{p>Z}\log(1+N^K V_p)
       \le (K+1)d\log N+d\log(O_{a,\mathbf c}(s/d))
       \le (K+1)d\log N+O_{a,\mathbf c}(s).
\]
When \(d=0\) the bound is read as zero. Comparing with the \(sK\log N\) lower bound on the log of the number of distinct products gives
\[
  s-d\ll_{a,\mathbf c}\frac{s}{K}+\pi(Z)+\frac{s}{K\log N}.
\]
The maximum of this uniform deficit over subsets \(S\) is the deficiency in Hall's theorem. Thus one can assign distinct primes greater than \(Z\) to all but \(O_{a,\mathbf c}(H/K+\pi(Z))\) labels of the whole block. With arbitrary large fixed \(K\), the assignable proportion tends to one in the usual quantified sense whenever \(Z=o(N\sqrt{\log N})\) and \(H\asymp_{a,r,K}N/\sqrt{\log N}\).

For the displayed density estimate take \(K=(\log N)^{2\varepsilon/3}\) and \(Z=3N(\log N)^{1/2-\varepsilon}\). Then \(H\asymp_{a,r}N(\log N)^{-1/2-\varepsilon/3}\) and \(\pi(Z)\ll H(\log N)^{-2\varepsilon/3}\). For any \(n\) in the block and large \(N\) the target \(n(\log n)^{1/2-\varepsilon}\) is less than \(Z\). Partition the integers from a sufficiently large starting value into consecutive blocks, letting the parameters use each next starting value; within a dyadic range they are comparable and partial boundary blocks can instead be handled by intersecting the corresponding whole block. Summing the block deficits gives the claimed estimate, since \(\sum_{n\le X}(\log n)^{-2\varepsilon/3}\ll X(\log X)^{-2\varepsilon/3}\). A bad row for at least one shift contributes an unmatched label, so this is simultaneous in the fixed menu.

The assigned primes may occur with any positive valuation. In particular this does not exclude an isolated prime square, and no squarefree-infinitude conclusion follows.
