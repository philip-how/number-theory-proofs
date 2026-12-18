# Every exponent progression has recurring ordinary squares for signed pure-power shifts

*AI-assisted proof note using the independent kernel-checked \(abc\) theorem. The deduction below has not itself been formalized. This excludes eventual all-squarefreeness on every progression for these shifts; it does not exclude infinitely many squarefree values.*

Fix \(A\ge2\), \(u\ge0\), a sign, and an exponent progression \(n\equiv a\bmod R\), \(R\ge1\). For every \(k\ge1\) there are infinitely many distinct odd primes \(p\), non-Wieferich to base \(A\), for which a subprogression satisfies
\[
                         v_p(A^n\pm A^u)=k.
\]
These primes may be chosen above any finite bound. The assertion includes **both \(2^n+1\) and \(2^n-1\) on every exponent progression**, with no restriction on its small prime factors or on the residue class. Moreover any finite list of signed pure-power tests, possibly in different bases and with fixed exponent offsets, can be satisfied simultaneously on one subprogression using distinct fresh primes. Taking a list of consecutive offsets forces arbitrarily long runs in which every term has a square divisor.

The input is the ordinary statement \(z\ll_\epsilon\operatorname{rad}(xyz)^{1+\epsilon}\) for coprime positive integers \(x+y=z\), specifically \(\texttt{OAI.NumberTheory.ABC.abc.variants.lt_constant_mul}\) in [Sutherland's independent verification report](https://math.mit.edu/~drew/abc/#classicalabc). The use of \(abc\) to find non-Wieferich primes via valuation-one factors of a binomial is classical; see [Silverman, *Wieferich's criterion and the abc-conjecture*](https://doi.org/10.1016/0022-314X(88)90019-4). Here the additional step is exact lifting inside an arbitrary prescribed exponent progression.

## Every sufficiently large row has fresh ordinary factors

For \(m=n-u>0\) let \(N=A^m\pm1>0\) and \(S=\prod_{v_p(N)=1}p\). From \(abc\) applied to the coprime triple \(1,A^m,N\) in the appropriate order,
\[
 N\ll_{\epsilon,A}\operatorname{rad}(N)^{1+\epsilon},\qquad
 \operatorname{rad}(N)\le S\sqrt{N/S}.
\]
Thus for every fixed \(0<\epsilon<1\),
\[
 S\gg_{\epsilon,A}N^{(1-\epsilon)/(1+\epsilon)}.
\]
Consequently for every sufficiently large \(m\), at least one valuation-one prime of \(N\) lies outside any given finite set. Such an odd \(p\) is automatically ordinary for base \(A\). For a minus sign, if \(p\) were Wieferich then the order modulo \(p^2\) would equal the order modulo \(p\), making \(p^2\mid A^m-1\). For the plus sign, the same observation applied to \(2m\), and coprimality of \(A^m-1\) and \(p\), gives \(p^2\mid A^m+1\) in the Wieferich case, again impossible. The fixed factor \(A^u\) never affects these valuations.

Take \(n_0\) sufficiently large inside the starting progression, and choose such a fresh \(p\) including \(p\nmid R\). Write \(d=\operatorname{ord}_p(A)\) and put \(L=\operatorname{lcm}(R,d)\). Then \(A^L\) generates the cyclic principal-unit quotient \((1+p\mathbb Z_p)/(1+p^{k+1}\mathbb Z_p)\): \(d\) is prime to \(p\) and the order rises by a factor \(p\) at every lift for an ordinary prime. On rows \(n=n_0+Lt\) the residue \(A^{n-u}\) stays tame, while its lift runs through every lift of that tame residue modulo \(p^{k+1}\). Exactly \(p-1\) classes of \(t\bmod p^k\) have the desired valuation \(k\) (one class modulo \(p^{k-1}\), with the next vanishing sub-class deleted). Select any one. Its resulting subprogression preserves all constraints already encoded in the starting \(R\). Iterating over a finite menu yields simultaneous exact valuations at distinct primes. Offsets in the exponent merely change the prescribed residue when choosing an initial row.

## Logarithmically many distinct witness primes, and a general-shift alternative

There are in fact \(\gg_{A,R,c}\log Y\) distinct such witness primes \(p\le Y\) for each pure-power test and fixed progression, for every sufficiently large \(Y\). The counting mechanism also applies to a general shift \(A^n+c\), but then gives a dichotomy rather than square recurrence unconditionally.

For fixed \(c\ne0\), divide out \(\gcd(A^n,c)\), which is eventually constant, and apply \(abc\) to the coprime triple for \(A^n+c\) (reversing the addition for negative \(c\)). The radicals of the fixed constants are harmless, so the product of the valuation-one primes is \(\gg_{\epsilon,A,c} (A^n+c)^{(1-\epsilon)/(1+\epsilon)}\). Taking, for example, \(\epsilon=1/3\), the sum of its logarithms over these primes is \(\gg_A n\). Discarding the finitely many primes dividing \(2AcR\) costs only \(O_{A,c,R}(1)\) per row.

Sum these logarithmic weights over all rows in the given progression with \(T/2\le n\le T\). The resulting incidence weight is \(\gg_{A,R} T^2\). For a small order \(d=\operatorname{ord}_p(A)\le\gamma T\), the primes of exact order \(d\) all divide \(A^d-1\), with total logarithmic weight at most \(d\log A\). At each such prime all tame hits of \(A^n+c\) are in one residue class modulo \(d\); even without the starting progression there are at most \(T/d+1\) rows to charge. Summing over \(d\le\gamma T\) gives \(O_A(\gamma T^2)\); take \(\gamma>0\) fixed sufficiently small, depending on \(R\). The remaining incidence weight is still \(\gg T^2\). Every remaining prime can appear only \(O(1/\gamma)\) times and has \(\log p\le T\log A+O_c(1)\), since it divides an actual row. Thus there are \(\gg T\) distinct valuation-one witnesses with orders exceeding \(\gamma T\). Taking \(T\) comparable to \(\log Y/\log A\) from below keeps every prime at most \(Y\).

In the pure-power case all these primes are ordinary and each lifts to any exact prescribed depth on a subprogression. For a general \(c\), split the valuation-one witnesses according to \(A\)-ordinariness. Either the ordinary witnesses perform the same exact lifting, or (if the ordinary subset is too small) there are \(\gg\log Y\) actual \(A\)-Wieferich primes with \(\operatorname{ord}_p(A)\gg\log Y\) and with \(c\) **ordinary** at the same primes. The latter assertion holds because modulo \(p^2\) a unit \(A\) that is Wieferich belongs to the Teichmüller subgroup. If \(-c\) also belonged to it, the tame equality \(A^n\equiv-c\bmod p\) would lift automatically to \(p^2\), contradicting the observed exact valuation one. In particular, *if a progression for fixed \(+3\) had no ordinary square witness*, it would force at least this many true base-2 Wieferich primes, ordinary for 3, carrying actual tame hits in that progression. This alternative does not presently give a contradiction.

Nothing here proves squarefree infinitude for a fixed shift; it constrains the complementary possibility of eventually all squarefree values on a progression.


## Polynomial exponents and reduced prime-input progressions

The same idea works for \(A^{F(n)}\pm A^u\) with an integer polynomial \(F\) tending to \(+\infty\), provided \(f=F-u\) has a rational root \(\rho\) of multiplicity \(\nu\). In every starting progression there are subprogressions enforcing valuation \(1+\nu b\) for any \(b\ge1\), at arbitrarily large ordinary primes. If the starting progression is reduced and additionally \(f(0)\ne0\), the resulting progressions can be kept reduced; hence the conclusion even holds along infinitely many **prime inputs** in each starting prime progression. For example this applies at prime inputs to \(2^{n^2-1}+1\). It does not apply to the prime-exponent case \(2^n+1\) itself.

Indeed take a large \(n_0\) in the chosen progression, prime if desired, and choose a fresh valuation-one ordinary prime of \(A^{f(n_0)}\pm1\) by the same simple-part bound. Exclude the finitely many primes dividing the denominator of \(\rho\) or the numerator or denominator of the nonzero value at \(\rho\) of \(f(X)/(X-\rho)^\nu\), and exclude primes dividing the starting modulus \(R\). Put \(d=\operatorname{ord}_p(A)\) and retain \(n\equiv n_0\bmod \operatorname{lcm}(R,d)\) so that the tame condition is unchanged. This modulus is prime to \(p\). Independently impose \(n\equiv\rho+p^b\bmod p^{b+1}\); this gives \(v_p(f(n))=\nu b\). For an ordinary \(p\) at a tame row, LTE gives
\[
                      v_p(A^{f(n)}\pm 1)=1+v_p(f(n)),
\]
by applying it to \(A^{2f(n)}-1\) and noting that the other sign is a unit. If \(n_0\) is a sufficiently large prime with \(f(0)\ne0\), then \(n_0\nmid d\) because \(d\mid 2 f(n_0)\) and \(f(n_0)\equiv f(0)\bmod n_0\). Thus the pinned class is reduced modulo \(d\) as well as \(R\). The rational root is nonzero and its reduction is a unit after excluding finitely many more \(p\), so the new \(p\)-power condition is also reduced. Dirichlet now gives infinitely many prime inputs in the refined progression. The same refinement works successively for a finite menu satisfying these hypotheses.
