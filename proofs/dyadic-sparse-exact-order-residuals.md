# Sparse residual indices of large exact-order primes
*AI-assisted proof related to [Erdős #1102](https://www.erdosproblems.com/1102). This is an unconditional, generally ineffective shape restriction on large primitive prime factors, not an exclusion of generic Wieferich squares. See also [the fixed-coefficient sparse-unit theorem](sparse-unit-sums-large-prime-witnesses.md).*

**Theorem.** Fix \(b\ge2\), a nonconstant \(f\in\mathbb Z[X]\) with \(f(0)\ne0\), and a finite set \(S\) of primes containing the primes dividing \(b\). Fix \(K,C,\delta>0\). Suppose \(A_n,B_n\) are nonzero integers such that \(h(A_n)+h(B_n)=o(n)\) and some prime \(\ell_n\notin S\) divides \(A_n\) but not \(B_n f(0)\operatorname{lc}(f)\). For each \(n\), let \(D_n=B_n+A_n\sum_{i=1}^k y_{i,n}\ne0\), where \(k\le K\) and the \(y_{i,n}\) are rational \(S\)-units of height at most \(Cn\). Then the part of the logarithmic gcd of \(f(b^n)\) and \(D_n\) outside \(S\) is \(o(n)\). In particular for sufficiently large \(n\) no prime \(p\ge e^{\delta n}\) divides both values. For rational \(D_n\), division means \(v_p(D_n)>0\). The threshold is uniform in the summands for any fixed sequence \(A_n,B_n\) satisfying the stated little-o condition.

Apply this with \(n=d\), \(b=2^{2^s}\), \(f(X)=X+1\), \(A_d=2^{s+1}d\), \(B_d=1\). An odd prime \(p\) of exact order \(2^{s+1}d\), for odd \(d\), divides \(2^{2^s d}+1\). If \(d\) has a prime factor outside \(S\), and \(p\ge e^{\delta d}\), its normalized residual \((p-1)/(2^{s+1}d)\) cannot be a bounded-length sum of rational \(S\)-units of height \(O(d)\). The conclusion applies even to first powers, including prime ranks for all sufficiently large odd primes \(d\), and pure \(r\)-power ranks when \(r\notin S\). For \(S=\{2\}\) every odd \(d>1\) qualifies, so there is no such exponentially large primitive prime whose normalized residual has a bounded signed binary expansion with exponents \(O(d)\). This is not an exclusion of the actual residuals in general.

## Proof

Use [Grieve–Wang, *Greatest common divisors with moving targets and consequences for linear recurrence sequences*, Theorem 3.1](https://arxiv.org/html/1902.09109#S3.Thmtheorem1). In particular, use the character conclusion of its proof, equations (3.36)–(3.37): for bounded positive degree coprime moving polynomials with coefficient heights \(o(H)\), evaluated at \(S\)-unit points of coordinate height maximum \(H\), if on an infinite sequence the non-\(S\) logarithmic gcd is always \(\ge\epsilon H\), then on an infinite subsequence there is a fixed nonzero integer character whose value has height \(o(H)\). The latter follows from the theorem's finite union of proper algebraic subgroups translated by points of height \(o(H)\) by pigeonholing a subgroup and taking a character trivial on it. Using the non-\(S\) version avoids any issue from multiplying Laurent monomials.

If the theorem fails, take an infinite sequence of distinct \(n\)'s tending to infinity, with fixed \(k\) by pigeonhole, on which the outside-\(S\) logarithmic gcd is at least \(\delta n\) for some fixed \(\delta>0\). Begin with \(F=f(x_0)\), \(G=B_n+A_n(y_1+\cdots+y_k)\) at \(x_0=b^n,\ y_i=y_{i,n}\). Under all successive changes of variables, the original coordinates are monomials in the current \(S\)-unit variables times rational \(S\)-unit coefficients of heights \(o(n)\); the exponent vectors are fixed on the current infinite subsequence. The maximum height of the current coordinates is \(O(n)\), and it is \(\gg n\) because the original \(x_0=b^n\) has height \(n\log b\). The exponent vector representing \(x_0\) cannot be zero, for that would represent \(b^n\) by a coefficient of height \(o(n)\).

At any stage apply a fixed unimodular monomial change to put \(x_0=c_n z_1^m\) with \(m\ge1\), \(c_n\) an \(S\)-unit of height \(o(n)\). Now \(F=f(c_n z_1^m)\) is an ordinary polynomial in \(z_1\) with its leading and constant coefficients units in \(\mathbb Z_{(\ell_n)}\). The Laurent polynomial \(G=B_n+A_n\sum (\text{small-height S-unit coefficient})\cdot(\text{monomial})\) reduces to the nonzero constant \(B_n\) modulo \(\ell_n\). After multiplying \(G\) by a monomial to clear negative exponents, its reduction is a nonzero monomial. The polynomials are coprime: a nonconstant common irreducible factor of \(F\) can be taken monic in \(z_1\), with coefficients in \(\mathbb Z_{(\ell_n)}\) and unit constant coefficient, because the leading coefficient of \(F\) is a unit and its normalized monic polynomial has unit constant term. These claims follow by integrality of the roots and multiplicativity of constant coefficients. If this factor divided the cleared \(G\), division by a monic polynomial would give a quotient integral at \(\ell_n\). The reduced factor is monic of the same positive degree and has nonzero constant coefficient, so it cannot divide a monomial. Contradiction.

All coefficient heights are \(o(n)=o(H)\). The total degrees can be made constant by passing to an infinite subsequence with the same nonvanishing monomials (the possible supports are fixed finite sets). If the cleared \(G\) is a constant, its height bounds the outside-\(S\) logarithmic gcd by \(o(n)\); the same holds if it is a single monomial since monomial values are units at all primes outside \(S\). Otherwise the hypotheses of Grieve–Wang apply at each stage. The assumed outside-\(S\) logarithmic gcd, unchanged by clearing monomials and by the exact substitutions, is larger than a fixed sufficiently small multiple of the upper bound \(H=O(n)\). Thus a nontrivial monomial character \(z^\mathbf{a}\) has height \(o(n)\) on a further infinite subsequence. Divide the character exponent vector by its gcd (height scales exactly by that gcd), and complete the resulting primitive vector to a unimodular basis. In the new variables the resulting coordinate can be replaced by its actual value, an \(S\)-unit of height \(o(n)\). This eliminates one variable and preserves all induction properties. Successive substitutions never introduce coefficient denominators supported outside \(S\), which is why the reduction at \(\ell_n\) persists. After finitely many reductions the dimension would be zero, contradicting \(h(b^n)\gg n\); hence there was no failing infinite sequence.

Comments: the coordinate count and degrees may change at transition, but are fixed individually on every infinite subsequence. The gcd threshold \(\epsilon\) can be chosen anew at each stage. No hypothesized distribution of Wieferich primes or residual indices is used. This does not prove that every actual large residual satisfies the sparse hypothesis.


## Macroscopic digit-block refinement

The same theorem permits summands \(a_{i,n}y_{i,n}\) in place of \(y_{i,n}\), where \(h(a_{i,n})=o(n)\) and \(a_{i,n}\in\mathbb Z_{(\ell_n)}\). The coefficient height estimate still holds, and every term in \(G-B_n\) still vanishes modulo \(\ell_n\), since all subsequently produced monomial coefficients are \(S\)-units. Zero coefficients simply remove terms. It follows by diagonal contradiction that for fixed \(s,K,C,\delta,S\) there is some \(\eta>0\) such that, for all sufficiently large eligible \(d\), the exact-order residual of a prime \(p\ge\exp(\delta d)\) cannot be written as a sum of \(K\) terms \(a_i y_i\) with integers \(|a_i|\le\exp(\eta d)\) and \(S\)-units \(h(y_i)\le Cd\). If no such \(\eta\) existed, use \(1/j\) and choose increasing failing ranks \(d_j\), so the coefficient heights along this sequence are \(o(d_j)\), a contradiction to the strengthened theorem. For \(S=\{2\}\), this excludes a binary residual supported on \(K\) blocks of length at most a fixed positive constant times \(d\), with arbitrary contents and block locations of order \(d\). This also permits signed blocks. For unsigned binary blocks no artificial location restriction is needed when \(p\) is a genuine divisor, since \(p\le 2^{2^sd}+1\) bounds the length of its residual by \(O_s(d)\).


## One block: an elementary quantitative estimate

For one binary block the bound can be made explicit. If \(p\mid 2^N+1\) and \(p=1+D2^k\) with \(k\ge0\) and a positive integer \(D\) having an odd prime factor, then
\[
 \log p\ll\sqrt{N\log(2D)}+\log(2D).
\]
For any integer \(Q\ge1\), pigeonhole the fractional parts of \(jk/N\) for \(0\le j\le Q\). This gives \(1\le j\le Q\) and \(i\in\mathbb Z\) with \(|\Delta|=|jk+iN|\le N/Q\). Modulo \(p\), use \(D2^k\equiv-1\) and \(2^N\equiv-1\). Then
\[
 p\mid D^j2^{\max(\Delta,0)}
       -(-1)^{i+j}2^{\max(-\Delta,0)}.
\]
The right side is nonzero because \(D\) has an odd prime factor. Its log size is at most \(Q\log D+(N/Q)\log2+\log2\). Optimizing \(Q\) proves the claim. For the exact-order residual of an odd rank \(d>1\) written as \(a_0 2^k\) with a positive integer \(a_0\le d^C\), take \(N=2^s d\) and \(D=2^{s+1}d\,a_0\). This yields the explicit scale \(p\le\exp(O_{s,C}(\sqrt{d\log d}))\), at first-power divisibility.


## A quantitative norm bound for any number of binary terms

The elementary argument extends to any \(K\) and to composite moduli. Let \(q>1\) be odd, \(D=\operatorname{ord}_q(2)\), and \(b_i\in\langle2\bmod q\rangle\) for \(1\le i\le K\). Suppose
\[
 B+A\sum_i a_i b_i\equiv0\pmod q ,
\]
where \(A,B,a_i\) are integers, \(AB\ne0\), and some odd prime \(\ell\) divides \(A\) but not \(B\). Put \(H=\log(|B|+|A|\sum_i|a_i|)\). For every integer \(Q\ge1\),
\[
 \log q\ \le\ Q^K H+\frac{2D\log2}{Q}.
\]
Signs may be absorbed in the \(a_i\); the \(b_i\) need only be subgroup residues, with no height bound on their original representatives.

Choose \(t_i\) such that \(b_i=2^{t_i}\bmod q\). Simultaneous pigeonholing of \(Q^K+1\) vectors of fractional parts gives \(1\le j\le Q^K\) and integers \(\Delta_i\equiv jt_i\bmod D\) with \(|\Delta_i|\le D/Q\). Set \(g=\gcd(j,D)\), \(j_0=j/g\), \(D_0=D/g\), and \(\Delta'_i=\Delta_i/g\). Choose \(u\) with \(u j_0\equiv1\bmod D_0\) (take \(u=0\) if \(D_0=1\)). Both \(\alpha=(uj_0-1)/D_0\) and \(h_i=(t_i-u\Delta'_i)/D_0\) are integers. Work in the free integral algebra with generators \(V,T\) and monic relations
\[
 V^g=1,\qquad T^{j_0}=2V^\alpha ,
\]
where powers of \(V\) can be reduced modulo \(g\). Its rank is \(g j_0=j\). It maps to \(\mathbb Z/q\mathbb Z\) by \(V\mapsto 2^{D_0},\ T\mapsto 2^u\). At this evaluation \(T^{\Delta'_i}V^{h_i}\) becomes \(b_i\). With \(B_0=\max(0,-\min_i\Delta'_i)\), the integral element
\[
 T^{B_0}\left(B+A\sum_i a_i T^{\Delta'_i}V^{h_i}\right)
\]
therefore vanishes under evaluation. Its multiplication determinant is divisible by \(q\): the evaluation row functional has coefficient 1 on the constant basis element, so adding its other coefficients times the corresponding rows to the first row makes that row zero modulo \(q\).

The determinant is nonzero. Over an algebraic closure at \(\ell\), in every branch \(T\) and \(V\) are units, and the parenthesized term is \(B\) modulo the maximal ideal since \(\ell\mid A\) and \(\ell\nmid B\). At the complex branches \(|T|=2^{1/j_0}\), \(|V|=1\). Multiplying the bounds over the \(j\) branches bounds the logarithmic absolute determinant by
\[
 jH+g\bigl(B_0+\max_i|\Delta'_i|\bigr)\log2
 \ \le\ Q^K H+2D\log2/Q.
\]
This proves the estimate.

For fixed \(K\) and \(1\le H\le D\), choosing \(Q\) of order \((D/H)^{1/(K+1)}\) gives \(\log q\ll_K D^{K/(K+1)}H^{1/(K+1)}\). For an exact rank \(D=2^{s+1}d\) with odd \(d>1\), take \(q=p\), \(B=1\), \(A=D\) and a signed binary-block representation of \((p-1)/D\). Polynomially bounded integer coefficients give
\[
 p\le\exp\!\Bigl(O_{s,K,C}\bigl(d^{K/(K+1)}(\log d)^{1/(K+1)}\bigr)\Bigr).
\]
For growing \(K\) consisting of individual binary digits, \(p\mid2^{2^s d}+1\) bounds \(K=O_s(d)\) and gives \(H=O_s(\log d)\). Fixing \(Q\) large enough in terms of \(s,\delta\), any prime \(p\ge\exp(\delta d)\) must have at least \(\gg_{s,\delta}\log d\) nonzero binary digits in its normalized residual. These bounds do not assume \(d\) is prime, and still impose no restriction on an arbitrary residual without a suitable short representation.


The same norm proof works for \(B+A P(b_1,\ldots,b_K)\equiv0\bmod q\), where \(P\) is an integer polynomial of total degree \(m\). Replace \(H\) by \(\log(|B|+|A|\|P\|_1)\), with \(\|P\|_1\) the sum of absolute coefficients, and replace \(2D\log2/Q\) by \(2mD\log2/Q\). In fact every monomial contributes at most \(m\) times the previous bound on the exponent of \(T\), so multiplying by \(T^{m B_0}\) clears negative exponents and gives the stated estimate. This counts the number of subgroup generators, not the number of monomials.

For example, if the normalized residual of a prime \(p\ge\exp(\delta d)\) is a product of \(k\) factors \(2^{u_i}\pm1\), use \(P=\prod_i(X_i\pm1)\), so \(K=m=k\) and \(\|P\|_1=2^k\). Taking \(Q\) of order \(k\) with a sufficiently large constant depending on \(s,\delta\), the second term is at most \(\delta d/2\). For \(k\le\log d\), the first term then forces \(k\log(2k)\gg_{s,\delta}\log d\); for \(k>\log d\) the same conclusion holds directly. Hence such a product needs \(\gg_{s,\delta}\log d/\log\log d\) factors.

A direct consequence of the one-block estimate concerns a square witness \(p^2\mid 2^{2^s}+1\). Write \(p-1=2^t k\) with \(k\) odd. Here \(k>1\): otherwise primality makes \(p\) a Fermat number, and pairwise coprimality of the Fermat numbers would give \(p=2^{2^s}+1\), which cannot be its own square divisor. Thus at \(\log p\ge\delta 2^s\), the one-block bound forces \(\log k\gg_\delta 2^s\). The odd part of the predecessor cannot be subexponential on this scale. For related effective restrictions on individual odd multipliers by a different method, see [Fernando, *Morehead-like restrictions on Fermat divisors*](https://ravif.web.illinois.edu/fermat_divisors.pdf).


## A polynomial bound in logarithmic neighborhoods of rational grids

The previous norm bound can be sharpened when the bit positions of the residual are already known to follow a short rational grid. Fix a color \(s\ge0\) and a constant \(C>0\), and let \(d>1\) be odd. Suppose
\[
 k=\sum_{j=1}^J a_j2^{u_j},\qquad
 |u_j-v_j d/h|\le H,\quad 0\le v_j\le Ch,\quad |a_j|\le B ,
\]
where \(u_j,v_j,a_j\) are integers. Then
\[
 \log p\ \ll_{s,C}\ h(1+H+\log(2dBJ)).
\]
For fixed grid denominator and polynomially bounded coefficients and term count, this gives \(p\le d^{O(1)}\) when the positions are within \(O(\log d)\) of the grid. In particular it excludes every exponentially large prime in those moving families at first-power divisibility, not only Wieferich squares.

Let \(\alpha=2^{1/h}\), \(E=\mathbb Q(\alpha)\), and use the monic \(G(U)=U^{2^s h}+1\) and the polynomial
\[
 F(U)=1+2^{s+1}d\sum_j a_j\alpha^{h u_j-v_j d}U^{v_j}.
\]
At \(U=\alpha^d\) their values are \(2^{2^s d}+1\) and \(p\). Their resultant \(R\) is nonzero: at any prime ideal above an odd prime dividing \(d\), the coefficients of \(F\) are integral and \(F\) reduces to 1, so the resultant reduces to 1. Clearing \(F\) by the scalar \(2^{\lceil H\rceil}\) makes it integral everywhere, since the nontrivial exponents of \(\alpha\) have absolute value at most \(hH\). The resultant of the cleared \(F\) and \(G\) is divisible by \(p\) in \(\mathcal O_E\): the usual integral resultant identity evaluated at the algebraic integer \(\alpha^d\) has both terms divisible by the rational integer \(p\). Its nonzero norm therefore has magnitude at least \(p^{[E:\mathbb Q]}\). At every complex embedding the roots of \(G\) have modulus one, while the coefficients of the cleared \(F\) have total absolute value at most \(2^{\lceil H\rceil}(1+2^{s+1}dJB2^H)\). Multiplying over the \(2^s h\) roots and the embeddings gives the asserted bound.

The convention \(u_j=v_j\lfloor d/h\rfloor+w_j\), \(|w_j|\le H\), is covered by replacing \(H\) above by \(H+C(d\bmod h)\). For a fixed \(h\) this costs only \(O(1)\).
