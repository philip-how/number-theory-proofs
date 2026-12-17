# The exact branch for twin-prime same-row factorial squares

*AI-assisted proof note. This is a bound on complements for controlled actual phases, not a universal exclusion of twin square divisors.*

Fix a nonzero shift c and two actual square owners p, q=p+2 of one physical row n!+c, with n<p and complement s=p-1-n. Put B=(-1)^s c s!, D=(s+1)(s+2), and let integers α,β represent the respective actual reflected Wilson-harmonic phases. The same-row Hermite identity with minimal denominator E=4 gives
\[
4DB\equiv G_s(p)\pmod{p^2q^2},\quad
 G_s(T)=D(T+2)^2[1+(\alpha-1)T]+T^2[1+(\beta+1)(T+2)].
\]
Call \(4DB=G_s(p)\) the exact branch. It depends on the chosen representatives: a shift of β by q changes the quotient by 1. Therefore there is no assertion that exact is excluded with unrestricted representatives. For controlled integer representatives, absence of exact gives \(p\ll_c ((s+2)!)^{1/4}\), for example when \(|\alpha|,|\beta|\le s^K\) with any fixed K: either \(p\) is polynomial in s or \(|G_s(p)|\le p^2q^2/2\) and \(4|DB|\ge p^2q^2/2\).

## Elementary exact exclusions

If β is odd, \(G_s(p)\) is odd (D even, p,q odd), excluding exact. For large twin primes \(p\equiv2,\ q\equiv1\bmod3\), exact additionally requires β≡1 mod 3 when s is not 0 mod 3, and α+β≡0 mod 3 when s is 0 mod 3. More generally \(D\mid[1+(\beta+1)q]\), so any odd prime \(r<p\) with \(r\mid D\) dividing \((\beta+1)(2\beta+3)\) excludes exact (the resulting residue for q is either impossible or q≡2 mod r, making p divisible by r).

At critical phases α=β=0, set \(X=p+1\). Then
\[
G_s(p)=(1-D)(X^3-3X)+2(D+1).
\]
Thus exact requires \(D-1=s^2+3s+1\) to have no prime divisor \(r\le s\): D−1 is odd, and for such r the left side \(4DB\) vanishes while the right is 4. Split primes in \(\mathbb Q(\sqrt5)\) force two forbidden s residues each (apart from r=5), and by the ordinary large sieve there are \(O(\sqrt S\log S)\) possible exact complements \(S\le s\le2S\) in this critical pair.

## Generic fixed phase pairs, with an absolute sieve bound

The same \(O(\sqrt S\log S)\) bound holds for all fixed integer pairs except possibly \((\alpha,\beta)=(2,-2)\), and uniformly when the two phases have polynomial size in S. The other exceptional functional pair \((1,-1)\) is already killed by β odd.

For the generic proof, view \(G_s(T)=0\) as \(D_s=f(T)\) for
\[
 f(T)=-\frac{T^2[1+(\beta+1)(T+2)]}{(T+2)^2[1+(\alpha-1)T]},
 \qquad D_s=(s+1)(s+2).
\]
In characteristic zero, f has degree three except at \((1,-1),(2,-2)\). Its numerator and denominator have no common factor at T=0 or T=−2. If their linear factors coincide (or both disappear), \((\alpha-1)(2\beta+3)=\beta+1\). This forces \(2\beta+3=\pm1\), because it divides β+1 and their gcd is 1, giving exactly those exceptions. In characteristic \(r>3\), the same degree and coprimality hold whenever \(r\nmid (\alpha-1)(2\beta+3)-(\beta+1)\). Also remove primes dividing the nonzero integer \(2\beta+3\).

Over \(\overline{\mathbb F}_r(U)\), the rational covers \(D_s=U\) and \(f(T)=U\) have degrees 2 and 3 and are separately irreducible: their function field degrees are the respective degrees of the rational maps. The compositum degree is divisible by both 2 and 3 and at most 6, so the base-changed cover \(G_s(T)=0\) over the s-line has geometric degree three and is geometrically irreducible. At \(U=0,T=0\), f has ramification index two, since the numerator there has exact vanishing order two and denominator value 4. The quadratic cover \(D_s=U\) is unramified over U=0 (roots s=−1,−2 with nonzero derivatives), so the degree-three cover retains this simple ramification and its geometric permutation group contains a transposition. Transitivity then implies geometric group \(S_3\); hence its arithmetic group is also \(S_3\).

One can count root-free residue classes using only Hasse–Weil. Remove finitely many branch/leading-coefficient values of s, bounded in terms of the fixed bidegrees only. The degree-three curve of one root and the degree-six curve of ordered pairs of distinct roots are both geometrically irreducible, the latter because \(S_3\) acts transitively on ordered distinct pairs. Their smooth projective completions have uniformly bounded genera (degree≤6 covers of the projective line with bounded branch set, tame in characteristic r>3). Consequently each of these two affine curves has \(r+O(\sqrt r)\) points, with absolute constant, after discarding the bounded number of exceptional fibers. If \(R(s)\) is the number of distinct rational roots at a good s, then \(\sum_s R(s)=r+O(\sqrt r)\) and \(\sum_sR(s)(R(s)-1)=r+O(\sqrt r)\). A separable cubic has R=0,1,3, so exactly \(r/3+O(\sqrt r)\) residue classes have no root. This is the cubic finite-field Chebotarev count in elementary form.

For \(S\le s\le2S\), an exact branch can occur only when \(G_s(T)\) has a root modulo every prime \(r\le \sqrt S\), since \(r\mid B\). For all large good primes this misses a fixed positive proportion of s residues. The number of bad primes is \(O(\log(2+|\alpha|+|\beta|))\), so there remain \(\gg\sqrt S/\log S\) good primes uniformly for polynomially bounded phases. For completeness, if a set \(A\subset[S,2S]\) misses at least a constant fraction of residue classes modulo r, Parseval with uniform denominator r and Cauchy–Schwarz give \(\sum_{b=1}^{r-1}|\sum_{s\in A}e(bs/r)|^2\gg |A|^2\). Sum these inequalities and use the ordinary additive large sieve with Q=\(\sqrt S\) to upper-bound the sum by \(O(S|A|)\). This proves \(|A|\ll\sqrt S\log S\).

For the remaining exceptional pair \((2,-2)\), \(G_s(p)=(p+1)[D(p+2)^2-p^2]>0\), so exact is impossible if \(B<0\). In particular positively shifted ODD physical rows n yield odd s and B<0, eliminating the exceptional pair for those rows, not merely for prime n. Thus for positive fixed c and odd rows, simultaneously for all phase pairs \(|\alpha|,|\beta|\le S^{1/4-\epsilon}\), all but \(O_\epsilon(S^{1-2\epsilon}\log S)\) complements in \([S,2S]\) have no exact twin branch. On those complements the quartic factorial-scale cutoff follows. This is a complement-count theorem for controlled representatives, not a universal twin-gap cutoff or a singleton proof.


## Removing the remaining exceptional phases on density-one complements without parity assumptions

At \((\alpha,\beta)=(2,-2)\), exact gives
\[
4DB=(p+1)(Dq^2-p^2),\qquad q=p+2.
\]
The right side is positive and at least \((D-1)p^3\), so \(\log(p+1)\le(\tfrac13+o(1))s\log s\). For any odd prime \(r\le s\) with \(\left(\frac{D}{r}\right)=-1\), both p and q are r-units and \(Dq^2-p^2\) is an r-unit. Thus \(v_r(p+1)=v_r(4DB)\ge v_r(s!)\).

Uniformly for \(s\in[S,2S]\), fix \(2/3<\delta<1\) and write \(Y=S^\delta\). Set
\[
T(s)=\sum_{3\le r\le Y}\frac{\log r}{r}
      \left(\frac{(s+1)(s+2)}r\right)
\]
over odd primes. Its second moment in this interval is \(O_\delta(1)\). To check this, the complete untwisted sum of the quadratic character polynomial is −1 for each prime. The additive twists are at most \(2\sqrt r\) for nonzero additive frequency, by the [classical Weil bound for Kloosterman sums](https://doi.org/10.1073/pnas.34.5.204): count solutions to \(y^2=(s+1)(s+2)\) and parametrize \((2s+3)^2-(2y)^2=1\) by \(t\in\mathbb F_r^\times\), giving additive argument \((t+t^{-1}-6)/4\). For distinct r,u, CRT and additive completion over \([S,2S]\) therefore give the mean product of their two character polynomials as \(1/(ru)+O(\sqrt{ru}\log(ru)/S)\). The diagonal weights have finite total square; the off-diagonal complete-mean contribution is bounded by \((\sum_r\log r/r^2)^2\), and the off-diagonal error is
\[
 \ll \frac{\log S}{S}
 \left(\sum_{r\le Y}\frac{\log r}{\sqrt r}\right)^2
 \ll S^{\delta-1}\log S.
\]
All sums are over odd primes. This proves the asserted second moment.

The weight of primes \(r\le Y\) with \(r\mid D\) is \(O(\log\log S)\), by splitting at \(\log S\); above that cutoff \(\sum_{r\mid D}\log r/r\le\log D/\log S=O(1)\). The total prime weight through Y is \((\delta+o(1))\log S\). Outside \(O_\delta(S/(\log S)^2)\) values of s, the second moment ensures \(|T(s)|\le\eta\log S\) for any chosen small fixed \(\eta>0\). Thus the negative-symbol primes have weight at least \((\delta/2-\eta+o(1))\log S\). Using \(v_r(s!)\ge s/r-1\) and \(\sum_{r\le Y}\log r=O(Y)=o(s\log s)\) shows
\[
\log(p+1)\ \ge\sum_{\substack{r\le Y\\(D/r)=-1}}v_r(s!)\log r
\ \ge(\delta/2-\eta+o(1))s\log s,
\]
which contradicts the cubic upper exponent if \(0<\eta<\delta/2-1/3\).

Combining with the generic sieve, for either sign of fixed c and any physical row parity, all but
\[
O_\epsilon\bigl(S^{1-2\epsilon}\log S+S/(\log S)^2\bigr)
\]
complements in \([S,2S]\) have no exact branch simultaneously for all controlled integer phase pairs \(|\alpha|,|\beta|\le S^{1/4-\epsilon}\). The nonexact Hermite congruence then forces \(p\ll_c((s+2)!)^{1/4}\) on the rest. This remains conditional on the controlled phase screen, not on an unproved distribution of true phases; the character averaging here concerns only the explicit deterministic polynomial \((s+1)(s+2)\) as the complement s varies.
