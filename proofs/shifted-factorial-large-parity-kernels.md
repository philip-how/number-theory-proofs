# Large squarefree parts of fixed shifted factorials

*AI-assisted proof note. The squarefree part here is the product of the primes with **odd** valuation. A large squarefree part is not the same as squarefreeness.*

Fix a nonzero integer \(c\), write \(C=|c|\) and \(s=\operatorname{sgn}(c)\), and for all sufficiently large \(n\) write
\[
    n!/C+s=d_n u_n^2,\qquad d_n>0\ \text{squarefree},\qquad D_n=s d_n.
\]
Throughout, \(\log\) denotes the natural logarithm.

**Theorem.** For each real \(B<(1+\log 3)/6\), outside \(O_{c,B}(X\exp(-b\log X/\log\log X))\) rows in \([X,2X]\), for some \(b>0\), one has
\[
 \log d_n >
 \frac{(\log n)^2}{6\log\log n}
 + B\,\frac{(\log n)^2}{(\log\log n)^2}.
 \tag{1}
\]
For example, at the smaller threshold \(d_n\le\exp(\delta(\log n)^2/\log\log n)\) with \(0<\delta<1/6\), the number of nonsquare normalized exceptions is \(O_{c,\delta,\epsilon}(X^{2/3+2\delta+\epsilon})\). When \(c>0\), add \(O_c(X^{33/34})\) for normalized squares; for \(c<0\) they are absent once \(n\) is large. In particular (1) holds on a relative-density-one set of prime indices as well.

## Local restrictions and a uniform bound for one possible kernel

For all large \(n\), \(n!/C\) is divisible by every prime \(\ell\le n\), and by \(8\). For \(\ell\nmid C\) this is immediate, and the valuations at the fixed prime factors of \(C\) tend to infinity. Thus all prime factors of \(d_n u_n\) exceed \(n\), and \(D_n\equiv1\bmod8\). At every odd prime \(\ell\le n\), \(D_n u_n^2\equiv1\bmod\ell\). If \(D_n\ne1\), it is therefore a fundamental discriminant and its primitive quadratic character takes value \(1\) on every \(n\)-smooth positive integer. The squarefree part of \(n!+c\) is \(\operatorname{sf}(C)d_n\), since \(\gcd(C,d_n)=1\).

For a single possible \(d>1\), choose any prime \(p\mid d\). Each row having this kernel satisfies \(n<p\) and \(n!\equiv-c\bmod p\). If consecutive rows in the sorted set are separated by \(h\), the first is a root of \(\prod_{j=1}^h(T+j)-1\) over \(\mathbb F_p\). Their starting residues are distinct, so there are at most \(h\) gaps of size \(h\). Gaps larger than \(H\) number at most \(X/H\). Taking \(H=\lfloor X^{1/3}\rfloor\) bounds each possible kernel's frequency by \(O(X^{2/3})\), uniformly in \(p,d\). If \(c<0\) then \(D_n\equiv1\bmod8\) precludes \(d_n=1\). If \(c>0\) the rows with \(d_n=1\) satisfy \(n!=C u_n^2-c\); [Bui–Pratt–Zaharescu, Theorem 1.1](https://ora.ox.ac.uk/objects/uuid%3A0df29972-974c-4109-914e-5955d4399e68/files/r9c67wn78x) bounds those rows by \(O_c(X^{33/34})\).

## Counting the candidate kernels

Let \(Y>1\) and take \(T=\lceil Y^2\rceil\). The [classical multiplicative large sieve](https://personal.science.psu.edu/rcv4/571s25/Class571-05.pdf#page=112) for primitive characters gives
\[
  \sum_{q\le Y}\frac q{\varphi(q)}
  \sum_{\chi\bmod q}^{*}
    \left|\sum_{m\le T}a_m\chi(m)\right|^2
  \ll (Y^2+T)\sum_{m\le T}|a_m|^2 .
\]
Use the indicator of \(X\)-smooth positive integers \(m\le T\), with support size \(\Psi(T,X)\). For each possible \(1<d_n\le Y\) in our dyad, the character has sum exactly \(\Psi(T,X)\) and weight at least \(1\). It follows that the number of such possible \(d_n\) is \(O(T/\Psi(T,X))\).

Put \(L=\log X,\ l=\log L\). Choose \(B<B'<(1+\log3)/6\) and set
\[
   \log Y=\frac{L^2}{6l}+B'\frac{L^2}{l^2}.
\]
For \(X\le n\le2X\) the threshold in (1) is smaller than \(Y\) for all sufficiently large \(X\), because changing \(X\) by a bounded factor costs \(O(L/l)\). Hildebrand's uniform smooth-number theorem and de Bruijn's estimate for the Dickman function (see [Hildebrand–Tenenbaum, Theorem 1.1 and Section 2](https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf)) give \(\Psi(T,X)=(1+o(1))T\rho(v)\), where \(v=\log T/\log X\asymp L/l\), and
\[
 -\log\rho(v)= v\!\left(\log v+\log\log v-1+
                        O\!\left(\frac{\log\log v}{\log v}\right)\right).
\]
This range is well inside \(v\le\exp((\log X)^{3/5-\epsilon})\). Substituting \(v=L/(3l)+2B' L/l^2+o(L/l^2)\) yields
\[
   -\log\rho(v)=\tfrac13 L
          +\left(2B'-\tfrac{1+\log3}{3}\right)\frac L l
          +o(L/l).
\]
The second coefficient is negative. Multiply the candidate count by the \(O(X^{2/3})\) frequency bound and add the square exceptions to get (1). Taking \(\log Y=\delta L^2/l+o(L^2/l)\) instead gives the stated \(X^{2/3+2\delta+\epsilon}\) estimate. In particular for each fixed \(A>0\), the number of nonsquare normalized rows with \(d_n\le n^A\) is \(O_{A,c,\epsilon}(X^{2/3+\epsilon})\); this follows either from the same sieve with \(T\asymp (2X)^{2A}\) and fixed \(v\), or by continuity of the same smooth-number estimate. With the fixed \(v\) approach the nonsquare bound is in fact \(O_{A,c}(X^{2/3})\).

## Independent square classes in growing factorial blocks

Let \(\mathcal C\) be a fixed nonempty finite set of nonzero shifts of size \(r\), and \(\xi>0\). If
\[
    H(n)\le\left(\frac1{\sqrt{3r}}-\xi\right)
                          \sqrt{\frac{\log n}{\log\log n}},
\]
then for density one of starting rows \(n\) every label \(F_{i,c}=(n+i)!+c\), \(0\le i\le H(n)\), \(c\in\mathcal C\), has a prime of odd valuation dividing no other label. If the coefficient on the right is nonpositive, no growing block assertion is intended.

Indeed the uniform dyadic exceptional bound in (1) survives a union bound over these offsets and shifts. Write \(G_{i,c}\) for the product of gcds of \(F_{i,c}\) with all other labels. At the same row the gcd divides \(|c-d|\). At \(i<j\) it divides the nonzero integer \(c\prod_{i<t\le j}(n+t)-d\), and analogously for \(i>j\). Thus
\[
 \log G_{i,c}\le \tfrac12 r H(H+1)\log(n+H)+O_{\mathcal C}(H+1).
\]
When \(H\) satisfies the hypothesis, this is strictly less than the log of the squarefree part of each label for good starts, by (1). If all its odd-valuation primes occurred at other labels, that squarefree part would divide \(G_{i,c}\), a contradiction. In fact, if \(H\le a\sqrt{\log n/\log\log n}\) for a fixed \(a<1/\sqrt{3r}\), the product of the private odd-valuation primes of each label has logarithm at least \((1/6-ra^2/2+o(1))(\log n)^2/\log\log n\), by dividing the normalized kernel by the product of the shared primes. The private primes certify independence over \(\mathbb Q^\times/\mathbb Q^{\times 2}\) and hence multiquadratic field degree \(2^{r(H+1)}\). This works for a relative-density-one set of prime starts by the same union bound. It does not imply valuation one, nor that any of these labels has no square divisor.

## A pointwise bound and bounded gaps between repetitions

For \(D_n\ne1\), [Lau–Wu, Theorem 1](https://hkumath.hku.hk/~yklau/p/34.pdf) applies to its odd squarefree conductor and the primitive character identified above, giving \(d_n\gg_{c,\epsilon}n^{4\sqrt e-\epsilon}\) for every fixed \(\epsilon>0\) from the least nonresidue bound. In particular any nontrivial normalized kernel cannot be repeated at distance \(1\le h\le6\) for fixed \(c\) and all sufficiently large rows: repetition forces \(d_n\mid c(\prod_{j=1}^h(n+j)-1)\), whose absolute value is \(O_c(n^6)\). These are facts about the odd part only.


## Uniform negative shifts in polynomial windows

Fix \(0\le\eta<1/2\) and \(0<\delta<(1-2\eta)/6\). On a single density-one set of rows, the inequality
\[
   d_n(c)>\exp\left(\delta\frac{(\log n)^2}{\log\log n}\right)
\]
holds simultaneously for every integer \(-n^\eta\le c\le-1\). The same argument controls all positive \(1\le c\le n^\eta\) **except** where the normalized number is a square. There is no uniform bound for that square branch here.

For all \(C=|c|\le (2X)^\eta\), the normalization \(n!/C\) is still divisible by every prime up to \(n\) and by \(8\) for large \(X\), uniformly. Indeed if \(\ell\mid C\) then \(\ell\le(2X)^\eta\), so \(\lfloor n/\ell\rfloor\gg X^{1-\eta}\) exceeds \(v_\ell(C)\le O(\log X)\); the power of \(2\) has ample surplus. Thus the same primitive-character candidate count works independent of the selected shift. For a fixed possible \(d>1\), choose \(p\mid d\), sort distinct rows and choose one allowed shift per row. If a short gap \(h\) has shifts \(c_1,c_2\) at its ends, its starting row satisfies \(c_1\prod_{j=1}^h(n+j)-c_2\equiv0\bmod p\). This is a nonzero polynomial of degree \(h\) as \(0<|c_1|<p\). With \(M=(2X)^\eta\), the number of short gaps is \(O(M^2 H^2)\), while long gaps cost \(O(X/H)\). The choice \(H\asymp(X/M^2)^{1/3}\) bounds the number of such rows per \(d\) by \(O(X^{(2+2\eta)/3})\). Multiply by \(X^{2\delta+o(1)}\) candidates (enlarging \(\delta\) slightly but below the stated limit to absorb dyadic variation). The resulting power saving proves the simultaneous assertion. Negativity precludes \(d_n(c)=1\) just as in the fixed-shift theorem.


## Polynomial shifts of arbitrary fixed degree

Let \(P\in\mathbb Z[t]\) be a nonzero fixed polynomial. If \(P\) is eventually negative, the entire density-one bound (1) applies to the ordinary squarefree part of \(n!+P(n)\), with \(O_{P,B}(X\exp(-b\log X/\log\log X))\) exceptional rows and some \(b>0\). If \(P\) is eventually positive, the same holds outside an additional possible branch where \(P(n)(n!+P(n))\) is a square. The theorem does not bound that branch for nonconstant \(P\).

For the proof, consider the signed squarefree part \(D_n\) of \(P(n)(n!+P(n))\), for \(n\) large enough that \(P(n)\ne0\) and \(n!+P(n)>0\). Throughout a dyad \([X,2X]\) set \(y=X/(\log X)^2\). For every prime \(\ell\le y\), 
\[
 v_\ell(n!)\ge\lfloor n/\ell\rfloor\ge(\log X)^2-1,
 \qquad v_\ell(P(n))=O_P(\log X).
\]
Consequently \(1+n!/P(n)\) is a unit congruent to \(1\bmod\ell\) (and \(1\bmod8\) at \(2\)). Since
\(P(n)(n!+P(n))=P(n)^2(1+n!/P(n))\),
the same square-class restriction follows as before: \(D_n\equiv1\bmod8\), and if \(D_n\ne1\) it is a fundamental discriminant splitting all primes up to \(y\). Thus the candidate count via the multiplicative large sieve applies with \(\Psi(T,y)\). Replacing \(\log X\) by \(\log y=\log X-2\log\log X\) in the Dickman parameter adds only \(O(1)\), so the previous second-order estimate is unchanged.

Fix a candidate \(D\ne1\) and any prime \(p\mid D\). Since \(p>y\), the reduction of \(P\) modulo \(p\) is nonzero of its true degree for large \(X\). If \(n\ge p\) and \(p\mid D_n\), then \(p\mid P(n)\) because \(n!\equiv0\bmod p\). All rows in the dyad with \(p\mid P(n)\) number \(O_P(X/p+1)=O_P((\log X)^2)\). At any remaining row with \(D_n=D\), we have \(n<p\) and \(n!\equiv-P(n)\bmod p\). Consecutive such rows separated by \(h\) give a root of
\[
     P(T)\prod_{j=1}^h(T+j)-P(T+h)\pmod p.
\]
This polynomial is nonzero of degree \(h+\deg P\), and each starting residue occurs at most once. Splitting short and long gaps as before gives \(O_P(X^{2/3})\) rows per \(D\). When \(P\) is eventually negative, \(D_n<0\) and \(D_n=1\) is impossible. For either sign, the ordinary squarefree part of \(n!+P(n)\) is at least \(|D_n|/|P(n)|\); the lost \(O_P(\log n)\) in its logarithm is negligible relative to the margin between the two second-order coefficients in the earlier argument. This proves the claim without assuming any uniform polynomial-factorial square theorem.


### Some positive polynomials without the square exception

If \(P(n)=a\prod_{j=0}^{r-1}(n-j)\) for a fixed positive integer \(a\) and a fixed \(r\ge0\), then
\[
 \frac{n!+P(n)}{P(n)}=(n-r)!/a+1 .
\]
The signed kernel \(D_n\) therefore reduces to the fixed-shift theorem at \(n-r\); the omitted square branch is again \(O_a(X^{33/34})\).

There is also a useful prime-index test for other positive polynomials. Let \(P\) have an integer root \(a\) of multiplicity \(m\), and restrict to rows \(n\) for which \(p=n-a\) is prime. For large \(p\), \(v_p(P(n))=m\), since \(P(t)=(t-a)^m R(t)\) with \(R(a)\ne0\). If \(a<0\) and \(m\) is odd, then \(p>n\) and \(v_p(n!+P(n))=0\), so \(v_p(P(n)(n!+P(n)))=m\) is odd. If \(a\ge0\) and \(m\) is even and at least two, then \(n=p+a<2p\), \(v_p(n!)=1\), and \(v_p(n!+P(n))=1\); the valuation in the product is \(m+1\), odd again. In both cases \(D_n\ne1\) in the prime sample. Since the dyadic exceptional bound is \(o(X/\log X)\), (1) follows on relative density one among those rows, for these positive polynomials as well.


## An elementary block of independent square classes at every factorial

For every \(n\ge6\), the \(n+1\) consecutive integers
\[
                      n!-n,\ n!-n+1,\ \ldots,\ n!
\]
have independent classes in \(\mathbb Q^\times/\mathbb Q^{\times2}\).

For \(1\le j\le n\), put \(V=n!/j-1\). Because \(v_2(n!)-\lfloor\log_2 n\rfloor\ge2\), \(V\equiv3\bmod4\), so \(V\) has an odd-valuation prime. If \(p\le n\) divides \(V\), necessarily \(v_p(j)=v_p(n!)\). The common valuation cannot be zero. If it is \(e\ge2\), both factors \(p,p^e\) are available separately in \(n!\), contradicting equality. If \(e=1\) and \(p\le n/2\), the same follows using \(p,2p\). Thus the only possible such \(p\) is \(j=p>n/2\) prime.

For that exceptional label, \(n!-p\) cannot be square. If it were a square, reduction modulo \(8\) would give \(p\equiv7\bmod8\). Every prime \(\ell<p\) is a divisor of \(n!\), so \(-p\) would be a nonzero square modulo every odd \(\ell<p\), and the corresponding character also takes value \(1\) at \(2\). Quadratic reciprocity would make the nonprincipal quadratic character modulo \(p\) equal to \(1\) at every integer \(1,\ldots,p-1\), impossible. Now if all prime factors of \(V\) other than \(p\) had even valuation, its \(3\bmod4\) condition would force \(v_p(V)\) odd, making \(pV=n!-p\) square, already excluded. So in this exceptional label too, a prime \(>n\) occurs to odd valuation. Such a prime divides \(n!-j\) and no other label, by the difference bound and because it cannot divide \(n!\). These private primes establish independence of all the negative shifts even after adjoining \(n!\), which is nonsquare by Bertrand's postulate (a prime in \((n/2,n]\) occurs exactly once).

## Long consecutive blocks with nearly full square-class rank

There are arbitrarily large integers \(M\) and integers \(n=(1+o(1))\log M\) for which:
- the \(n\) direct predecessors of \(M\) are independent square classes;
- the \(n\) direct successors of \(M\) are also independent square classes;
- the full block \([M-n,M+n]\cap\mathbb Z\) spans square-class dimension at least \(2n-(\pi(2n)-\pi(n))=(2-o(1))\log M\).

Here is an elementary construction. Put \(y=n/\sqrt{\log n}\) and
\[
     M_0=4\operatorname{lcm}(1,2,\ldots,n)\prod_{3\le p\le y}p,
 \qquad T=\lfloor\exp(10n/\log n)\rfloor .
\]
Take \(M=M_0 t,\ 1\le t\le T\). For each \(j\le n\), the quotient \(M/j\) is divisible by \(4\) and by every prime \(\le y\). For a prime \(y<p\le n\) (so \(p^2>n\)), if \(p\nmid j\), it divides \(M/j\) as well; if \(j=kp\), we exclude the at most \(2\lfloor n/p\rfloor\) residue classes of \(t\bmod p\) where \((M_0/p)t\equiv\pm k\bmod p\). The fraction of \(t\) lost is
\[
 O\!\left(n\sum_{p>y}p^{-2}+\frac1T\sum_{y<p\le n}\frac np\right)=o(1)
\]
by the prime number theorem and partial summation. After this deletion both \(M/j-1\) and \(M/j+1\) have no prime factors \(\le n\) for every \(j\).

The minus quotients are never squares. To discard plus squares, set \(K=M_0/j\); a square \(z^2=Kt+1\) has \(0<z<K\) for all large \(n\) since \(T=o(K)\). The number of roots of \(z^2\equiv1\bmod K\) is at most \(2^{\pi(n)+1}\), as all its prime divisors are \(\le n\), with at most two roots at each odd prime power and at most four at the power of two. Thus the total additional loss in \(t\) is at most \(n\,2^{\pi(n)+1}=o(T)\). Choose a surviving \(t\). Every \(M\pm j=j(M/j\pm1)\) now has a prime \(>n\) of odd valuation, private inside its one-sided block. Such a prime \(>2n\) is private on the entire block; a prime in \((n,2n]\) can divide at most two of the \(2n\) off-center labels, so deleting one for each shared prime in this range makes all the survivors independent. Finally \(\log M_0=\psi(n)+O(\pi(y)\log y)=(1+o(1))n\), and \(\log T=o(n)\). This is a deterministic construction, not a claim that the lengths or ranks are optimal. For related interval square-class questions see [Granville–Selfridge](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v8i1r5).
