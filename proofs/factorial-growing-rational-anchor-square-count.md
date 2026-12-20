# Factorial square divisors near growing families of rational anchors

*AI-assisted proof note. The result rules out square divisors in the specified bands on a density-one set of factorial indices. Prime squares elsewhere, including isolated intermediate prime squares, are not controlled.*

Let \(X\ge 3\), \(2\le D<X\), \(1\le H\le X/2\), and \(1\le B<X/2\). Count rows \(X\le n\le 2X\) for which there are an integer shift \(0<|c|\le B\), a prime \(p>n\), and a reduced fraction \(0<a/b<1\), \(b\le D\), such that
\[
                 |n-ap/b|\le H,\qquad p^2\mid n!+c .
\]
The number of these rows is
\[
 O\!\left(
 \frac{X D^2\log(2D)}{\log X}+
 \frac{B^2D^2H^2\{H\log(2DH)+\log(2B)\}}{\log X}
 \right).                                                     \tag{1}
\]
In particular, take \(D=o(\sqrt{\log X/\log\log X})\), \(B\le X^\beta\) and \(H=X^\nu\) with \(\beta\ge0,\ \nu>0,\ 2\beta+3\nu<1\). On all but \(o(X)\) rows in this dyad every band is free of such square divisors, simultaneously for all the shifts. No splitting condition is imposed on the prime. For a fixed shift the same statement over all large rows follows by summing dyads, with the cutoffs evaluated at the lower end of each dyad. The restriction \(p>n\) is essential for arbitrary shifts that may themselves contain a prime square.

## Rational critical points of consecutive products

Write \(P_h(T)=\prod_{i=1}^h(T+i)\) for \(h\ge1\). The only rational critical point of \(P_h\) is \(-(h+1)/2\) when \(h\) is even; for odd \(h\) there is none.

To see this, consider coprime integers \(r,b\), with \(b>0\), and \(u_i=r+bi\). At a root of \(P_h\) its derivative is nonzero. Elsewhere the critical point condition is \(\sum_i 1/u_i=0\). If \(b\) is odd, the largest \(2\)-adic valuation among the \(u_i\) occurs only once: if two indices of maximal valuation \(v\) occur, the index obtained by adding \(2^v\) to the first lies strictly between them and has larger valuation. Thus the reciprocal sum has a unique term of least valuation.

If \(b\) has an odd prime divisor \(q\), or \(4\mid b\) and \(q=2\), then the reciprocal sum in fact has \(q\)-adic valuation \(v_q(h)\). For any unit \(R\bmod q\), and \(s\ge0\), one has
\[
                 \sum_{i=1}^{q^s}\frac1{R+bi}\equiv\frac{q^s}{R}
                                                   \pmod{q^{s+1}} .
\]
The case \(s=0\) is immediate. At the inductive step group \(i=j+kq^{s-1}\) with \(1\le j\le q^{s-1}\) and \(0\le k<q\). The first-order expansion of the reciprocal in \(bkq^{s-1}\) is exact modulo \(q^{s+1}\) because the squared increment is divisible by \(q^{s+1}\). Summing the linear term gives zero modulo \(q^{s+1}\), since \(q\mid\sum_{k=0}^{q-1}k\) for odd \(q\), or since \(v_2(b)\ge2\) otherwise. The constant term is \(q\) times the sum from the previous step. Now write \(h=mq^s\) with \(q\nmid m\). Apply the congruence in successive blocks of length \(q^s\); the initial value \(R\) is congruent to \(r\bmod q\) in each block, giving the stated valuation. This covers every even \(b\ne2\). Finally for \(b=2\), the \(u_i\)'s are consecutive signed odd numbers. Cancel equal and opposite terms in the reciprocal sum. The remaining terms, if any, all have the same sign. Complete cancellation occurs exactly in the symmetric progression, namely \(h\) even and \(r=-(h+1)\). This proves the classification.

## Counting transferred pairs

Consider two hits in a fixed band \((p,a,b)\), with lower and upper rows \(n,n+h\) and corresponding shifts \(c,d\). Since \(p>n+h\), the transfer relation is \(cP_h(n)\equiv d\bmod p^2\). Set \(r=bn-ap\),
\[
    F(R)=\prod_{i=1}^h(R+bi),\qquad
    A=cF(r)-db^h,\qquad C=cF'(r).
\]
Taylor expansion modulo \(p^2\) gives \(A+apC\equiv0\bmod p^2\). Because \(p>b\) and \((a,b)=1\), \(r/b\) is reduced. If \(A\ne0\), charge the pair to \(p\mid A\); if \(A=0\) and \(C\ne0\), charge it to \(p\mid C\). The sole possible uncharged pairs have \(b=2,\ r=-(h+1)\), hence \(n+(n+h)=p-1\). They form a matching: at fixed \(p\) there is at most one shift per row because \(2B<p^2\), and reflection gives at most one partner. If the menu consists only of squarefree shifts, even these pairs are charged: at such a center \(v_2(F(r)/2^h)=-h\) with even \(h\ge2\), so \(F(r)/2^h\) cannot equal the ratio \(d/c\).

Each possible label \((b,r,h,c,d)\), with \(|r|\le bH,\ 1\le h\le2H\), has either a nonzero marker just described or no charge. The log of the absolute nonzero marker, with argument at least 2, is \(O(H\log(2DH)+\log(2B))\), by bounding each factor by \(3bH\) and counting the \(h\) derivative terms. It admits at most this bound divided by \(\log X\) distinct prime divisors \(p>X\). For any such \(p\) the numerator \(a\in[1,b-1]\) is determined by \(ap\equiv-r\bmod b\); then \(n\) is determined as well. Thus the number of charged pairs is bounded by the second term of (1), using \(O(B^2D^2H^2)\) labels.

If a band has \(k\) hits, it has at least \(\binom{k}{2}-\lfloor k/2\rfloor\) charged pairs, so its hit count is at most two plus its number of charged pairs. For squarefree shifts this baseline can be reduced to one. For each \(a/b\), the primes under consideration satisfy \(X<p\le b(2X+H)/a\); their number is \(O(Xb/(a\log X))\) by the elementary upper bound for the prime counting function. Sum over the numerators and denominators to get the first term of (1). Counting each row only once can only lower the count, completing the proof.

## Pointwise window at every prime

Let \(L=\log p/\log\log p\), fix \(\alpha\ge0\) and \(K>0\), and suppose \(b\le (\log p)^\alpha\), \(0<|c|,|d|\le p^{o(1)}\), and both hits lie in \(|n-ap/b|\le KL\). (One can also allow fixed denominators when \(\alpha=0\).) Then, for each fixed \(\epsilon>0\), all sufficiently large \(p\) have no such pair with gap
\[
                  1\le h\le ((1+\alpha)^{-1}-\epsilon)L ,
\]
except possibly the mirrored pair for \(b=2\). Indeed, the same factor and derivative estimates make \(|A|,|aC|<p\): the height from the \(h\) factors contributes at most \(h((1+\alpha+o(1))\log\log p)\) to the logarithm, and the shift contributes \(o(\log p)\). The congruence first gives \(A=0\) and then \(C=0\), reducing to the classification above. Consequently a band of radius less than half the gap bound contains at most one hit for \(b\ge3\), uniformly over subpolynomial shift menus. The midpoint has a [separate reconstruction theorem](factorial-mixed-shift-midpoint-reconstruction.md). Neither the pointwise nor the averaged statement covers a prime whose slope is outside the bands.
