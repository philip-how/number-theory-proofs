# Squarefree choices of shift through a logarithmically wider factorial band

*AI-assisted proof note. The shift in these results can vary with the row. Clearing the stated prime range does not assert full squarefreeness or any result for one fixed shift.*

Let \(0<\epsilon\le1\) and \(0<\beta<\min(3\epsilon,2\epsilon+\tfrac12)\). For almost every sufficiently large \(n\), there is a positive squarefree integer \(3\le c\ll n^{1/2}/(\log n)^\beta\) such that
\[
    p^2\nmid n!+c\qquad
        \left(p\le n+\sqrt n\,(\log n)^{1-\epsilon},\quad p\text{ prime}\right).
 \tag{1}
\]
More generally, for a prescribed function \(1\le b(n)=o(\log n)\), on a density-one set of rows one can clear all primes through \(n+b(n)\sqrt n\) with
\[
        c\ll \sqrt n\left(\frac{\sup_{n/2\le j\le2n}b(j)}{\log n}\right)^2 .
 \tag{2}
\]
Thus the menu in (2) is smaller by a factor tending to zero than simply allotting one shift per prime using a short-interval prime bound. There is also a constant-scale form: for each \(\delta>0\), for all sufficiently large fixed \(Z\) there is a constant \(\eta_\delta>0\), independent of \(Z\), such that a set of rows of lower natural density at least \(1-\delta\) admits a squarefree \(c\le\sqrt{2n}/Z\) clearing every prime through \(n+\eta_\delta Z^{-1/3}\sqrt n\log n\).

## Square-depth elimination of resonant consecutive-gap factors

Work on \(X/2\le n\le X\), with shifts in \([1,B]\), where \(B\le\sqrt X/Z\), and primes \(n<p\le n+b\sqrt X\) with \(1\le b=O(\log X)\). Here either \(Z\to\infty\), or \(Z\) is a sufficiently large fixed constant. Consider a triple of rows \(n,n+a,n+a+j\) with the same square owner \(p\), positive gaps and \(a+j\le W\), where \(W\) is at most polylogarithmic. Each of its three shifted values can use a different shift. The two transfer polynomials \(F,G\), cleared in primitive integral form, prescribe rational target values \(c_1/c_0,c_2/c_1\) to consecutive factor blocks. A common root modulo \(p^2\) is the physical starting row \(n\).

Use the [common-root structure for adjacent factorial blocks](factorial-adaptive-moving-shift-menus.md#square-depth-removing-the-rank-loss-even-at-resonant-gaps). If \(L\) is the primitive gcd with positive leading coefficient \(d\), it is constant, linear, or an irreducible imaginary quadratic. In brief, any two different common roots would have the same real part and modulus, because the difference of their squared distances to the successive integer factor centers is affine in the center and would otherwise have to vanish in both disjoint blocks. Derivatives have their roots in disjoint real intervals, so repeated common roots are impossible. The coefficient \(d\) divides both reduced denominators. For each prime dividing \(d\), the necessary denominator divisibilities in \(c_1/c_0\) and \(c_2/c_1\) add, giving \(d^2\mid c_0\), hence \(d\le\sqrt B\).

A linear \(L(n)\) is nonzero and too small to be divisible by \(p^2\), since its root has modulus \(O(W+B)\). For a quadratic write \(L(T)=dT^2+A T+C\) and let \(\Delta\) be its negative discriminant. Its nonreal roots have modulus \(O(W+\sqrt B)\) and imaginary part at most \(\sqrt B\), by the consecutive-product root bound in a block of length at least two. Thus \(|\Delta|\le4B^2\). Uniformly for the indicated near-endpoint primes,
\[
          \frac{L(n)}{p^2}
          =d+O\!\left(\frac{d(b\sqrt X+W+\sqrt B)}{X}
                      +\frac{d(W+\sqrt B)^2}{X^2}\right)=d+o(1).
\]
If \(p^2\mid L(n)\), the quotient must therefore be exactly \(d\). But then
\[
                  (2dn+A-2dp)(2dn+A+2dp)=\Delta .
\]
The second factor has magnitude \(\gg dX\), and the first is a nonzero integer, whereas \(|\Delta|\le4B^2\le4X/Z^2\). This is impossible. In contrast to the generic nonmonic quadratic case, the near-endpoint restriction squeezes the quotient to exactly \(d\), so no Pell-type residual cases remain.

By Gauss's lemma \(F/L\) and \(G/L\) are primitive integral polynomials with nonzero resultant. At an actual triple they share the starting residue modulo \(p\), since \(p^2\nmid L(n)\). Their roots belong to the root lists of the original blocks, within \(B^{1/a}\) and \(B^{1/j}\) of their respective factor centers. Their leading coefficients have magnitude at most \(B\), so their resultant has log height
\[
                        O(aj\log(2W)+(a+j)\log(2B)).
\]
The Vandermonde evaluation argument charges at least one unit of its \(p\)-valuation per distinct physical start. If a complementary polynomial is constant, it is a primitive unit and contributes no actual triple. This treatment includes short gaps; no gap-dependent deletion is needed.

## One padded box count over the whole prime band

Let \(k\asymp B\) be the number of positive squarefree shifts in \([3,B]\). Call a row bad if every one of them has a square owner in the tested prime range; choose one such owner for each shift on every bad row. For large \(X\), no prime \(p\le n\) is an owner: either \(p\nmid c\) or, if \(p\mid c\), squarefreeness of \(c\) and \(p\le B<n/2\) give valuation exactly one in \(n!+c\). Thus the chosen primes satisfy \(p>n\). A given \(p\) cannot occur at one row for two distinct shifts, as their difference is smaller than \(p^2\).

For each prime the selected complements \(s=p-1-n\) lie in \([0,D]\), with \(D=\lceil b\sqrt X\rceil\). The [padded sliding-box inequality](factorial-prime-power-resultant-aperture.md#2-count-consecutive-triples-with-their-full-box-weight) bounds total incidences \(I\) by \(2M(D+W)/W\) plus the number of triples of span at most \(W\), where \(M=O(X/\log X)\) counts available primes. Reversing complements gives physical row gaps as above. For each gap pair and each of at most \(k^3\) label lists, sum the resultant valuation charges over \(p\asymp X\). The resulting triple bound is
\[
                O\!\left(\frac{k^3}{\log X}
                           [W^4\log(2W)+W^3\log(2B)]\right).
\]
As \(I\) is \(k\) times the number of bad rows, the bad proportion is at most an absolute constant times
\[
         \frac{bZ}{W\log X}
        +\frac{W^4\log(2W)}{Z^2\log X}
        +\frac{W^3}{Z^2}
        +\frac1{k\log X}.
 \tag{3}
\]
No distribution of primes in short intervals and no endpoint averaging is used here.

For (2) take \(u=\log X/b\to\infty\), \(Z=u^2\), and \(W=\lfloor u^{6/5}\rfloor\). All terms in (3) tend to zero since \(u\le\log X\). On each dyad take \(b\) to be the supremum of the given width multiplier there; relating that dyad to \(n\) gives (2). For (1) take \(b=(\log X)^{1-\epsilon}\), \(Z=(\log X)^\beta\), and \(W=\lfloor(\log X)^w\rfloor\), with
\[
             \max(0,\beta-\epsilon)<w<
                       \min(2\beta/3,(2\beta+1)/4).
\]
Such \(w\) exists exactly under the displayed strict bound on \(\beta\). The three leading terms of (3) tend to zero. Summing the dyadic exceptional counts proves density one.

For the constant-scale version take \(W=\lfloor w_0 Z^{2/3}\rfloor\) with \(w_0\) sufficiently small depending on \(\delta\), \(Z\) sufficiently large, and \(b=\eta_\delta Z^{-1/3}\log X\). The third term of (3) is as small as desired by the choice of \(w_0\), then the first is made small by \(\eta_\delta\). The second and fourth tend to zero for fixed \(Z\), giving the claimed lower density after summation over dyads.

## Arbitrary families of interior slopes on the same rows

There is a simultaneous form, with no rationality or Diophantine hypothesis on the slopes. On each dyad \(X/2\le n\le X\) one may choose \(r_X\) real slopes \(\lambda_j\ge1\), possibly depending on the dyad. Test all the bands
\[
                   |p-\lambda_j n|\le b_X\sqrt n .
\]
Include the slope 1 if the initial band up to \(n+b_X\sqrt n\) is wanted. Let \(Z\ge1\), \(B=\lfloor\sqrt X/Z\rfloor\), \(k\asymp B\) be as above, and take \(W\) growing at most polylogarithmically. If \(B\) tends to infinity at least as a small fixed power of \(X\), then the upper bound for the proportion of rows where **every** menu shift has a square owner in at least one band is
\[
 O\!\left(
        \frac{r_X b_X Z}{W\log X}
       +\frac{\sum_j \lambda_j}{k\log X}
       +\frac{W^4\log(2W)}{Z^2\log X}
       +\frac{W^3}{Z^2}\right)+o(1).
 \tag{4}
\]
In particular suppose \(1\le b_X\), \(r_Xb_X=o(\log X)\), and the slopes are bounded by a fixed power of \(\log X\). Taking \(u=\log X/(r_Xb_X)\), \(Z=u^2\) and \(W=\lfloor u^{6/5}\rfloor\) gives density-one clearance of all the bands on the **same chosen** positive squarefree shift of size \(O(\sqrt X/u^2)\). For example, one can use the first \(\lfloor(\log X)^a\rfloor\) integer slopes with widths \(\sqrt n(\log X)^b\) for any fixed \(a,b\ge0\) with \(a+b<1\). These clearances are still bands, not a clearance of the intervening primes.

**Arithmetic for the interior triples.** The near-endpoint size argument for a quadratic common factor \(L\) no longer applies when \(p/n\) varies. Instead discard the sparse set of physical triples with \(p^2\mid L(n)\). As in the [adaptive-band quadratic analysis](factorial-adaptive-moving-shift-menus.md#square-depth-removing-the-rank-loss-even-at-resonant-gaps), a nonconstant common factor requires both gaps \(\le K_0=O(1+\log B/\log\log(3B))\). For fixed gaps and first ratio, each root of the first transfer polynomial determines the second ratio, giving \(O(B^2 K_0^3)\) exceptional gap-and-ratio patterns. Linears cannot be owned to square depth at physical rows. For an imaginary quadratic \(L(n)=d n^2+A n+C=\nu p^2\), \(p>n\asymp X\) implies \(1\le\nu\ll d\); also \(d\le\sqrt B\) and \(0<|\Delta|\ll B^2\).

For each fixed \(\nu\), use the norm equation \((2dn+A)^2-4d\nu p^2=\Delta\). If \(4d\nu\) is a square, the difference-of-squares factorization gives \(O(\tau(|\Delta|))\) pairs. Otherwise in the real quadratic field, there are \(O(\tau(|\Delta|))\) integral ideals of norm \(|\Delta|\). Each has \(O(1)\) generators of the form \(2dn+A+p\sqrt{4d\nu}\) on the dyad: the positive real embedding is \(\asymp dX\), and real values of successive positive units are separated by at least the golden ratio. Thus each pattern gives \(O_\varepsilon(d B^\varepsilon)\) square exceptions. In total these remove \(O_\varepsilon(B^{5/2+\varepsilon} K_0^3)=o(kX)\) incidences of triples, independent of the slope choices and of \(r_X\). All other triples use the nonzero complementary resultant as before, with at least a one-unit valuation charge per distinct physical start.

**Separate boxes, shared arithmetic charge.** For a failed row choose one owner, in one band, per menu shift. For each pair (prime, band) box its list separately. For slope \(\lambda_j\), the eligible row interval at a fixed prime has length \(O(b_X\sqrt X/\lambda_j+1)\); the primes to consider are \(O(\lambda_j X/\log X)\). Summing the available-prime terms in the padded box inequality yields the first two terms of (4) after division by \(kX\). There is no multiplier \(r_X\) in the arithmetic terms: for any fixed gap-and-ratio pattern a physical starting residue at \(p\) is charged at most once, since each chosen witness at its physical row was assigned to just one band and a prime cannot own two shifts of the menu at that row. The exceptional triples are pooled in the same way. Dividing the resulting incidence bound by \(k\) proves (4). All primes at most the row are again harmless for the selected squarefree shift.

## Most menu shifts work on almost every tested row

The bounds (3) and (4) in fact control the bad fraction over **all row–shift labels**, not merely the proportion of rows on which every shift fails. Choose one owner for every label that fails, even when another label on that row is clear, and use precisely the same boxes. The incidence count is now the total number of failed labels. The assignment still has at most one shift per physical \((p,n)\), and all resultant and Pell-exception multiplicities are unchanged. Dividing by \(kX\) therefore gives the stated bounds for the overall label fraction.

Whenever the right side tends to zero, Markov's inequality gives that, for all but \(o(X)\) rows of the dyad, all but \(o(k)\) menu shifts are clear, with the exceptional proportion uniform after taking a square root of the total bound. For the constant-scale version one can tune the constants to make both exceptional proportions less than any prescribed positive constant. This does **not** single out any fixed shift: a fixed sparse subcollection of the growing menu could still contain all the persistent exceptions.
