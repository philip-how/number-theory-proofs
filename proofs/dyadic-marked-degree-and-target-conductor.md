# Marking dyadic blocks forces superquadratic Belyi degree

*AI-assisted proof note. The main quantitative scale uses the independently checked \(abc\) and Dedekind ERH statements. The arithmetic collision lemma itself is unconditional. This is a limitation of a proof method, not a squarefreeness result for a fixed translate.*

Let \(f:\mathbf P^1\to\mathbf P^1\) over \(\overline{\mathbf Q}\) have degree \(d\), and let \(S\) be a target mark set containing every branch value and every image of the source marks
\[
                 0,\quad\infty,\quad 2^{-j}\ (0\le j\le H).
\]
Assume \(S\) has at least three points. Let \({\rm Bad}(S)\) be the set of rational primes at which the target marked projective line has no potentially distinct sections. More generally the following bound holds with the rational prime support of places where all places over that prime are bad. Then:

- Each odd prime \(q\) of order \(\operatorname{ord}_q(2)\le H\) either belongs to \({\rm Bad}(S)\) or satisfies \(q\le d\). This is unconditional.
- There is an absolute positive constant \(c\) such that a Belyi map with all the indicated source marks above \(0,1,\infty\) must have \(d\ge c H^2\log H/\log\log H\) for sufficiently large \(H\).
- If \(d=o(H^2\log H/\log\log H)\), then
\[
                 \sum_{q\in{\rm Bad}(S)}\log q
                   \ \ge\left(\frac{3\log2}{\pi^2}-o(1)\right)H^2 .
\]
In particular, adding more branch values incurs a large target conductor cost if it is used to keep the degree low. No priority claim is made.

## Collision criterion

Normalize three of the source marks at \(0,1,\infty\). For any \(q\mid2^h-1\) with \(1\le h\le H\), the marks \(1,2^{-h}\) collide at every place over \(q\), while the normalizing triple has distinct reductions. If \(q>d\), the order of geometric monodromy \(G\subset S_d\) is prime to \(q\). With good marked reduction of the target, the prime-to-\(q\) tame specialization theorem gives potential good marked reduction of the cover. It can be applied to the Galois closure and descended to the cover; the marked complement on the target has good reduction and the prime-to-\(q\) finite étale cover of that complement extends after base change. For the three-point case see Beckmann’s theorem as stated in [Sijsling and Voight, Theorem 5.1](https://jvoight.github.io/articles/compute-belyi-110323.pdf); for the specialization of the prime-to-residue-characteristic marked fundamental group see [SGA 1, Exposé XIII, §2](https://jcreinhold.github.io/sga/i/13-cohomological-properness.html); see also [the discussion of tame good reduction in Wewers, §1.2](https://www.numdam.org/article/JTNB_2005__17_1_405_0.pdf).

In the good model all marks over \(S\) stay distinct: every special inverse-image point lifts (finite flatness), and tame Riemann–Hurwitz gives exactly \(d|S|-(2d-2)\) different geometric points, in both fibers. The coordinate change from the original source triple to three distinctly reducing marks is integral with unit projective determinant: in smooth source coordinates it is the unique projective transformation taking \(0,1,\infty\) to that triple. Thus it cannot undo the collision at \(q\). This proves the assertion, including the distinction at every possible target place.

A single gap \(h\) already gives the unconditional degree bound \(\deg f\ge P^+(2^h-1)\) for Belyi target. For opposite signs the same calculation uses \(2^h+1\), and for different rational coefficients it uses primes dividing the numerator of their normalized difference, excluding primes dividing the coefficients or 2. [Stewart’s theorem](https://arxiv.org/abs/1008.1274) makes the one-gap bound superlinear for large \(h\).

## Logarithmic mass of all colliding primes

Put \(M(H)=\prod_{\operatorname{ord}_q(2)\le H}q\). One has
\[
              \log M(H)=\left(\frac{3\log2}{\pi^2}+o(1)\right)H^2 .
\]
Here is the full reduction. The product \(\prod_{h\le H}\Phi_h(2)\) has logarithm
\((\log2)\sum_{h\le H}\varphi(h)+O(H)=(3\log2/\pi^2)H^2+O(H\log H)\) by the Möbius expression for each layer. For \(r=\operatorname{ord}_q(2)\le H\), elementary lifting of the exponent shows that its \(q\)-valuation in this product is \(v_q(2^r-1)+\lfloor \log_q(H/r)\rfloor\). Indeed the extra cyclotomic appearances are exactly the layers \(rq^j\), of valuation one. The sum of the extra logarithmic contributions is \(O(H\log H)\). The initial excess beyond a single copy is at most
\(\sum_{h\le H}\log[(2^h-1)/{\rm rad}(2^h-1)]=o(H^2)\) by \(abc\) applied to \(1+(2^h-1)=2^h\). The same estimates show that nearly all the logarithmic mass is carried by primes occurring exactly once in their primitive layer. The input is the [independently kernel-checked rational \(abc\) statement](https://math.mit.edu/~drew/abc/); the classical \((1+\epsilon)\)-form suffices for this asymptotic.

## Quantitative scarcity of small-order primes below a given height

For \(Y\to\infty\) and uniformly \(H\le Y^{2/3}\), Dedekind ERH gives
\[
       \sum_{\substack{q\le Y\\ \operatorname{ord}_q(2)\le H}}\log q
                       \ \ll\ \frac{Y\log\log Y}{\log Y}.           \tag{2}
\]
This is a Hooley-style estimate; here are details for the weighted and uniform version needed. Drop \(q\le Y^{3/4}\), of log mass \(O(Y^{3/4})\). For every remaining prime in (2), \(I_q=(q-1)/\operatorname{ord}_q(2)\gg Y^{1/12}\). Fix \(B=8\) and set \(L=(\log Y)^B\).

For a positive integer \(m\), the condition \(m\mid I_q\) is complete splitting, away from ramification, in \(K_m=\mathbf Q(\zeta_m,2^{1/m})\). Its degree is at least \(m\varphi(m)/2\): over \(\mathbf Q(\zeta_m)\) the extension is cyclic of degree \(d_0\mid m\), so \(2^{1/e}\) belongs to the cyclotomic field for \(e=m/d_0\). The real pure field \(\mathbf Q(2^{1/e})\) is not normal for \(e\ge3\) by Eisenstein and its nonreal conjugates, whereas every subfield of an abelian extension is normal. Also \(\log D_{K_m}/[K_m:\mathbf Q]\ll\log(2m)\): in the relative extension use the discriminant of \(Z^{d_0}-2^{1/e}\) and the cyclotomic discriminant in the base. The root discriminant bound follows since all conjugates of \(2^{1/e}\) have absolute value \(2^{1/e}\).

By the [prime ideal theorem under Dedekind ERH in Grenié and Molteni](https://arxiv.org/abs/1312.4463), a fully split rational prime weighted by \(\log q\) contributes \([K_m:\mathbf Q]\log q\) to the weighted prime-ideal count. Dropping all other contributions gives
\[
 \sum_{\substack{q\le Y\\m\mid I_q\\q\nmid2m}}\log q
       \ \ll\ \frac{Y}{m\varphi(m)}
                    +\sqrt Y\,\log^2(Y(2m)).
\]
We use the [independently checked ERH for Dedekind zeta functions](https://math.mit.edu/~drew/erh/).

If \(I_q\) has no prime factor exceeding \(L\), it has a divisor \(L\le m\le L^2\) by multiplying its prime factors one at a time. Sum the displayed estimate over those \(m\); both terms are \(o(Y/\log Y)\). If \(I_q\) has a prime factor \(L<\ell\le\sqrt Y/L\), sum the same estimate over such primes, or just integers \(\ell\) in that range. The main sum is \(O(Y/L)\) on primes, and the error is \(O(Y\log^2Y/L)\). For \(\sqrt Y/L<\ell\le\sqrt Y L\), use only \(q\equiv1\bmod\ell\). [Brun–Titchmarsh](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) bounds the weighted count by \(O(Y/\ell)\). In this narrow range the reciprocal-prime sum is \(O(\log\log Y/\log Y)\), by the prime number theorem with classical error or Mertens' estimate by partial summation. Finally if \(\ell>\sqrt Y L\), the order is below \(\sqrt Y/L\); all these primes divide the single product \(\prod_{h\le\sqrt Y/L}(2^h-1)\), of logarithm \(O(Y/L^2)\). This proves (2).

Apply (2) at \(Y=c H^2\log H/\log\log H\). For small absolute \(c>0\) its bound is less than half the full log mass, so some colliding prime exceeds \(Y\). Moreover for any \(d=o(H^2\log H/\log\log H)\), apply that argument with an arbitrarily small fixed \(c\) to see that the mass at \(q\le d\) is \(o(H^2)\). This proves the assertions.

The obstruction is not conditional on an actual common factor between two integer rows. For example, when \(h\) is odd, \(2^n+1\) and \(2^{n+h}+1\) are coprime for every \(n\): a common odd prime would have even order dividing \(h\). Yet the same primes dividing \(2^h-1\) collide the two marked points. Good or bad reduction of the marking therefore cannot by itself distinguish square overlap, or even ordinary factor overlap, from this coprime case.


## Why rational rewrites do not multiply a single square's radical gain

There is a complementary degree-versus-radical estimate for arbitrary rational rewrites, not just marked Belyi maps. Let \(A,B\in\mathbb Z[T]\) be coprime, let \(C=A-B\), and suppose \(R=A/B\) is nonconstant with degree \(d\). Let \(J\ge2\) bound the coefficients of all three polynomials. Write \(s\) for the number of distinct finite nonzero geometric zeros of \(ABC\). Set \(x=2^n>2J+2\), excluding zeros of \(ABC(x)\). If \(T+3\) occurs in \(ABC\), and \(p^w\mid x+3\), then for \(0<\eta<1/2\) the checked effective \(abc\) estimate gives
\[
 (w-1)\log p \ \le\ (s-d)\log x+\eta d\log x
   +O\big(d(\log J+\log(2d))+s/x\big)+{\rm heightThreshold}(\eta).
\]
This is uniform even when the map grows with \(n\). To see it, evaluation has raw log height \(d\log x+O(\log J)\) by geometric-series domination of the leading term. Dividing by the common divisor costs at most \(\log|{\rm Res}(A,B)|=O(d(\log J+\log(2d)))\), by integral resultant Bézout and Hadamard. Let \(Q\) be the primitive squarefree support polynomial of the finite nonzero roots. Multiplicativity of Mahler measure and \(M(F)\ge1\) for every nonzero integer polynomial show
\(M(Q)\le M(A)M(B)M(C)\ll (d+1)^{3/2}J^3\). Hence
\(\log|Q(x)|\le s\log(x+1)+O(\log J+\log(2d))\). The numerator \(Q(x)\) includes \(p^w\) through the single factor \(T+3\); passing to its radical subtracts at least \((w-1)\log p\). The factors from contents and from \(x=2^n\) cost only \(O(\log J+1)\). Apply [the checked log-radical statement](https://math.mit.edu/~drew/abc/#effectiveabc) to the primitive triple, using the additive threshold bound if its height is below the threshold.

Riemann–Hurwitz forces at least \(d+2\) distinct preimages across the fibers of \(0,1,\infty\). Removing \(0,\infty\) from the source removes at most two, so \(s\ge d\), with equality only when the map is Belyi and both these points are marked. For a fixed map, outside finitely many resultant and content primes, no other distinct factor also vanishes at \(x\equiv-3\bmod p\). The deficit caused by that prime in the evaluated support is therefore exactly one copy of \((w-1)\log p\), no matter how often \(T+3\) occurs in the unreduced algebraic expression. The statement does not rule out additional special-value relations for a moving map or saving coming from different primes.

The elementary adjacent identity \((2^n+3)^2=2^{2n}+3(2^{n+1}+3)\), corresponding to \(R=((T+3)/T)^2\), attains degree 2 for two adjacent \(+3\) marks and illustrates the distinction. It does not improve the leading radical budget for a single arbitrary high square owner. Combining several inequalities likewise cannot charge a shared evaluated radical only once while keeping the sum of all of their height lower bounds without another independence input.
