# A simple-root monogenic model for every exterior shifted-factorial prime simultaneously

*AI-assisted proof note, 22 December 2026. An elementary change of integer labels removes all singular-root exceptions from the earlier canonical order constructions, for every fixed nonzero signed integer shift. This does not exclude a square owner.*

## 1. Normalization by deleting one label

Fix a nonzero integer \(c\), set \(d=|c|\) and \(s=\operatorname{sgn}c\), and let \(n\) be sufficiently large. The normalized shifted value
\[
                         S=\frac{n!}{d}+s
\]
is an integer. For fixed \(d\) and sufficiently large \(n\), all primes \(p\le n\) divide \(n!/d\) (for primes dividing \(d\) use \(v_p(n!)>v_p(d)\)); hence \(\gcd(S,n!)=1\). If \(d\) is squarefree, then, for these \(n\), squarefreeness of \(n!+c=dS\) is equivalent to squarefreeness of \(S\).

Delete the label \(d\) from \(1,\dots,n\), leaving \(m=n-1\) distinct positive labels \(J\). For a subset \(T\subseteq J\) negate precisely its labels. Write \(a_j=-j\) for \(j\in T\), \(a_j=j\) otherwise, and define
\[
 P_T(X)=\prod_{j\in J}(X-a_j),\qquad
 f_T(X)=P_T(X)+(-1)^{m+|T|}s .
\]
Thus
\[
                    f_T(0)=(-1)^{m+|T|}S.
\]
The labels have diameter at most \(2n=m^{1+o(1)}\). Consequently the preceding [monogenic-order unit and factorization theorem](factorial-monogenic-order-fundamental-units.md) applies uniformly to every such sign pattern: \(f_T\) is irreducible and totally real, the linear units give all units of the order, and the actual element \(\alpha\) of norm \(\pm S\) is irreducible in \(\mathbb Z[\alpha]\). The only change in the rough-norm and signed-class proofs there is replacing the labels \(1,\dots,n\) by these \(m\) labels in an interval of length \(2n\). The logarithmic and interpolation estimates retain \(\log D_*\ge m\log m-O(m)\), the row log error \(O(m)\), and the root-distance bounds \(2/D_j\). The integer degree and norm-comparison arguments are unchanged, with \(\log S=(1+o(1))m\log m\).

## 2. Choosing one flip avoiding all actual factors

For an exterior prime \(p>n\), \(P_T(0)\) is a \(p\)-unit and
\[
 \frac{f_T'(0)}{-P_T(0)}
                   =\sum_{j\in J}\frac1j-2\sum_{j\in T}\frac1j .
\]
All denominators here are units modulo \(p\). When \(T\) is a singleton \(\{j\}\), the values \(2/j\) are pairwise distinct in \(\mathbb F_p\). Therefore at most one of the \(m\) individual flips makes the actual root zero singular modulo a given \(p\mid S\).

The number \(r\) of distinct exterior prime factors of \(S\) satisfies
\[
 r\le \frac{\log S}{\log(n+1)}
          \le n-\frac{n}{\log n}+O(1)<n-1=m .
\]
The second inequality follows from Stirling's formula; it also bounds the number of distinct exterior factors if \(d\le n\) is moving. By the union bound, there exists a single flip for which *every* exterior prime factor of the actual normalized value has a simple root zero modulo that prime. No abc is used for this choice.

In fact there are many such polynomials. Fix \(k\ge1\) and consider \(k\)-subsets of \(J\). For a given \(p>n\) each \((k-1)\)-subset has at most one extension to a singular \(k\)-subset, because the inverse labels \(2/j\) are distinct. Every forbidden \(k\)-subset is counted exactly \(k\) times by this extension process. Hence the forbidden fraction is at most \(1/(m-k+1)\), giving at least
\[
           \left(1-\frac{r}{m-k+1}\right)\binom{m}{k}
\]
patterns simultaneously nonsingular for \(r\) specified distinct exterior primes, whenever the coefficient is positive.

Taking \(k=\lfloor n/(2\log n)\rfloor\) gives \(\exp(\Omega(n\log\log n/\log n))\) distinct polynomials valid for **all actual exterior prime factors**. If only actual repeated exterior primes are specified, their count is at most \(\log S/(2\log(n+1))\). Taking \(k=\lfloor m/2\rfloor\) then gives \(\gg 2^n/(\sqrt n\log n)\) valid patterns. These counts concern polynomials, not distinct fields or distinct isomorphism classes of orders.

## 3. Actual ideal factorization, irreducibility and the signed class lattice

Choose a valid pattern for all exterior factors and put \(A=\mathbb Z[\alpha]\). For each actual \(p\mid S\), fixed \(c\) ensures \(p>n\) for sufficiently large \(n\). The prime \(\mathfrak p_p=(p,\alpha)\) is an invertible prime ideal of index \(p\). This follows by Hensel lifting the simple linear factor \(X\) of the monogenic polynomial modulo \(p\): the corresponding direct factor of \(A\otimes\mathbb Z_p\) is \(\mathbb Z_p\), and \(\alpha\) is a unit in every complementary factor. Its valuation in the linear factor is \(v_p(S)\), by evaluating the Hensel factorization at zero. Consequently the entire actual ideal factorization is
\[
                    (\alpha)=\prod_{p\mid S}\mathfrak p_p^{v_p(S)}.
\]
In particular no assumption that \(S\) is squarefree is made.

The irreducibility of \(\alpha\) in this order implies that no nonempty proper subproduct of this ideal factorization is principal. In class-group language the displayed zero-sum sequence is minimal, counting prime classes with multiplicity. This holds even when there are many repeated primes; it is not an assertion of unique factorization of elements.

Furthermore all the simple-root weighted relation bounds of the preceding [order theorem](factorial-monogenic-order-fundamental-units.md#8-a-signed-class-relation-bound-at-full-factorial-scale) now hold simultaneously for every exterior prime factor of \(S\). In particular a nonzero integral relation among the classes \([\mathfrak p_p]\) costs at least \((1/2-o(1))\log(n!)\) one-sided, or \((1-o(1))\log(n!)\) with mixed signs. For a polynomial-height prime, its class order is \(\gg n\); for an actual square owner, the complementary ideal is nonprincipal whenever proper, without a height restriction. These statements concern the Picard group of the constructed monogenic order, not the maximal-order class group.

This construction avoids treating the unnormalized element with norm \(n!+c\) as irreducible for \(|c|>1\), which would be false in the original consecutive-label order (internal factors are already present). The exact normalized value is instead realized in an alternate order with unit constant in the split-product polynomial. An isolated actual \(p^2\) can still have a nonprincipal ideal factor and a compensating complementary class. None of the above establishes fixed-shift squarefree infinitude or rules out eventual square coverage.


## 4. Almost-injective class map of the actual divisor lattice

A consequence of the signed relation bound and element irreducibility is a universal two-to-one bound. For every ordinary positive divisor \(u\mid |S|\), associate the ideal
\(\mathfrak a_u=\prod_{p\mid S}\mathfrak p_p^{v_p(u)}\) and its class in \(\operatorname{Pic}(A)\). For all sufficiently large \(n\), every class has **at most two** preimages in this actual divisor lattice.

Indeed, if two distinct divisor exponent vectors \(x,y\) give the same class, then the signed vector \(x-y\) is a principal relation. A one-sided difference is a nonempty positive subproduct of \((\alpha)\); irreducibility forces it to be the entire factorization, so the two divisors are \(1,|S|\). Otherwise the relation is mixed and has weighted distance
\[
                 \sum_{p\mid S}|x_p-y_p|\log p
                     \ge (1-o(1))\log|S|.
\]
The same distance equals \(\log|S|\) for the trivial pair \(1,|S|\). The error in the mixed bound is uniform, as in the original signed-class theorem. Three different vectors in a single fiber would give three pairwise distances of sum \((3-o(1))\log|S|\). But for three numbers in \([0,e_p]\), their three pairwise absolute differences have sum at most \(2e_p\). Summing coordinatewise gives a maximum of \(2\log|S|\), a contradiction. Accordingly
\[
                              |\operatorname{Pic}(A)|\ge\tau(|S|)/2 .
\]
This is an unconditional actual divisor-class separation theorem in the chosen monogenic order. It does not say two-way collisions other than \(1,|S|\) are absent, or that the exponents \(v_p(S)\) are all one. In any mixed collision, nearly all log weight must be on coordinates attaining opposite endpoints.
