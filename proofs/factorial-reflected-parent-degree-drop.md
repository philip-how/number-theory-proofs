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
