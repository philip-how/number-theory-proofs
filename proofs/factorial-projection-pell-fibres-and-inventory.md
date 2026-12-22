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


## 5. Two associated discriminants, and much larger actual factors

For proper factorizations \(2\le x\le y\) with the upper bound on \(x\) used below, also put
\[
   D_+=\operatorname{sf}((x+y)^2-4s),\qquad
   D_-=\operatorname{sf}((y-x)^2+4s).
\]
Both radicands are positive nonsquares for sufficiently large \(n\), since \(y-x\to\infty\) uniformly in these ranges. The following unconditional extensions strengthen (1).

* Fix \(0<\theta<1/8\) and \(0<k<2-16\theta\). For density-one rows, every proper factorization with \(x\le F_n^\theta\) has **both** \(D_+,D_->\exp(k(\log n)^2/\log\log n)\).
* Fix \(0<\theta<1/4\) and any \(0<k<2\). For density-one rows, every proper factorization with \(x\le F_n^\theta\) has
\[
     \max(D_+,D_-)>\exp(k(\log n)^2/\log\log n).
\]
Thus the full exponent range persists for at least one of the two actual fields even for smaller factors of factorial-power size. The first assertion alone includes the entire subpower-in-\(F_n\) range with any fixed \(k<2\). Neither assertion excludes large discriminants, and neither settles isolated square owners.

### Pell fibres for both signs

For \(D_-\), let \(L=y-x>0\) and \(\lambda=(L+w\sqrt {D_-})/2\), with norm \(-s\). Then
\[
               x\lambda=F_n+E_n,\qquad
               E_n=s-x^2+s x/\lambda,\quad |E_n|\le3x^2.
\]
The ratio \(U\) between two row units still has norm one. In the nonvanishing check in §1, if \(R=0\), we get \(L_m=L_n,\ x_m=A x_n\), now forcing \(A x_n^2=-s\), again impossible. The estimate (2) holds unchanged. For either sign, and \(M\le F_m^\theta\), take \(\delta>0\) so small that
\[
                    2\delta+4\theta(1+\delta)<1.
\]
If \(m/n\le1+\delta\), then \(M^2=o(F_n)\) and the right-hand side of (2) tends to zero by Stirling, a contradiction. Thus distinct rows of the same sign and same field are separated by a fixed multiplicative factor, giving \(O_\theta(1)\) rows per dyad for each field.

### Signed weighted Gram inventory

Here is a useful variant of §2 that needs only a fixed positive mean on test primes, not nearly complete splitting. Fix \(0<a<b\le1\) and test primes \(X^a\le q\le X^b\), with weights \(u_q=\log q/(q\log X)\). Their sum \(S=b-a+o(1)\). Suppose each candidate distinct quadratic character has \(\sum_q u_q\chi(q)\ge c_0>0\) for a fixed constant. Inventory parameters \(D\le Q_0=\exp(k'(\log X)^2/\log\log X)\), where \(k'<2a\).

With \(l=\log X,\ell=\log\log X\), choose \(k'/(2a)<\beta<1\) and \(j=\lceil\beta l/\ell\rceil\). Give each product \(m\) of \(j\) distinct test primes weight \(w_m=\prod_{q\mid m}u_q\le1/m\). The total weight is at most \(T=S^j/j!=X^{-\beta+o(1)}\). The **signed** total for any candidate is
\[
 \sum_m w_m\chi(m)
     ={(\sum_q u_q\chi(q))^j\over j!}
                   +O\!\left(Tj^2\max_q u_q/S\right)\ge T e^{-O(j)}.
\]
Indeed the repeated-prime tuples have relative weight \(O(j^2\max u_q/S)=X^{-a+o(1)}\), negligible compared with \((c_0/S)^j\).

Partition products into common multiplicative bins of logarithmic width \(\ell\); there are only polylogarithmically many. Each candidate can be assigned to a bin on which its signed weighted sum is at least \(W=X^{-\beta+o(1)}\), with uniform errors. For that bin, upper endpoint \(Z\), the common weight vector has squared norm at most \(T/(Ze^{-\ell})\). As \(\log Z\ge(a\beta+o(1))l^2/\ell\), the Burgess Gram estimate (5) is valid with the same exponential saving. For \(J\) candidates assigned to that bin, Cauchy–Schwarz gives
\[
 J^2 W^2
 \le {Te^\ell\over Z}\left(JZ+O(J^2Z e^{-c l^2/\ell})\right).
\]
The off-diagonal term is absorbed, leaving \(J\le X^{\beta+o(1)}\). Summing bins gives \(o(X)\) possible fields. Together with the Pell fibre bound, this controls the exceptional rows. The same argument with Chang as in §4 also allows \(D\le\exp(\kappa l^2)\) for polynomially smooth field parameters, for sufficiently small \(\kappa\) depending on the chosen test exponents.

### Individual fields: prime-adic cost of non-splitting

For odd \(q\le X^b\), \(b<1\), and \(X\le n\le2X\), we have \(q\mid F_n\), \(q\nmid xy\) for large \(X\), and
\[
 D_+ w_+^2=(x-y)^2+4F_n,\quad
 D_- w_-^2=(x+y)^2-4F_n.
\]
If \(2v_q(x^2-s)<v_q(F_n)\), then the first radicand is a square in \(\mathbb Q_q^\times\), since \(x(x-y)=x^2-s-F_n\). Hence \(\chi_{D_+}(q)=1\). Likewise \(2v_q(x^2+s)<v_q(F_n)\) forces \(\chi_{D_-}(q)=1\) by \(x(x+y)=x^2+s+F_n\). The relevant integers \(x^2\pm s\) are nonzero for \(x\ge2\).

In both cases every exceptional prime costs at least \(v_q(F_n)/2\) in the valuation of the corresponding integer. Uniformly \(v_q(F_n)\ge (1-o(1))n/q\) on this test interval. Thus if \(x\le F_n^\theta\), the sum of \(u_q\) over exceptions is at most
\[
       {2+o(1)\over n\log X}\log|x^2\mp s|
                        \le 4\theta+o(1).
\]
The signed weighted mean is at least \(b-a-8\theta-o(1)\). Given \(k<2-16\theta\), choose \(a,b,k'\) with \(k<k'<2a\), \(b<1\), \(b-a>8\theta\). Each sign meets the inventory hypothesis, and the same-field fibre applies to both, proving the first assertion.

### Combined fields: one split prime, and the odd-valuation advantage

For every odd test prime \(q\le X\), at least one of \(x-y,x+y\) is nonzero modulo \(q\) since \(xy\) is a unit. Thus at least one of \(\chi_{D_+}(q),\chi_{D_-}(q)\) equals \(1\). In addition, the displayed radicand identities give rational norms \(-4F_n\) from \(\mathbb Q(\sqrt {D_+})\) and \(4F_n\) from \(\mathbb Q(\sqrt {D_-})\). At any odd prime where \(v_q(F_n)\) is odd, neither field can be inert. Consequently
\[
                \chi_{D_+}(q)+\chi_{D_-}(q)
                          \ge 1_{\{v_q(F_n)\text{ odd}\}}.
\]
The signed sum is nonnegative at every odd test prime, so there can be no cancellation of this odd-valuation advantage in the combined sum.

Use \(a=1-\eta,\ b=1\) for sufficiently small fixed \(\eta>0\). The weighted odd-valuation mass is \(\eta/2+o(1)\), uniformly for \(X\le n\le2X\). This is the fixed-band factorial valuation law in [the earlier valuation-mass proof](factorial-valuation-mass-pell-primitivity.md), §1; see also [Ma Yicen, Theorem 1.1](https://arxiv.org/abs/2609.37460). To pass to the common dyadic test interval, the difference between \([n^{1-\eta},n]\) and \([X^{1-\eta},X]\) has total \(\sum \log q/q=O(1)\), and replacing \(v_q(F_n)\log q/n\) by \(\log q/q\) loses \(O(1)\) in total. The fixed primes dividing \(C\) are absent for large \(X\).

At least one sign therefore has signed weighted mean \(\ge\eta/4-o(1)>0\), **independently of the size of the factors**. Choose \(\eta\) so small that \(k<k'<2(1-\eta)\). If both fields were below the claimed threshold, one of the small fields would qualify for the weighted inventory, and could occur at a bounded number of rows for its sign by the Pell fibre. Their total is \(o(X)\), proving the second assertion. The actual size condition on the factors enters here only through the fibre estimate, not the prime tests.


## 6. Stable odd prime tests and both fields without a balancing restriction

The following sharper unconditional conclusions follow by using short blocks of rows, so that a large common set of odd-valuation primes is available to **both** fields.

* For every fixed \(\theta<1/4\) and \(k<2\), on density-one rows all proper factorizations \(xy=F_n+s\) with \(x\le y,\ x\le F_n^\theta\) have **both** \(D_+,D_->\exp(k(\log n)^2/\log\log n)\). This strengthens both conclusions of §5 in the smaller-factor range.
* For every fixed \(\theta<1/2\) and \(k<2\), the same lower bound holds for \(D_+\) when \(y-x\le F_n^\theta\), on density-one rows.
* For arbitrary positive factorizations and every \(k<1\), on density-one rows at least one of the two associated squarefree parameters exceeds \(\exp(k(\log n)^2/\log\log n)\), **with no restriction on the balance of the factors**. Signed or degenerate difference radicands are handled at the end.

These remain statements about associated fields, not exclusions of square factors themselves.

### Stable odd tests

Fix tiny \(\eta>0\). Partition \([X,2X]\) into blocks of length at most \(H=\lfloor X^{1-2\eta}\rfloor\), with \(O(X^{2\eta})\) blocks. For each block start \(n_0\), take the primes in \([X^{1-\eta},X]\) for which \(v_q(F_{n_0})\) is odd, discarding every prime whose valuation changes within the block. The weighted sum \(S=\sum_q\log q/(q\log X)\) on this test set is \(\eta/2+o(1)\): the initial mass is given by the fixed-band valuation law used in §5, and the changed primes satisfy
\[
       \sum_{\rm changed}\log q\le
                   \sum_{n_0<j\le n_0+H}\log j\ll H\log X.
\]
So their normalized weight is \(O(X^{-\eta})\). Every retained prime has odd factorial valuation on the whole block. Both actual fields have \(\chi_D(q)\ne-1\) on this set by the exact norm identities; the ramified primes in any candidate \(D\le\exp(k'(\log X)^2/\log\log X)\) contribute only \(o(1)\) weight. Thus each character has uniformly positive signed mean on the same test set. The weighted Gram inventory of §5 works for this set with \(a=1-\eta\), giving at most \(X^{\beta+o(1)}\) possible fields for each sign per block, whenever \(k'/(2(1-\eta))<\beta<1\). For \(k<2\), choose \(\eta\) small with \(k<k'<2(1-\eta)\) and \(\beta+2\eta<1\). The bounded individual Pell fibres of §5 immediately prove the first assertion.

For the second assertion use \(U=\lambda_+^2\), a positive norm-one unit with trace
\[
                    U+U^{-1}=4F_n+(y-x)^2+2s.
\]
If two rows share the same \(D_+\), set \(A=F_m/F_n\) and \(M=\max(y_i-x_i)\) over those two rows. The algebraic integer \(R=U_m-AU_n\) is nonzero by norms. By the trace identity \(|R|\ll A(1+M^2)\) and \(|\bar R|\ll A/F_n\). Hence \(1\ll A^2(1+M^2)/F_n\). If \(M\le F_m^\theta\) with \(\theta<1/2\), this is impossible for \(m/n\le1+\delta\) with sufficiently small fixed \(\delta>0\), by Stirling. The bounded row fibre and stable odd tests finish the second assertion.

### Simultaneous Pell fibres for arbitrary balances

Suppose the two radicands are large enough to give positive nonsquare fields. Let \(u=\lambda_+\), \(v=\lambda_-\) be the units from §5, and \(U=u^2,\ V=v^2\). We have \(U>V>1\), both norm one, and
\[
                        U+U^{-1}-V-V^{-1}=4F_n.               \tag{7}
\]
We show that each fixed ordered pair of fields \((D_+,D_-)\) has at most \(O((\log X)^2)\) different rows on a dyad, uniformly in the fields.

First suppose the fields are distinct. Work in their degree-four biquadratic compositum. Split the row dyad into windows of length \(\lfloor\delta X/\log(2X)\rfloor\) and bin \(\log V\) by width \(\delta X\), where \(\delta>0\) is a small absolute constant. There are \(O_\delta(\log X)\) windows and \(O_\delta(\log X)\) bins because \(0<\log V=O(X\log X)\). Choose one witnessing factorization for each row. For two rows \(n<m\) in a common window and bin, \(A=F_m/F_n\le e^{\delta X}\), \(V_m/V_n\in[e^{-\delta X},e^{\delta X}]\). Form
\[
                    R=U_m-V_m-A(U_n-V_n).
\]
By (7) simultaneous conjugation sends \(R\) to \(-R\). Under a single conjugation of the \(V\) field, the resulting \(R'\) satisfies
\[
    |R|\ll V_m^{-1}+A/V_n,\qquad |R'|\ll V_m+A V_n.
\]
The first estimate is (7) with its factorial terms canceled, and for the second apply (7) or use the simultaneously conjugate expression involving \(U_i^{-1}\) and \(V_i\); the single-conjugate expressions differ only by sign. Thus
\[
              |\mathrm N_{\!K_+K_-/\mathbb Q}(R)|
                        =|RR'|^2\ll e^{O(\delta X)}.           \tag{8}
\]
Here \(R\ne0\). Otherwise \(U_m-AU_n=V_m-AV_n=C_0\) is a rational algebraic integer, since the two distinct quadratic fields intersect in \(\mathbb Q\). The norm-one equation gives \(1=A^2+AC_0\operatorname{Tr}(U_n)+C_0^2\); \(C_0\ne0\) divides \(A^2-1\). Hence \(\operatorname{Tr}(U_n)\ll A^3\), impossible since \(\operatorname{Tr}(U_n)\ge4F_n\) and \(A\le e^{\delta X}\).

Fix a place above 2, with valuation normalized by \(v(2)=1\). The exact identity
\[
                     (U_i-V_i)(U_i-V_i^{-1})=4F_i U_i
\]
and unit property imply that at least one of the two factors has valuation \(\ge(v_2(F_i)+2)/2\ge X/2-O(\log X)\). Label each row by a choice of such a factor. If two rows have the same label, either \(R\) or its single \(V\)-conjugate has valuation at least \(X/2-O(\log X)\), since \(A\) is integral. All conjugates of \(R\) are integral, so their product has that lower bound on its 2-adic valuation at the fixed place. Its nonzero integral norm has absolute value at least \(2^{X/2-O(\log X)}\). This contradicts (8) for sufficiently small absolute \(\delta\). Thus at most two rows per window and bin, proving the asserted fibre bound for distinct fields.

For equal fields there is an even simpler argument. A common real quadratic field must have a norm-minus-one unit, since \(u,v\) have opposite norms. Let \(\varepsilon>1\) be its fundamental positive unit; it has norm minus one. Write \(u=\varepsilon^\alpha,v=\varepsilon^\gamma\) with positive integers \(\alpha>\gamma\) of opposite parity. With \(M=\alpha+\gamma\) and \(d=\alpha-\gamma\) both odd, (7) is exactly
\[
                4F_n=(\varepsilon^M-\varepsilon^{-M})
                      (\varepsilon^d-\varepsilon^{-d}).
\]
For any odd \(j>0\), \(t_j=\varepsilon^j-\varepsilon^{-j}\) is a rational integer (the trace of the norm-minus-one unit). Fix one place above 2 in this field. The reduction of \(\varepsilon^2\) in its residue field has odd order \(o\). If \(o\nmid j\), \(v_2(t_j)=0\). If \(o\mid j\), then
\[
          v_2(t_j)=v(\varepsilon^{2o}-1)=e
\]
for the same fixed \(e\) for all odd \(j\), because \(j/o\) is odd and the finite geometric quotient is a local unit. Thus \(v_2(4F_n)\in\{0,e,2e\}\) for any row with the same pair of equal fields. Each such fixed valuation permits at most two successive values of \(n\) since \(v_2(n!)\) strictly increases at every even integer. There are at most six rows for a given equal field, uniformly in its size.

### Counting the pairs

For the all-balance assertion take \(k<1\), choose \(\eta\) sufficiently small and \(k'>k\) such that \(k'/(2(1-\eta))<\beta\) and \(2\beta+2\eta<1\). The stable odd-block inventory bounds each sign separately by \(X^{\beta+o(1)}\), so that all possible ordered pairs of fields below the threshold number at most \(X^{2\beta+2\eta+o(1)}\) over the blocks. Multiply by the uniform polylogarithmic simultaneous-fibre bound. The result is \(o(X)\) exceptional rows. Both fields cannot have the claimed small size on the other rows.

For completeness consider a tiny gap \(g=y-x\), which could make the second radicand \(g^2+4s\) square, zero or negative. When \(s=1,g=0\), \(D_+=\operatorname{sf}(F_n)\) and its logarithm is \(\gg n\) by the odd valuation of every prime in \((n/2,n]\). When \(s=1,g=1,2\) or \(s=-1,g=0,1\), the difference radicand determines a fixed nonsquare field; a prime inert in that field in \((n/2,n]\) exists for all sufficiently large \(n\) by the prime number theorem in fixed progressions. The norm \(4F_n\) from this field is impossible. For \(s=-1,g=2\), the zero radicand gives \(F_n=(x+1)^2\), also impossible by its top-prime valuations. Larger gaps have positive nonsquare difference radicands. This takes care of all degeneracies.

The same stable-block arguments and the smooth-conductor cancellation of §4 give corresponding smooth versions: for some sufficiently small \(\kappa>0\), one may replace the quasipolynomial cutoff by \(\exp(\kappa(\log n)^2)\) wherever the inventoried field parameters have largest prime factor at most \(n^A\) for fixed \(A\). For the arbitrary-balance paired-field result both small fields must meet that smoothness condition. This extension uses \(\beta+2\eta<1\) for the individual inventory or \(2\beta+2\eta<1\) for the pair, and then takes \(\kappa\) sufficiently small for Chang's inequality.
