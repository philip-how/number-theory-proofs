# Degree loss and prime-product restrictions for reflected factorial parents

AI-assisted note, 22 December 2026. This concerns common owner primes at different parents in the [lower-side reflection graph](factorial-exterior-cover-variation.md#reflection-forest-for-a-hypothetical-lower-side-cover-of-odd-rows). It does not exclude a single squared child, or branches with different primes at just one parent.

For odd positive parents \(a<b\), write \(h=b-a\) and
\[
 P(T)=\prod_{j=1}^{h}(T+j),\qquad S=P(a)-1.
\]
If \(p>2b+1\) supplies a squared child at both parents for \(n!+1\), the two child rows are \(p-1-b<p-1-a\). The quotient of their factorials is \(P(a-p)\), since \(h\) is even. Both factorials are \(-1\bmod p^2\), so
\[
 S-pP'(a)\equiv0\pmod{p^2}.                         \tag{1}
\]
The same transfer implication (1) holds for any one fixed shift if its two reflected children are squared at \(p\) and \(p\) is coprime to the shift. The result does not use a distribution of Wilson quotients.

## A joint prime-product constraint

Let \(\mathcal P\) be any nonempty set of primes with this common-parent-pair property, and put \(M=\prod_{p\in\mathcal P}p\), \(s_1=\sum_{p\in\mathcal P}1/p\). Then
\[
 M\ \le P'(a)-S s_1<P'(a)\le h b^{h-1}.             \tag{2}
\]
Indeed every \(p\) divides \(S\) and (1) gives \(S/p\equiv P'(a)\pmod p\); the other summands in \(S s_1\) are zero modulo \(p\). Hence \(M\) divides \(P'(a)-S s_1\). If \(k=|\mathcal P|\), then \((2b)^k<M\le S<b^h\), so \(k<h\). We have \(s_1<k/(2b)\), while \(P'(a)/P(a)=\sum_{j=1}^h1/(a+j)\ge h/b\). This makes the divisible difference strictly positive. In particular its divisibility is a simultaneous constraint, not just a separate upper bound on each prime.

A complementary inequality can be stronger for comparable primes and long parent gaps. Suppose \(b\le2a\), and write \(A/D=\sum_{j=a+1}^b1/j\) with \(D=\operatorname{lcm}(a+1,\ldots,b)\). Then
\[
 \frac{M}{s_1}<D S,\qquad
 D\mid \binom bh\operatorname{lcm}(1,\ldots,h).       \tag{3}
\]
For the inequality, \(0<A<D\); by \(P(a)\equiv1\bmod p\) and (1), \(D S s_1\equiv A\pmod M\). Since \(S/M\) and \(M s_1\) are positive integers, \(D S s_1-A>0\) and is at least \(M\). For the divisibility bound, for each prime \(\ell\), levels \(\ell^j\le h\) are covered by the lcm of \(1,\ldots,h\). Every level \(\ell^j>h\) that occurs among \(a+1,\ldots,b\) contributes at least one to \(v_\ell\binom bh\), by the factorial valuation formula (all its level contributions are nonnegative). This proves (3). In particular if \(h=b^{\theta+o(1)}\), then \(\log(D S)\le (2-\theta+o(1))h\log b\). For \(k\) common primes each at least \(Q\), (3) gives \((k+1)\log Q-\log k<\log(D S)\). Compare the independent bounds (2) and (3) rather than using either as a singleton estimate.

## A multiplicity-sensitive degree drop on the parent side

Fix an even lag \(h\), a prime \(p>2B+1\), and distinct positive odd parents \(x_1,\ldots,x_k\) with \(x_i+h\le B\). Assume both parents in each pair \((x_i,x_i+h)\) have a squared child with this **same** prime. Necessarily \(k\le h\) because \(P(T)-1\bmod p\) is monic of degree \(h\), with \(P(T)=\prod_{j=1}^{h}(T+j)\). Set \(d=k-1\), \(\ell=h-d\). Then
\[
 p<\ell\binom hd B^{\ell-1}.                         \tag{4}
\]
In particular \(k=h\) is impossible. For \(d\ge1\) one can divide the right side by
\[
 G'=\prod_{\ell_0\ \mathrm{prime}}
    \ell_0^{\sum_{v\ge1}
       (\lfloor(\ell-1)/\ell_0^{\,v}\rfloor-d-1)_+}.
 \tag{5}
\]

To see this, take divided differences at the starts. Their Vandermonde matrix is a unit modulo \(p\), so (1) implies \(p^2\mid U-pV\), where \(U=(P-1)[x_1,\ldots,x_k]\) and \(V=P'[x_1,\ldots,x_k]\) are ordinary integers. For \(k\ge2\), the product divided-difference formula writes \(U\) as a sum of \(\binom hd\) positive monomials of degree \(\ell\) in the factors \(x_i+j\). The derivative of this sum on shifting all nodes by the same amount is \(V\): the denominators of the divided differences depend only on node differences. Each monomial has logarithmic derivative at least \(\ell/B\) and derivative at most \(\ell B^{\ell-1}\). For \(k=1\) the subtraction of 1 only reduces \(U\), and the bounds still hold. Thus \(pV-U>0\). Divisibility by \(p^2\) now gives \(p<V\), proving (4).

For (5), a product-rule term of \(U\) has \(d+1\) contiguous runs of integer factors of total length \(\ell\), each run having the factorial of its length as a divisor. A term of \(V\) removes one factor from one such run, leaving at most \(d+2\) runs of total length \(\ell-1\). The sum of the \(\ell_0^v\)-level quotients of the run lengths is at least the floor of their sum divided by \(\ell_0^v\), minus the number of separators. This proves divisibility by \(G'\) termwise for both \(U\) and \(V\); the constant \(-1\) contributes nothing when \(d\ge1\). As \(p>B\), it is coprime to \(G'\), so \(pV-U\) is at least \(p^2G'\). This yields the stronger bound.

For fixed \(h\) and \(p\ge B^\theta\), (4) is the degree cap \(k\le h-\theta+o(1)\). The point is multiplicity on the **parent** scale rather than the generally much larger reflected child scale. Neither (2)–(5) restricts a pair of different primes whose only common parent is a single branching row.


## Rectangular common-owner sets and higher depth

The degree cap also bounds the product of a **common set** of primes across the \(k\) start pairs. Suppose every prime \(p_i>2B+1\) in a set of size \(j\) supplies both squared children at all the \(k\) starts. With \(M=\prod_i p_i\), the quantities \(U,V\) in the preceding argument satisfy \(M\mid U\) and
\[
 U\sum_i 1/p_i\equiv V\pmod M .
\]
In fact \(j<2\ell\): otherwise \(U\ge M>(2B)^{2\ell}\), contradicting \(U\le\binom{h}{\ell}B^\ell\le (eB^2/\ell)^\ell\). Consequently \(U\sum_i1/p_i<(\ell/B)U\le V\). So \(M<V\le \ell\binom hd B^{\ell-1}\); for \(d\ge1\), the same reasoning after division by \(G'\) gives
\[
 M<\ell\binom hd B^{\ell-1}/G'.
\]
This bounds a rectangle of simultaneous contacts in the start-by-prime matrix even when no individual prime is especially large.

There is also an exact degree loss at every depth \(r\ge2\). Under the same parent and lag conditions, suppose both reflected children at each start satisfy the depth-\(r\) congruence for one prime \(p>2B+1\). For \(r\le\ell\),
\[
 p\ \le\ \binom hd\binom{\ell}{r-1} B^{\ell-r+1};
 \tag{6}
\]
for \(d\ge1\) the right side can be divided by
\[
 G_r=\prod_{\ell_0\ {\rm prime}}\ell_0^{\sum_{v\ge1}
          (\lfloor(\ell-r+1)/\ell_0^{\,v}\rfloor-d-r+1)_+}.
\]
For \(r>\ell\) the full expansion gives instead the necessary inequality
\(p^{r-\ell}<\binom hd\) when \(d\ge1\) (and no such congruence for \(d=0\)). In particular (6) is a loss of \(r-1\) powers of the parent height, with no assumption \(p\gg rB\).

Here is a positivity device justifying truncation even when the coefficients are close in magnitude. For a term \(\prod_{i=1}^\ell(a_i+t)\) in the same divided-difference expansion, with every \(0<a_i<p\), truncate at \(t=-p\) through order \(r-1\). After factoring \((-1)^{r-1}p^\ell\), the remaining sum is the alternating elementary-symmetric tail on \(a_i/p\), starting at index \(u=\ell-r+1\ge1\). If \(K\) is the sum of independent Bernoulli variables of parameters \(a_i/p\), this tail is
\[
 \mathbb E\sum_{v=u}^{K}(-1)^{v-u}\binom Kv
   =\mathbb E\big[1_{K\ge u}\binom{K-1}{u-1}\big].
\]
It is strictly positive and at most \(\mathbb E\binom Ku\). Therefore every term has the same truncation sign, and magnitude at most \(p^{r-1}\binom{\ell}{r-1}B^{\ell-r+1}\). At \(d=0\) the extra \(-1\) cannot cancel it: the contribution of even one event with \(K=u\), multiplied by \(p^\ell\), is a product of the positive integers \(a_i\) and \(p-a_i\), larger than one. The \(+1\) in the absolute upper bound can be discarded when comparing to a multiple of \(p^r\). For \(d\ge1\) each coefficient up to order \(r-1\) retains at least \(\ell-r+1\) factors in at most \(d+r\) contiguous runs, so their factorial divisors give \(G_r\); it is coprime to \(p\). The full expansion when \(r>\ell\) has the common sign of a product of \(\ell\) strictly negative terms, and total magnitude strictly below \(\binom hd p^\ell\) (with the harmless subtraction for \(d=0\), still smaller than \(p^r\) and nonzero). This proves the bounds.


### Exact joint higher-depth product criterion

For the same rectangle of starts and primes, let
\[
 F(z)=(P_h(X-z)-1)[x_1,\ldots,x_k]
     =\sum_{i=0}^{L}(-z)^i U_i,\qquad
 R(z)=\prod_{j=1}^{J}(p_j-z),\qquad M=R(0).
\]
If all rectangles occur at depth \(r\), the first \(r\) formal Taylor coefficients \(q_0,\ldots,q_{r-1}\) of \(F(z)/R(z)\) are integers. In fact this is equivalent to \(p_j^r\mid F(p_j)\) at every indicated prime. To prove this, first \(M\mid F(0)\) since \(F(p_j)\equiv F(0)\pmod {p_j}\). Subtract \(q_0 R(z)\) and divide by \(z\), retaining divisibility by \(p_j^{r-1}\) at \(z=p_j\); iterate. Conversely the resulting identity \(F=R\sum_{i<r}q_i z^i+z^r F_r\), with \(F_r\) integral, gives the congruences on evaluation. The divided-difference contact hypothesis is sufficient for these congruences; the equivalence just concerns the polynomial \(F\) itself.

Fix \(1\le d_1\le\min(r-1,L)\). If
\[
 \sum_j 1/p_j < \frac{L-d_1+1}{d_1 B},               \tag{7}
\]
then
\[
 M\le U_{d_1}\le \binom{h}{k-1}\binom{L}{d_1} B^{L-d_1}.
 \tag{8}
\]
For \(k\ge2\) the right side may be divided by \(G_{d_1+1}\) as defined above. In particular (7) holds when every \(p_j>2d_1^2 B\), because \(J<2L\).

For the sign argument, let \(H_s\) denote the complete homogeneous symmetric polynomial of degree \(s\) in the \(1/p_j\). The integrality criterion expresses
\[
 M q_{d_1}=\sum_{i=0}^{d_1}(-1)^i U_i H_{d_1-i}.
\]
At each relevant \(i\), positivity of the product-rule terms gives \(U_i/U_{i-1}\ge (L-i+1)/(iB)\); again subtracting 1 from \(U_0\) for \(k=1\) only strengthens the first ratio. Also \(H_{s+1}/H_s\le\sum_j1/p_j\) by multiplying by \(H_1\). Under (7) the alternating sum has strictly decreasing magnitudes when read starting from \(i=d_1\). Its sign is \((-1)^{d_1}\), and its absolute value is at most \(U_{d_1}\). Since \(q_{d_1}\) is nonzero and integral, (8) follows. If \(k\ge2\), the low coefficients of \(F\) are all multiples of \(G_{d_1+1}\); the subtraction/division recurrence and \(\gcd(M,G_{d_1+1})=1\) show that its first \(d_1+1\) integral quotient coefficients have the same divisibility, proving the improved version.

There is an independent cap \(k\le h/2\) even before considering the square lift. Modulo \(p\), the monic polynomial \(P_h(T)-1\) has its roots paired by \(T\mapsto -h-1-T\), since \(h\) is even. Every admissible start \(x_i\le B-h\) has a paired representative \(p-h-1-x_i>B\), distinct from all selected starts. The \(2k\) resulting roots are distinct, so \(2k\le h\). In particular the higher-depth product constraint operates in addition to this parent-side reflection cap, not in place of it.


### No extra prime-height margin for fixed depth in a parent dyad

For fixed \(r\), if all the parent starts lie in \([B/2,B]\) (and \(x_i+h\le B\)), then for all sufficiently large \(B\) the full product bound (8) at \(d_1=r-1\) holds already with \(p_j>2B+1\). The same common divisor \(G_r\) can be included for \(k\ge2\). At fixed \(h\), every such rectangle in fact has
\[
 J+k+r\le h+2 .                                      \tag{9}
\]

Two positivity arguments remove the prime-height margin. First suppose \(J\le L\), set \(\beta=\max_j 1/p_j\), and for one term \(\prod(a_i+s)\) of the product-rule expansion set \(A_i=1/a_i\), \(b_j=1/p_j\), \(t=s/(1+\beta s)\). Here \(A_i>2\beta\). After removing the positive constant factor, its quotient by \(R(-s)\) has the form
\[
 \frac{\prod_i(1+A_i s)}{\prod_j(1+b_j s)}
  =(1+\beta s)^{L-J}
       \frac{\prod_i(1+(A_i-\beta)t)}
            {\prod_j(1-(\beta-b_j)t)} .
\]
The series in \(t\) on the right has nonnegative coefficients \(c_i\) with \(c_i\ge\binom{L}{i}\beta^i\) for \(i\le L\). Its term of index \(i\) contributes \(c_i s^i(1+\beta s)^{L-J-i}\). Through degree \(L-J\) all relevant contributions are nonnegative. At degree \(L-J+1\), the terms of lower index are polynomials of degree \(L-J\), and only the strictly positive term of that index contributes. If \(k=1\), subtracting the constant 1 in \(F\) can decrease an even coefficient by at most \(\binom{J+i-1}{i}\beta^i/M\), smaller than the positive term because \(J+i-1\le L\) and \(\prod a_i>1\). Thus all coefficients of \(F(-s)/R(-s)\) through degree \(\min(L,L-J+1)\) are positive. Multiplying by the positive-coefficient polynomial \(R(-s)\) gives the upper bound \(U_i/M\) for each of them.

For fixed \(h\) and large \(B\), \(M\mid U_0\) implies \(J\le L\) because \(U_0\le\binom hd B^L\). If \(J+r>L+1\), use degree \(i=L-J+1\le r-1\): integrality and positivity would give \(M\le U_i=O_h(B^{J-1})\), contradicting \(p_j>2B\). This proves (9), since \(L=h-k+1\). Hence full degree \(r-1\) is available. The same obstruction works uniformly for \(4^h=o(B)\), bounding the binomial factors by \(4^h\).

For large lags in a parent dyad use instead the fixed-degree expansion. The reflection cap \(k\le h/2\) gives \(h\le2L\), and \(M\mid U_0\) gives
\((2B)^J<M\le 4^L B^L\), so \(J\le(1+O(1/\log B))L\). For each product term above, \(A_i\in[1/B,2/B]\), \(b_j<1/(2B)\), and the power-sum differences \(\Delta_v=\sum A_i^v-\sum b_j^v\) satisfy \(\Delta_1\gg L/B\), \(|\Delta_v|\ll_v L/B^v\). Expanding the normalized rational function as the exponential of \(\sum_{v\ge1}(-1)^{v+1}\Delta_v s^v/v\), its coefficient at each fixed \(i\ge1\) is
\[
 \frac{\Delta_1^i}{i!}+O_i(L^{i-1}/B^i).
\]
All terms other than the first contain at most \(i-1\) power sums, which proves the bound uniformly in the term and in \(h,J\). For \(L\) sufficiently large depending only on \(r\), the coefficients through \(r-1\) are strictly positive of size at least a fixed multiple of \((L/B)^i\). The \(k=1\) subtraction again does not change the sign: its contribution before the denominator factor \(M\) is \(O_i((L/B)^i)\), whereas the normalized product is multiplied by \(\prod a_i\ge(B/2)^L\). Thus in this range every coefficient needed for (8) is strictly positive without (7). Bounded \(L\) implies bounded \(h\), already covered by the preceding proof.


### Uniform positivity through a linear range of depths

In comparable parent windows the no-margin argument also works with growing depth, through \(r-1\le L/40\) for all sufficiently large \(B\). To see this, scale the formal variable so that a monomial quotient has numerator parameters \(A_i\in[1,2]\) and denominator parameters \(b_j<1/2\). Put \(A=\sum A_i\) and \(\Delta_t=\sum A_i^t-\sum b_j^t\). As \(J\le(1+O(1/\log B))L\), for large \(B\) all these power-sum differences are positive, \(\Delta_1\ge0.49L\), and \(A/\Delta_1\le100/49\).

Let \(g_d\) be the coefficients of the scaled normalized quotient. Its logarithmic derivative gives \(d g_d=\sum_{t=1}^{d}(-1)^{t+1}\Delta_t g_{d-t}\). Inductively suppose \(g_i/g_{i-1}\ge\Delta_1/(2i)\) for the smaller indices. With \(x=2d/\Delta_1\), the sum of the negative terms divided by \(g_{d-1}\) is at most
\[
 \sum_{\substack{t\ge2\\t\ {\rm even}}}2^{t-1}A x^{t-1}
 =\frac{2Ax}{1-4x^2}.
\]
For \(d\le L/40\), \(x\le5/49\), and this is at most \((1000/2301)\Delta_1<\Delta_1/2\). Dropping the nonnegative odd terms beyond the first proves the induction, hence \(g_d\ge(\Delta_1/2)^d/d!\). When \(k=1\) the subtracted constant contributes in degree \(d\) at most \(\binom{J+d-1}{d}2^{-d}\le (O(L))^d/d!\) in this scaling. The positive normalized monomial contribution is multiplied by at least \((B/2)^L\), so it dominates uniformly throughout the linear range. Thus for \(r-1\le L/40\) all required coefficients are positive and the full bound (8), with its common-factorial refinement, holds without the condition (7).
