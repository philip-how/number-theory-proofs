# Prescribed inert primes and strong bounds for factorial norm divisors

*AI-assisted partial proof, 19 December 2026. These are uniform bounds on a family of quadratic norm divisors and applications to particular moving cofactors. They do not exclude unrestricted factorial square witnesses.*

Fix \(0<\mu<1\), put \(Q=\exp(n^\mu)\), and take \(Y=\lfloor n^\mu/(\log n)^2\rfloor\). For **each sign separately**, there is a family of \(Q^{1-o(1)}\) signed squarefree \(D\) of that sign, \(|D|\le Q\), with the following property: uniformly for every nonzero primitive quadratic integer \(\alpha\in\mathcal O_{\mathbb Q(\sqrt D)}\),
\[
 \log\gcd(n!, |N(\alpha)|)
        \le\frac12\left(\log n!-
                       \sum_{q\le Y}v_q(n!)\log q\right)+o(n).
 \tag{1}
\]
Here primitive means not divisible in the ring of integers by any rational prime. The same estimate holds for \(\gcd(n!,|D u^2-1|)\) for every integer \(u\). In particular these gcds are at most
\((n!)^{(1-\mu)/2+o(1)}\). This works up to every fixed \(\mu<1\), with no hypothesis on character zeros.

To apply this to a potential owner of a fixed shift \(c\ne0\), choose the sign of \(D\) opposite to \(c\). Suppose \(p>n\) is prime, \(k\ge2\) is fixed even and
\[
 n!=((rp)^k-1)\,|c|\,|D(dp)^k-1|,
 \qquad r,d\ge1 .
 \tag{2}
\]
Equivalently the tested cofactor of \(n!+c\) at depth \(k\) is
\[
                    |cD|r^k d^k p^k+c r^k-|cD|d^k .
\]
For all \(D\) in the relevant sign family, (2) forces
\[
                         \log(r/d)\ge (\mu/k-o(1))\log n!.
 \tag{3}
\]
Thus a fixed factorial-power imbalance approaching \(1/2\) is forced when \(k=2\) and \(\mu\) is chosen close to one. This is a large family of *coefficient types*, not a bound for all \(D\) of this size or a bound on every actual cofactor. The uniform secondary-term result for individually controlled discriminants is [separate](factorial-secondary-prime-mass-cofactor-cones.md).

## 1. Force the small primes, then average the remaining signs

Put \(M=8\prod_{3\le q\le Y}q\), the product being over odd primes. Choose a single signed residue class \(a\bmod M\) with \(a\equiv5\bmod8\) and \((a/q)=-1\) at every odd prime through \(Y\). The Chinese remainder theorem gives a reduced class. For either chosen sign take all squarefree signed integers \(D\) of that sign in this class with \(|D|\le Q\). In particular \(D\equiv1\bmod 4\), so \(D\) itself is its fundamental discriminant and all primes \(q\le Y\), including 2, are inert. Since \(\log M=O(Y)=o(\log Q)\), the family has size
\[
    \frac{Q}{M}\prod_{q\nmid M}(1-q^{-2})+O(\sqrt Q)
                            =Q^{1-o(1)}.
 \tag{4}
\]
Use the standard squarefree Möbius expansion: for squarefree \(k\le\sqrt Q\) prime to the modulus, the condition \(k^2\mid D\) fixes one progression and costs \(Q/(M k^2)+O(1)\); extending the main sum past \(\sqrt Q\) is harmless. The same estimate holds with \(M\) replaced by \(M q_1\cdots q_t\) and any reduced class, for \(t\le2\) distinct primes \(Y<q_i\le n\). This is a uniform elementary count in these possibly large moduli. For the negative sign use the corresponding class for \(|D|\).

Write \(w_q=v_q(n!)\log q\), and \(\chi_D(q)=(D/q)\). For distinct primes \(q,r>Y\) through \(n\), sum (4) in the reduced classes modulo \(Mqr\), weighted by \(\chi_D(q)\chi_D(r)\). The main terms cancel because the two Legendre symbol sums vanish. The omitted nonreduced classes at \(q\) or \(r\) contribute zero. The sum of errors, divided by the family size, is \(Q^{-1/2+o(1)}\), uniformly. The diagonal mean is at most one. Consequently
\[
 \mathbb E\left|\sum_{Y<q\le n}w_q\chi_D(q)\right|^2
   \ll n^2\sum_{q>Y}\frac{(\log q)^2}{q^2}
       + Q^{-1/2+o(1)}(\log n!)^2
   \ll n^2\frac{(\log Y)^2}{Y}.
\]
We used \(w_q\le n\log q/(q-1)\). Likewise the expected ramified mass is \(o(n)\): only \(q>Y\) can divide \(D\), and counting \(q\mid D\) without the squarefree restriction gives family proportion \(O(1/q+M/Q)\) by CRT and (4). Markov and Chebyshev show that on all but a vanishing fraction of the family the ramified mass and the absolute signed mass above \(Y\) are both \(o(n)\), uniformly on that subfamily (for instance use a threshold \(nY^{-1/8}\)).

The inert factorial log mass on this subfamily is therefore
\[
             \frac12\left(\log n!+\sum_{q\le Y}w_q\right)+o(n).
 \tag{5}
\]
Here the signed mass through \(Y\) is exactly \(-\sum_{q\le Y}w_q\). The small-prime mass is
\[
       \sum_{q\le Y} w_q
       = n\sum_{q\le Y}\frac{\log q}{q-1}+O(Y\log n)
       = n\log Y+O(n)
       =(\mu+o(1))\log n!
\]
by Legendre's formula and the prime harmonic estimate. This proves the uniform asymptotic needed for (1).

## 2. Consequences for norms and actual owner cones

An inert prime cannot divide the norm of a primitive quadratic integer, since the rational prime ideal remains prime and divisibility would force the element to be divisible by that rational prime. No inert prime divides \(|D u^2-1|\) either. Thus (5) can be subtracted from \(\log n!\) in either gcd, proving (1).

In (2), the factor \(|D(dp)^k-1|\) divides \(n!\) and has the form \(|D u^2-1|\). Its log equals
\[
         \tfrac12\log n!-\tfrac k2\log(r/d)
                        +\tfrac12\log(|D|/|c|)+O(1).
\]
Compare (1); since \(\log|D|\le n^\mu=o(n)\), this gives (3). There is no conclusion for owners whose cofactor is not of form (2). The reason the construction permits much larger discriminants than a pointwise prime number theorem in the discriminant modulus is that it averages the character signs above \(Y\), while fixing those below \(Y\) in a progression of modulus \(Q^{o(1)}\).

## 3. All residue classes recover the secondary term and reach \(Q=e^n\)

Instead of fixing one reduced class modulo \(M\), allow every class satisfying the prescribed nonresidue conditions and the same class modulo 8. Its density \(\delta_Y\) among all residues modulo \(M\) obeys
\[
                  \log\delta_Y=-(\log2+o(1))\,Y/\log Y.
\]
Indeed each odd \(q\le Y\) contributes \((q-1)/(2q)\), with a bounded factor at 2. A globally truncated squarefree sum lets the modulus be almost as large as the discriminant interval. Use the squarefree Möbius sum only through \(k\le K\), with \((k,M)=1\). The total floor error through this bound is \(O(MK)\), and the omitted contribution is \(O(Q/K)\) even without imposing any local condition: simply sum \(\lfloor Q/k^2\rfloor\) over \(k>K\). The main-term tail costs \(O(Q\delta_Y/K)\). Thus the main term is \(Q\delta_Y\prod_{q\nmid M}(1-q^{-2})\) with error \(O(MK+Q/K)\). The same estimates apply to products of up to two additional Legendre symbols at primes \(\le n\); use modulus \(Mqr\) for the truncated count, with absolute error \(O(M n^2 K+Q/K)\) even after summing the auxiliary residue classes, and the main term again cancels for distinct primes.

For fixed \(0<\mu<1\), take \(Q=\exp(n^\mu)\),
\(Y=\lfloor(1-(\log n)^{-1/2})n^\mu\rfloor\) and \(K=\lfloor\exp(n^\mu/(3\sqrt{\log n}))\rfloor\). By the prime number theorem with its classical error, \(\log M=Y+o(n^\mu/\sqrt{\log n})\). The floor and tail errors above are negligible relative to \(Q\delta_Y\), even after polynomial factors in \(n\). So (5) still holds on all but a vanishing proportion of the selected family of each sign, now with this larger \(Y\). Moreover
\[
 \sum_{q\le Y}w_q=n(\log Y-\gamma)+o(n)
               =\mu n\log n-\gamma n+o(n).
\]
Here \(\gamma\) is Euler's constant: \(\sum_{q\le Y}\log q/(q-1)=\log Y-\gamma+o(1)\) follows from the von Mangoldt harmonic sum and the negligible higher-power tail. Thus the upper bound for the log of either gcd in (1) sharpens to
\[
                 \frac{1-\mu}{2}\,n\log n
                         +\frac{\gamma-1}{2}\,n+o(n)
\]
throughout that family.

At the endpoint take \(Q=e^n\), choose fixed \(B>2\log2\), and use \(Y=\lfloor n-Bn/\log n\rfloor\), \(K=\lfloor\exp(Bn/(2\log n))\rfloor\). Now the two errors are bounded by \(\exp(n-(B/2+o(1))n/\log n)\), whereas \(Q\delta_Y=\exp(n-(\log2+o(1))n/\log n)\). The choice of \(B\) again makes the relative error negligible. Primes remaining above \(Y\) have valuation one in \(n!\) and total log mass \((B+o(1))n/\log n\). The same second moment and ramification estimate show that on all but a vanishing proportion of the selected family, half of this remaining mass is inert up to \(o(n/\log n)\) (the variance is \(O(n(\log n)^2)\), more than sufficient at this scale). Every prime through \(Y\) was already forced inert. Thus for any fixed \(\epsilon>0\) there are \(\exp(n-o(n))\) discriminants of **each sign**, \(|D|\le e^n\), for which every such gcd is at most
\[
                         \exp((\log 2+\epsilon)n/\log n).
\]
Choose \(B/2\) between \(\log2\) and \(\log2+\epsilon\). For fixed square depth this forces the imbalance in (2) to obey
\(\log(r/d)\ge\tfrac12\log n!+\tfrac12\log(|D|/|c|)-(\log2+\epsilon)n/\log n+O(1)\)
on this family. Once again it constrains the displayed cofactor shape, not general square divisors.
