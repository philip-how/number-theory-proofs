# Pell-unit fibres and a quasipolynomial discriminant bound for actual factorial projections

AI-assisted proof note, 22 December 2026. All statements below are unconditional. The bounds concern the discriminant of a factorization of an **actual** shifted factorial, not an arbitrary modeled cofactor. The proof does not show that such a factorization cannot have a square owner.

Fix a nonzero signed squarefree integer \(c\), \(C=|c|\), \(s=\operatorname{sgn}(c)\), and let \(F_n=n!/C\) for large integers \(n\). For any positive integral factorization
\[
                  xy=F_n+s,\qquad L=x+y,
\]
write \(L^2-4s=D w^2\), with \(D>1\) squarefree. For large \(n\) this is nonsquare because \(L\) is large and \(L^2-4s\) lies strictly between consecutive squares. Take \(x\le y\) by interchanging the factors as necessary.

**Theorem.** Fix \(0<\epsilon<1\) and \(0<k<2\). On a density-one set of rows \(n\), **every** such factorization with
\[
 x\le\exp(n^{1-\epsilon}), \qquad x^2\ne s
\]
satisfies
\[
                   D>\exp\!\left(k\frac{(\log n)^2}{\log\log n}\right).       \tag{1}
\]
The condition \(x^2\ne s\) excludes only the trivial factor \(x=1\) in the positive-shift case. Applied with \(xy=p^e Q=F_n+s\), \(e\ge2\), this covers all actual exterior prime-power owners with moderate smaller factor, including \(p^e\le\exp(n^{1-\epsilon})\) and also small-cofactor factorizations at very large prime height.

This bound on \(D\) has no smoothness assumption. It is distinct from the [quadratic norm-field obstruction](factorial-valuation-vector-sieve-and-quadratic-norms.md), which allows arbitrary norm elements but either a polynomial field height or a quasipolynomial height with smoothness. Here the new input is the exact Pell trace of the factorial factorization and the resulting sparse fibres at each discriminant.

## 1. Same-discriminant separation by the factorial anchor

For each row and factorization define
\[
          \lambda_n=\frac{L_n+w_n\sqrt D}{2}>1,\qquad
          {\rm N}\lambda_n=s.
\]
It is an algebraic integer unit by its monic polynomial \(T^2-L_nT+s\). Since \(\lambda_n+s/\lambda_n=L_n\), there is an exact identity
\[
               x_n\lambda_n=F_n+E_n,\qquad
               E_n=x_n^2+s-sx_n/\lambda_n,\qquad |E_n|\le3x_n^2.
\]
Suppose two rows \(n<m\) have the same \(D\), possibly with different factorizations, and put
\[
             A=F_m/F_n=\prod_{n<j\le m}j,\qquad
             U=\lambda_m/\lambda_n,\qquad M=\max(x_n,x_m).
\]
Assume \(M^2=o(F_n)\). The unit \(U\) has norm one; its conjugate is \(U^{-1}\). The algebraic integer
\[
           R=A x_n-x_m U
             =\frac{x_n(AE_n-E_m)}{F_n+E_n}
\]
is nonzero. Indeed if \(R=0\), the positive unit \(U\) would be rational and of norm one, hence \(U=1\). Then \(L_m=L_n\), \(x_m=A x_n\), and multiplication of the factors gives
\[
 F_m+s=A x_n(L_n-Ax_n)
       =A(F_n+s)-A(A-1)x_n^2.
\]
Using \(F_m=AF_n\) and \(A>1\) forces \(A x_n^2=s\), impossible.

The first embedding has absolute value \(O(Ax_n M^2/F_n)\). Also
\[
 |\bar R|=|A x_n-x_m U^{-1}|
              \ll A x_n+\frac{x_m^2}{A x_n},
\]
from the exact identity for \(x_i\lambda_i\) and \(M^2=o(F_n)\). Thus
\[
        1\le |{\rm N}R|\ll \frac{A^2 M^4}{F_n}.          \tag{2}
\]
In particular, if \(n,m\in[X,2X]\) and their smaller factors are at most \(\exp((2X)^{1-\epsilon})\), then \(\log M=o(X\log X)\). Since \(\log A\le(m-n)\log(2X)\) and \(\log F_n=(1+o(1))n\log n\), (2) forces
\[
                   m-n\ge(1/2-o(1))n.
\]
All constants and the small error here are uniform in the factor pairs and in \(D\). There are therefore at most an absolute bounded number of different rows in a dyad for each such \(D\), irrespective of its size or of the number of factorizations at a single row.

## 2. The conductor inventory from small actual factors

At any prime \(q\le n\), sufficiently large \(n\) gives \(q\mid F_n\). Both \(x,y\) are \(q\)-units, since \(xy=F_n+s\). The exact identity
\[
              L^2-4s=(x-y)^2+4F_n
\]
shows that for odd \(q\le n\) with \(q\nmid x^2-s\), the discriminant parameter \(D\) is a nonzero quadratic residue: \(xy\equiv s\), so \(x-y\not\equiv0\pmod q\). Thus its primitive quadratic character \(\chi_D\) has value \(+1\) at every such prime.

We count possible \(D\)'s in a whole dyad, each of which has at least one witnessing proper factorization with smaller factor at most \(\exp((2X)^{1-\epsilon})\). Put \(l=\log X,\ \ell=\log\log X\). Fix a constant \(k'\) with \(k<k'<2\), and inventory all \(D\le Q_0=\exp(k'l^2/\ell)\), which covers the bound needed in (1) for large \(X\). For each candidate choose a single witnessing factorization. The exceptional prime set for its \(\chi_D\) has product dividing \(|x^2-s|\ne0\), of log size \(O_\epsilon(X^{1-\epsilon})\).

Choose small fixed \(\eta,\gamma>0\) such that
\[
       \eta<\epsilon,\qquad b=\frac{k'/2+\gamma}{1-\eta}<1,
                   \qquad j=\lceil b l/\ell\rceil .
\]
Form the products of \(j\) distinct rational primes in \([X^{1-\eta},X]\), using all primes in this interval. Every product exceeds
\[
                \exp((k'/2+\gamma)l^2/\ell).
\]
Write \(H_0\) for the sum of reciprocals of the interval primes; by Mertens \(H_0\asymp_\eta1\). The reciprocal weight of their distinct \(j\)-products is \((1-o(1))H_0^j/j!\). Indeed in the expansion of \(H_0^j\) the weight of tuples containing a repeated prime is at most \(O(j^2 X^{-1+\eta}/H_0)\) times the full weight by the union bound. Thus the distinct-product reciprocal weight is \(X^{-b+o(1)}\), by Stirling.

Partition the range of these products into multiplicative bins of logarithmic width \(\sqrt l\); there are only a fixed power of \(l\) bins. Choose a bin with maximal reciprocal weight and let \(Z\) be its upper endpoint and \(\mathcal V\) its product set, \(V=|\mathcal V|\). We have
\[
              V\ge Z X^{-b+o(1)},\qquad
      \log Z \ge (k'/2+\gamma)l^2/\ell,\quad
      \log Z\ll l^2/\ell.                                 \tag{3}
\]

For every candidate \(D\), at most \(O(X^{1-\epsilon}/\log X)\) test primes divide its exceptional product \(|x^2-s|\). The fraction of total reciprocal weight of test products containing one of those primes is
\[
           O\big(j X^{\eta-\epsilon}/\log X\big)=X^{-c_0+o(1)}
\]
for some \(c_0>0\). Passing to the maximal-weight bin loses at most a polylogarithmic factor, and converting reciprocal weight to count loses at most \(\exp(\sqrt l)=X^{o(1)}\). Thus uniformly for every candidate,
\[
                    \sum_{v\in\mathcal V}\chi_D(v)=(1-o(1))V.       \tag{4}
\]
This uses only the actual factorial divisibility, not a hypothesis of randomness for prime residues.

## 3. Burgess Gram bound and conclusion

For distinct candidates \(D,D'\), the product of their primitive quadratic characters is induced by a nonprincipal primitive quadratic character of conductor at most \(16Q_0^2\); it may have additional primes removed by imprimitive coprimality. The classical Burgess bound, at these lengths \(Z\) strictly above the quarter-power threshold of the maximal product conductor, gives uniformly
\[
                  \sum_{m\le Z}\chi_D(m)\chi_{D'}(m)
                         \ll Z\exp(-c_1 l^2/\ell)=o(V).      \tag{5}
\]
For clarity, expand the imprimitive coprimality condition by Möbius inversion over divisors \(d\) of the additional prime product. Its divisor count is \(\exp(O(l^2/\ell^2))\) by the usual maximal-order divisor bound. For \(d\le Z^\nu\) with fixed sufficiently small \(\nu>0\), the inner length \(Z/d\) remains strictly above the quarter-power threshold in (3). Choose the fixed Burgess moment parameter sufficiently large and its conductor-loss exponent sufficiently small. This gives a saving \(\exp(-c_2 l^2/\ell)\) before the divisor count. For larger \(d\), the trivial bound \(Z/d\) gives the same type of saving; the bounded even conductor factor of a primitive quadratic character can be handled in residue classes modulo eight, and small conductors by periodicity. This proves (5). The classical Burgess inequality is the only analytic input here beyond Mertens and elementary divisor estimates.

Let \(J\) be the number of candidate squarefree parameters in the dyad. By (4) and Cauchy–Schwarz,
\[
 \begin{split}
 (1-o(1))J^2 V^2
 &\le V\sum_{m\le Z}\left|\sum_D\chi_D(m)\right|^2\\
 &\le V\big(JZ+o(V)J^2\big).
 \end{split}
\]
Absorbing the uniform off-diagonal error gives \(J\ll Z/V\le X^{b+o(1)}=o(X)\). Section 1 supplies \(O(1)\) physical rows for each of the inventoried discriminants, so there are \(o(X)\) exceptional rows in total. Summing dyadically proves (1).

This is an exact quasipolynomial lower bound for all proper subexponential-smaller-factor projections on density-one actual rows, without assuming smooth discriminants. It does not restrict the possible larger discriminants or exclude an isolated intermediate \(p^2\) factor of \(n!+c\).


## 4. Larger height for smooth associated discriminants

There is a stronger version in the smooth case. For every fixed \(\epsilon>0\) and \(A>0\), there is a sufficiently small absolute \(\kappa>0\) (it may be taken independent of fixed \(A\)) such that on density-one rows, every factorization satisfying the smaller-factor hypotheses of (1) and
\[
                         P^+(D)\le n^A
\]
has
\[
                         \log D>\kappa(\log n)^2.           \tag{6}
\]
Although (6) assumes polynomial smoothness of the field parameter, it improves the unrestricted height threshold in (1) by a factor of order \(\log\log n\) in the logarithm.

Use the same reciprocal-bin tests of Section 2, now with \(j=\lceil b l/\ell\rceil\) for any fixed \(0<b<1\), \(0<\eta<\epsilon\). In (3) replace the lower bound on \(\log Z\) by \((b(1-\eta)-o(1))l^2/\ell\); \(V\ge ZX^{-b+o(1)}\) and the individual character estimate (4) are unaltered. Inventory candidates with \(D\le\exp(2\kappa l^2)\) (the factor 2 absorbs dyadic endpoints). Products of distinct candidate characters induce primitive nonprincipal characters with conductor at most \(16\exp(4\kappa l^2)\) and largest prime factor at most a fixed power of \(X\).

Replace the off-diagonal Burgess estimate by [Chang, Theorem 5 and the remark following (0.4)](https://arxiv.org/pdf/1201.0299). With suitably chosen constants that remark provides the stronger relative saving \(\exp(-(\log N)^{1-\eta_0})\) for any fixed \(\eta_0>0\), subject to the length and smooth-conductor conditions (0.3), or sufficient (0.5). Choose \(\eta_0=1/4\). For \(d\le Z^\nu\) in the imprimitive Möbius expansion, the inner length \(N=\lfloor Z/d\rfloor\) has \(\log N\gg l^2/\ell\). If the primitive conductor exceeds \(N\), Chang's conditions hold uniformly for sufficiently small fixed \(\kappa,\nu>0\): \(\log f/\log\log f\le (2\kappa+o(1))l^2/\ell\), while \(\log P^+(f)=O_A(l)\), so also \(N>P^+(f)^{1000}\). If the conductor is at most \(N\), the Pólya–Vinogradov inequality and periodicity give the stronger \(O(\sqrt N\log(2N))\). The total small-\(d\) contribution is at most
\[
            Z\exp\!\big(-\Omega(l^{3/2}/\ell^{3/4})\big)
                    \sum_{d\mid g}\frac1d,
\]
which is \(o(V)\); here \(g\) is the extra imprimitive prime product and the reciprocal divisor sum is at most a power of \(\log(2g)=O(l^2)\).

For \(d>Z^\nu\) use the Rankin bound
\[
             \sum_{\substack{d\mid g\\d>Z^\nu}}\frac1d
                     \le Z^{-\nu/4}\prod_{q\mid g}(1+q^{-3/4}).
\]
The logarithm of the last product is \(O(l)\): split the primes at \(l^4\), using \(\sum_{q\le l^4} q^{-3/4}=O(l)\) even without prime counting, and \(\omega(g)=O(l^2)\) above that cutoff. The resulting tail also costs \(o(V/Z)\). Hence (5) with the weaker but adequate \(o(V)\) error holds. The same Gram argument gives \(J=o(X)\); the actual Pell fibre bound finishes (6).

As one example, if the smaller factor \(x\) is at most \(\exp(\kappa'(\log n)^2)\) for sufficiently small absolute \(\kappa'>0\), then on these density-one rows its projection parameter \(D\) has a prime factor exceeding \(n\). Otherwise \(D\) would divide \(\operatorname{rad}|x^2-s|\): every prime \(q\le n\) dividing \(D\) divides \(x^2-s\) by the same exact factorial congruence. This would place \(D\) within the smooth-height cutoff of (6). The example still does not eliminate a square owner, as generic associated discriminants can have large prime factors.
