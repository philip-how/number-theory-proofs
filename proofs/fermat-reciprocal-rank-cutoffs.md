# Reciprocal-rank cutoffs and small-\(\Omega\) tame prime candidates

*AI-assisted proof note, December 2026. The results concern primes of actual multiplicative order; they do not evaluate the Wieferich lift. Sections explicitly indicate where Dedekind ERH is used.*

For an odd prime \(p\) put \(t=\operatorname{ord}_p(2)\), \(d=t_{\rm odd}\), \(I=(p-1)/t\), and \(l=(p-1)/d=2^{v_2(t)} I\). Write \(\Omega\) for the number of prime factors counted with multiplicity, and \(\log_j\) for the \(j\)-fold iterated natural logarithm.

## 1. Summable actual ranks at small total multiplier, without ERH

Fix \(K\ge1\) and \(\varepsilon>0\). Among all dyadic colors, the odd ranks \(d>1\) with \(\Omega(d)\le K\) that arise from at least one prime \(p\) satisfying
\[
 l\le\frac{\log p}{(\log_2 p)^K(\log_3 p)^{1+\varepsilon}}
 \tag{1}
\]
have a convergent reciprocal sum. This can also allow growing \(\Omega\): for fixed \(b>0\), \(A>b\), it suffices that \(\Omega(d)\le b\log_3 p\) and \(l\le \log p\,\exp(-A(\log_3 p)^2)\).

Here the condition on \(l\) is on the *total* multiplier from the odd rank to \(p-1\), not just the residual index \(I\). For a fixed dyadic color they differ by its fixed factor.

To prove the claim, fix a dyadic block \(X<p\le2X\), write \(d=uq\) with \(q\) its largest prime factor, and bound \(l\le L\le X^{1/10}\). Then \(p=l u q+1\), \(\Omega(u)\le K-1\), and \(q\) is in an interval of length comparable to \(X/(lu)\) and has size at least \((X/(2l))^{1/K}\). The two-linear upper-bound sieve for \(q,l u q+1\) gives at most
\[
 \ll \frac{K^2 X}{lu(\log X)^2}\,\frac{lu}{\varphi(lu)}
 \tag{2}
\]
choices for \(q\) for each \(l,u\), uniformly also when \(K=O(\log_3X)\). For example, sieve the two forms on an interval of length \(Y\asymp X/(lu)\). At odd primes not dividing \(lu\) there are two forbidden classes, and at primes dividing \(lu\) there is one. Omitting 2, the usual dimension-two Selberg upper bound is \(O(Y(lu/\varphi(lu))/(\log Y)^2)\); the residue-count error from a small fixed power of \(Y\) is absorbed uniformly, and \(\log Y\gg(\log X)/K\). Equivalently one can use the [standard two-linear sieve in Ford's shifted-prime argument](https://www.ford126.web.illinois.edu/wwwpapers/HR_shift.pdf).

Each such pair contributes at most \(O(l/X)\) to the sum of \(1/d\). Use \(\varphi(lu)\ge\varphi(l)\varphi(u)\), \(\sum_{l\le L}l/\varphi(l)\ll L\), and
\[
 \sum_{\substack{u\le 2X\\\Omega(u)\le K-1}}\frac1{\varphi(u)}
 \le \sum_{j=0}^{K-1}
        \left(\sum_{q\le 2X\ {\rm prime}}\frac1{q-1}\right)^j.
 \tag{3}
\]
Indeed, \(1/\varphi(u)\) is bounded by the product of \(1/(q_i-1)\) over the prime factors with multiplicity, and summing over all ordered tuples is an upper bound. This gives a dyadic reciprocal bound
\[
 \ll \frac{K^3L}{(\log X)^2}(C+\log_2 X)^{K-1}
\]
for a fixed constant \(C\). Substituting (1) makes the sum over dyadic \(X\) converge, as does the growing-\(K\) version by \(A>b\). This bound counts even primes without the order or lift test once the necessary linear shape has been extracted. In particular the actual Wieferich ranks in this range may be discarded from a squarefree-density test at positive multiplicative cost, by [the rank-cover criterion](fermat-minimal-wieferich-rank-cover.md).

## 2. A summable unbalanced-rank cone at power-size residual index (checked Dedekind ERH)

Fix \(M=2^j\), \(j\ge1\), and a constant \(C>0\). The actual ranks \(d>1\) admitting a prime \(p\) with \(t=Md\) have a convergent reciprocal sum if the following restrictions are imposed on each such witness:
\[
 d=uq,\quad q\ {\rm prime},\quad u\le d^{1/20},\quad
 a:=I\le d^{1/20},\qquad
 \max(\Omega(a),\Omega(u))\le C\log_3 d.
 \tag{4}
\]
Fixed bounds on \(\Omega(a),\Omega(u)\) are included. This is a region of potential square witnesses one can discard entirely from the weight test; it does not bound the rest.

Indeed \(p=M a u q+1\), and \(2\) is an \(a\)-th power modulo \(p\). For \(R\le d\le2R\), and odd squarefree sieve divisors \(v\) of \(q\), the necessary conditions are splitting completely in
\[
 L_{a,u,v}=\mathbb Q\big(\zeta_{M a u v},2^{1/a}\big).
\]
Its degree is \(\delta_a\varphi(M a u v)\) with \(\delta_a=a\) or \(a/2\), independent of odd \(v\) for each fixed \(M,a,u\). The radical degree is as in the [existing prime-rank cutoff](fermat-prime-power-rank-cutoffs.md): the only possible loss over the cyclotomic base is \(\sqrt2\), whose conductor is 8. Its logarithmic root discriminant is \(O_M(\log(2a u v))\). The prime ideal theorem on Dedekind ERH with the degree divisor gives a count of split primes in \([MaR+1,2MaR+1]\) with logarithmic-integral main term divided by the degree and error \(O_M(\sqrt{aR}\log^2 R)\), uniformly in the power-sized parameters. This uses the [independently checked Dedekind ERH input](https://math.mit.edu/~drew/erh/) as in the cited cutoff proof.

Sieve \(q=(p-1)/(M a u)\) with odd primes and divisor weight support \(R^{1/8}\). The local density \(\varphi(Mau)/\varphi(Mau v)\) is dimension one: at odd primes it is \(1/q_0\) if \(q_0\mid Mau\), and \(1/(q_0-1)\) otherwise. Its Mertens comparison factor is bounded uniformly. Here \(q\ge R/u\gg R^{19/20}\), so no sought prime is removed by the small moduli sieve. The upper bound for each \(a,u\) is
\[
 \ll_M \frac{R}{\varphi(a)\varphi(u)(\log R)^2}
        + R^{3/4+o(1)}\sqrt a.
\]
The first estimate follows from \(Ma/(\delta_a\varphi(Mau))\ll_M1/(\varphi(a)\varphi(u))\); the error sums the Chebotarev errors over the Selberg weight pairs, whose lcm is at most \(R^{1/4}\) and whose coefficient losses are \(R^{o(1)}\). Over \(a,u\le(2R)^{1/20}\) the error is \(R^{7/8+o(1)}\). By (3), the product of the reciprocal totient sums over the allowed \(a,u\) is \(\exp(O_C((\log_3 R)^2))=(\log R)^{o(1)}\). Dividing the resulting count by \(R\) and summing over dyadic \(R\) proves convergence. More generally, the same proof works with any two index menus in these ranges whose reciprocal-totient sum product is \(O(\log R/(\log_2 R)^{1+\varepsilon})\) on each dyadic block.

## 3. Reciprocal sum of candidate primes, not ranks (checked Dedekind ERH)

For any fixed \(K\ge1\), the prime candidates with \(d>1\) and \(\Omega(d)\le K\), over **all** dyadic colors, number at most
\[
 \ll_K \frac{X(\log_2 X)^K}{(\log X)^2} .
\]
In particular their reciprocal **prime** sum converges. In contrast to Sections 1 and 2, this by itself does not give a reciprocal-rank deletion, since \(d\) can be much smaller than \(p\).

Use [Kurlberg–Pomerance, Theorem 23](https://www.impan.pl/shop/en/publication/transaction/download/product/82225#page=15) with \(y=\log X\): primes \(p\le2X\) with \(I>\log X\) contribute \(O(X\log_2 X/\log^2 X)\) under the same checked ERH input. In the remaining dyadic block \(p\in(X,2X]\), if \(2^{v_2(t)}>X^{1/10}/\log X\), then \(p\) belongs to the single nested dyadic progression with that threshold, contributing \(O(X^{9/10}\log X)\) even without primality. For the rest \(l=2^j I\le X^{1/10}\). Use (2)–(3) and sum over \(I\le\log X,j\ge0\) with weight \(1/\varphi(2^j I)\). Its sum is \(O(\log_2 X)\), by \(\sum_j1/\varphi(2^j)<\infty\) and \(\sum_{n\le T}1/\varphi(n)\ll\log(2T)\). The result follows on dyadic blocks and hence cumulatively. The separate \(d=1\) family does not affect convergence: on each such block it is either in the discarded large-index set or necessarily in the discarded large-dyadic-part set.

The bounds are statements about tame candidates or specified residual cones. None establishes a scarcity estimate for genuine Wieferich square witnesses at unstructured large residual index; no fixed-shift squarefree-infinitude claim follows.
