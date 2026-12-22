# Weighted equidistribution of factorial valuations and actual shifted-factorial Pell indices

December 22, 2026. This note is unconditional. It concerns the actual fixed signed factorial shifts \(n!\pm c\), rather than row-dependent shifts or a modified factorial recurrence. It does not prove squarefree infinitude for any fixed shift.

## 1. Weighted residue classes of valuations

**Theorem.** Let \(r\ge2\) and \(q\ge1\) be fixed integers, \(j\) a class modulo \(r\), and \(b\) a reduced residue class modulo \(q\). For fixed real numbers \(0\le\alpha<\beta\le1\), as \(n\to\infty\) through *all* positive integers,
\[
 \sum_{\substack{n^\alpha\le p\le n^\beta\\ p\equiv b\bmod q\\ v_p(n!)\equiv j\bmod r}}
      v_p(n!)\log p
   =\left(\frac{\beta-\alpha}{r\varphi(q)}+o(1)\right)n\log n .
 \tag{1}
\]
In particular, a fraction \(1/r+o(1)\) of the logarithmic mass of the factorial is carried by prime powers having each of the \(r\) possible exponent residues. This is a weighted assertion, not a count of distinct factorial exponents or simply a statement about fixed primes as \(n\) varies.

The case (q=1) is exactly [Ma Yicen's Theorem 1.1, arXiv:2609.37460 (27 September 2026)](https://arxiv.org/abs/2609.37460), which establishes the qualitative Berend–Harmse Conjecture 5.1 on fixed power bands. The following argument reproduces that theorem by a comparable Vaughan/derivative method and extends it to simultaneous fixed reduced prime progressions (q>1). No novelty is claimed for the (q=1) asymptotic. Our earlier [actual shifted-factorial Pell note](factorial-pell-fundamental-unit.md) already applies Ma's parity law to the nonsquare plus case and the full ring; the additional points here include the weighted scale/AP extension, the fourth-index gap and uniform moving-divisor count, and elementary mean-square estimate.

The argument uses standard Vaughan decomposition and the [Heath-Brown fixed-order derivative estimate, Theorem 1](https://arxiv.org/pdf/1601.04493), on polynomial-size prime scales. The related two-coordinate reciprocal-phase estimates appear in Matomäki, Radziwiłł, Shao, Tao and Teräväinen, [*Singmaster's conjecture in the interior of Pascal's triangle*, Proposition 1.13 and §4](https://academic.oup.com/qjmath/article/73/3/1137/6563541). We give the finite-dimensional argument to make the uniformity in \(n\) precise.

### Reciprocal-phase cancellation

Fix \(0<\eta<1/4\) and a sufficiently small \(\delta>0\). Restrict initially to the primes between \(n^\eta\) and \(n^{1-\eta}\), removing exponent neighborhoods of width \(\delta\) about \(1/s\) for \(1\le s\le \lceil1/\eta\rceil+1\). On each remaining exponent slab \(\lfloor\log n/\log p\rfloor=J\) is fixed, bounded in terms of \(\eta\). Intersect the slab with dyadic intervals \([P,2P]\), subdividing at its endpoints as needed; constant factors in \(P\) are harmless. In each such interval the vector
\[
     \left(\frac{n}{rp},\frac{n}{rp^2},\ldots,\frac{n}{rp^J}\right)\quad\bmod 1
 \tag{2}
\]
is asymptotically uniformly distributed among primes, including those in any fixed reduced class modulo \(q\).

To see this, fix a nonzero Fourier vector \((h_1,\ldots,h_J)\in\mathbb Z^J\) and put \(f(t)=(n/r)\sum_s h_s t^{-s}\). If \(s_0\) is its first nonzero coordinate, then on \([P,2P]\) all derivatives of any fixed order have magnitude comparable to \(F P^{-k}\) at order \(k\), where \(F=n/P^{s_0}\). Indeed every higher reciprocal power contributes a relative \(O(P^{-1})\). Away from the excluded exponent neighborhoods there are fixed \(\gamma>0\) and \(B<\infty\), depending on \(\eta,\delta,J\), such that
\[
        P^\gamma\ll F\ll P^B .
\]
Here and below constants may depend on the fixed Fourier vector and moduli. We show, uniformly for any interval \(I\subset[P,2P]\),
\[
     \sum_{m\in I}\Lambda(m)\chi(m)e(f(m))\ll P^{1-\kappa}
 \tag{3}
\]
for some \(\kappa>0\), where \(e(t)=\exp(2\pi i t)\) and \(\chi\) is any fixed Dirichlet character modulo \(q\).

Choose \(0<\theta<1/4\), \(U=V=P^\theta\). For arithmetic-function convolution, use the exact Vaughan identity
\[
 \Lambda=\mu_{\le U}*\log-\mu_{\le U}*\Lambda_{\le V}*1
          +\Lambda_{\le V}+\mu_{>U}*\Lambda_{>V}*1.
\]
It follows directly from \(\mu*1=\mathbf 1_{\{1\}}\) and \(\Lambda*1=\log\). The third term vanishes on \(I\) for large \(P\). The first two give Type I sums with an outer factor \(m\le UV\), coefficients of size \(P^{o(1)}\), and an inner variable of scale \(L\asymp P/m\); remove a logarithmic inner weight by partial summation. The last is Type II: contract \(\mu_{>U}*1\) into the coefficient of one factor, so both factors exceed \(P^\theta\). Split into dyadic boxes \(M,L\) with \(ML\asymp P\), coefficients of size \(P^{o(1)}\), and the product in \(I\). Twisting by \(\chi\) preserves the factorization.

Here is a uniform inner-sum estimate we use for both types. If the absolute \(k\)-th derivative on a variable of scale \(L\ge P^\theta\) is comparable to \(\lambda=G/L^k\), where \(P^{\gamma/2}\ll G\ll P^B\), choose a fixed integer \(k>B/\theta+3\). On any subinterval of length \(L'\ge LP^{-c}\), for sufficiently small fixed \(c>0\), the effective scale \(G'=G(L'/L)^k\) exceeds a positive power of \(P\). Also \(\lambda\) is bounded above by a negative power of \(P\). Heath-Brown's derivative estimate bounds the exponential sum by a constant times
\[
 (L')^{1+\epsilon}\left(
       \lambda^{1/[k(k-1)]}
       +(L')^{-1/[k(k-1)]}
       +(L')^{-2/[k(k-1)]}\lambda^{-2/[k^2(k-1)]}
   \right).
\]
The last term in parentheses is exactly \((G')^{-2/[k^2(k-1)]}\); all three terms save a power of \(P\). Choose \(\epsilon,c\) small enough to retain a fixed positive saving, obtaining \(O(LP^{-\kappa_0})\). Shorter subintervals satisfy this with the trivial bound after adjusting \(\kappa_0\). A derivative of negative constant sign is handled by conjugation. The same estimate applies to a fixed residue-class progression, since rescaling the variable by fixed \(q\) only changes the derivative constants.

For Type I, the \(k\)-th derivative of \(f(ml)\) has magnitude comparable to \(F/L^k\); split into fixed residue classes to handle any inner \(\chi(l)\). The inner estimate and \(\sum_{m\le UV}P^{o(1)}P/m=P^{1+o(1)}\) give the required power saving.

For Type II, apply Cauchy--Schwarz in the \(l\) variable. The resulting inner unweighted sums, indexed by \(m_1,m_2\asymp M\), run over the intersection of the two product constraints \(m_i l\in I\), hence over an interval. Pairs with
\[
   |m_1-m_2|\le M P^{-\gamma/2}
\]
number \(O(M^2P^{-\gamma/2}+M)\), and their inner sums are bounded trivially by \(O(L)\). For all other pairs the phase is \(f(m_1l)-f(m_2l)\). The difference of the coefficients of its \(s\)-th reciprocal power is comparable, in absolute value, to \(|m_1-m_2|M^{-s-1}\) times its fixed coefficient, by the mean value theorem. Thus the first nonzero reciprocal term again dominates the fixed derivatives (the other terms are relative \(O(P^{-1})\)). The derivative scale is now \(G\asymp F|m_1-m_2|/M\), which lies between \(P^{\gamma/2}\) and \(O(P^B)\). Apply the inner estimate above to get \(O(LP^{-\kappa_0})\) for every far pair. Consequently the square of the Type II sum is
\[
 \ll P^{2+o(1)}(P^{-\gamma/2}+M^{-1}+P^{-\kappa_0}),
\]
a power saving since \(M\gg P^\theta\). This establishes (3) after summing the logarithmically many boxes. The argument only uses fixed-order derivatives and fixed positive margins, with no growing-order derivative uniformity assumed.

Prime powers other than primes contribute \(O(P^{1/2}\log^2 P)\). By character orthogonality, (3) gives cancellation for every nonzero Fourier vector on primes in any reduced class \(b\bmod q\), weighted by \(\log p\). The zero Fourier vector gives \(|I|/\varphi(q)+o(P)\) by the prime number theorem in fixed progressions. Approximate Riemann-integrable functions on the fixed \(J\)-torus from above and below by finite trigonometric approximations (first choose the approximation tolerance, then let \(n\to\infty\)). This proves the asserted weighted uniformity of (2), with \(o(P)\) additive error on any subinterval.

### Returning to the factorial weights

For a coordinate \(z_s=\{n/(rp^s)\}\), the residue of \(\lfloor n/p^s\rfloor\bmod r\) is \(\lfloor rz_s\rfloor\). Thus the indicator that \(\sum_{s=1}^J\lfloor n/p^s\rfloor\equiv j\bmod r\) is Riemann integrable on the torus with integral \(1/r\): each coordinate digit is independently uniform and the sum of these digits modulo \(r\) is uniform. By Legendre's formula this is precisely the residue of \(v_p(n!)\). Partial summation yields, on a retained dyadic interval \(I\),
\[
  \sum_{\substack{p\in I,\ p\equiv b\bmod q\\v_p(n!)\equiv j\bmod r}}
     \frac{\log p}{p}
       =\frac1{r\varphi(q)}\int_I\frac{dt}{t}+o(1).
\]
The error is uniform in the dyadic intervals under consideration for fixed \(\eta,\delta,r,q\). Summing \(O(\log n)\) intervals gives \(o(\log n)\) total error.

Legendre's formula also gives globally
\[
  \sum_{p\le n}\log p\,|v_p(n!)-n/p|=O(n):
\]
the geometric-series correction is \(O(n\sum_p\log p/p^2)=O(n)\), and the sum of the floor-function errors is \(O(\pi(n)\log n)=O(n)\). Therefore we may replace the factorial valuation weight by \(n/p\) at a total \(O(n)\) cost. The omitted exponent ends have logarithmic prime weight \(O(\eta\log n)\), and the omitted reciprocal-power boundaries have weight \(O_\eta(\delta\log n)\), by Mertens' theorem for \(\sum_{p\le x}\log p/p\). This remains true on intersecting with \([n^\alpha,n^\beta]\). First let \(n\to\infty\) with fixed parameters, then \(\delta\to0\), then \(\eta\to0\); this proves (1). In particular it is an all-\(n\) statement, not merely a density-one one.

### A truncated-valuation consequence

Let \(A_j(n)=\prod_{p\le n,\,v_p(n!)\equiv j\bmod r}p\), and fix \(0\le t\le1\). The theorem also gives
\[
 \log\gcd\!\left(n!,A_j(n)^{\lfloor n^t\rfloor}\right)
         =\left(\frac{t}{r}+o(1)\right)n\log n .
\]
For \(0<t<1\), the primes \(p\ge n^{1-t+\xi}\) contribute their full prescribed valuation weights for large \(n\), by Legendre's upper bound \(v_p(n!)\le n/(p-1)\). Those \(p\le n^{1-t-\xi}\) contribute at most \(n^t\vartheta(n^{1-t-\xi})=O(n^{1-\xi})\) in total; the intervening exponent band costs \(O(\xi n\log n)\). Apply (1) and let \(\xi\to0\). The endpoints follow directly from the bound \(\vartheta(n)=O(n)\) at \(t=0\) and \(v_p(n!)\le n\) at \(t=1\). This gives explicit logarithmic mass at every polynomial truncation, not only the full prime powers.

## 2. Pell indices of actual fixed shifts

Fix a positive integer \(c\); for sufficiently large \(n\), \(M=n!/c\) is integral, positive and nonsquare. For either sign let
\[
  D_\pm=\operatorname{sf}(M(M\pm1)),\qquad
  X_\pm=2M\pm1,\qquad
  X_\pm^2-D_\pm Y_\pm^2=1,\quad Y_\pm>0 .
\]
These are actual positive Pell solutions since \(X_\pm^2-1=4M(M\pm1)\). Primes in \((n/2,n]\) occur to odd valuation in \(M\) and not in \(M\pm1\), so \(\log D_\pm\gg n\) and \(D_\pm>1\). Let \(u+v\sqrt{D_\pm}\) be the least positive integral norm-one Pell unit greater than 1 and write \(X_\pm=T_k(u)\), where \(T_k\) denotes the Chebyshev polynomial. Since this unit exceeds \(\sqrt{D_\pm}\) and \(X_\pm\asymp n!\), the index \(k\) is \(O(\log n)\).

We claim:
* for \(+\), eventually \(k\in\{1,2,4\}\), and an even \(k\) implies \(M+1\) is a full square;
* for \(-\), eventually \(k=1\).

For fixed \(c\) the weighted factorial valuation theorem (1) applies to \(M\) as well, the difference being confined to the finitely many primes dividing \(c\). Thus the full logarithmic mass of odd-valuation prime powers of \(M\) is \((1/2+o(1))\log M\). Excluding primes dividing \(2k\) costs \(O(n\log(2k))=o(n\log n)\), by \(v_p(M)\le n/(p-1)\), \(k=O(\log n)\), and \(\sum_{p\mid 2k}\log p\le\log(2k)\).

For odd \(k\), the Chebyshev identity
\(T_k(u)-1=(u-1)Q_k(u)^2\) with integral \(Q_k\) and \(Q_k(1)=k\) holds (use \(T_k((z+z^{-1})/2)=(z^k+z^{-k})/2\)). Hence \(T_k(u)+1=(u+1)Q_k(-u)^2\) for the other sign. Every odd-valuation prime \(p\nmid2k\) of \(M=(X_\pm\mp1)/2\) divides \(u\mp1\); modulo \(p\) the corresponding \(Q_k\) value is \(k\), so its entire valuation in \(M\) is in \(u\mp1\). This forces
\(\log(u\mp1)\ge(1/2-o(1))\log M\). As \(T_k(u)\ge u^k\) for \(u\ge1\), \(k\le2+o(1)\). The only odd possibility for large \(n\) is 1.

For \(k=2h\) in the minus case, \(M=T_h(u)^2\), contradicting the top primes of exact valuation one. For the plus case,
\[
  M+1=T_h(u)^2,\qquad
  M=(u^2-1)U_{h-1}(u)^2
\]
with \(U_{h-1}\) the Chebyshev polynomial of the second kind. For \(p\nmid2h\) of odd valuation in \(M\), the prime divides \(u^2-1\), and \(U_{h-1}(\pm1)= (\pm1)^{h-1}h\) is nonzero modulo \(p\), so its whole valuation is in \(u^2-1\). Thus \(\log(u^2-1)\ge(1/2-o(1))\log M\). The height inequality \(T_{2h}(u)\ge u^{2h}\) gives \(h\le2+o(1)\), hence \(k=2\) or 4. This proves the index restriction.

In fact the fundamental unit of the full ring of integers is integral for all sufficiently large \(n\). A norm-minus-one unit is impossible because the squarefree discriminant parameter \(D_\pm\) contains a prime \(p\equiv3\bmod4\) in \((n/2,n]\), by the prime number theorem in progressions. Reduction of the integral or half-integral norm equation modulo that odd prime would make \(-1\) a square. A half-integral positive norm-one fundamental unit \(\varepsilon=(s+t\sqrt{D_\pm})/2\) with \(s,t\) odd requires \(D_\pm\equiv5\bmod8\). Its residue in the full ring modulo 2 belongs to \(\mathbb F_4^\times\setminus\{1\}\), of order 3, and the integer subring is exactly the elements reducing into \(\mathbb F_2\). Its cube is therefore the least positive integral norm-one unit. An actual positive integral Pell solution would have the form \(\varepsilon^{3k}\); writing \(w=\operatorname{Tr}(\varepsilon^k)\in\mathbb Z\) gives
\[
 X_\pm=T_3(w/2)=(w^3-3w)/2,\qquad
 M=(w\mp2)(w\pm1)^2/4 .
\]
The two factors \(w\mp2\) and \(w\pm1\) have gcd dividing 3. Every odd prime \(p>3\) of odd valuation in \(M\) has its entire valuation in \(w\mp2\). This forces \(\log(w\mp2)\ge(1/2-o(1))\log M\), whereas \(w^3\asymp M\), a contradiction. Thus the full-ring generator is integral, proving the stronger fundamental-unit assertion. In particular every sufficiently large nonsquare \(M+1\) yields the fundamental Pell solution in the plus case, and all sufficiently large rows do in the minus case.

## 3. A spacing bound in the fourth-index plus case

For each fixed \(c>0\) and each fixed \(\epsilon>0\), all sufficiently large indices \(n\) in the plus case with \(k=4\) have pairwise gaps exceeding \(N^{1/2-\epsilon}\) within a dyadic interval \([N,2N]\). Consequently the count of these rows \(n\le X\) is \(O_{c,\epsilon}(X^{1/2+\epsilon})\).

Indeed a fourth-index row has an integer \(y=u\) with
\[
 M=4y^2(y^2-1),\qquad \log y=(1/4+o(1))\log M .
\]
For odd primes, the factors \(y\) and \(y^2-1\) are coprime, so the complete logarithmic mass of odd-valuation prime powers of \(M\) lies in \(y^2-1\) (omitting the negligible prime 2). By (1) that mass is \((1/2+o(1))\log M\), whereas \(\log(y^2-1)=(1/2+o(1))\log M\). Consequently the mass from even-valuation odd prime powers of \(M\) *not* in \(y^2\) is \(o(\log M)\).

Suppose \(n<m\) are two such rows in \([N,2N]\) with \(m-n\le N^{1/2-\epsilon}\), where we can take \(0<\epsilon<1/4\). Put \(R=M_m/M_n=\prod_{n<i\le m}i\), \(L=\log M_n\). Then \(\log R=o(L)\). Choose \(\alpha=1/2-\epsilon/2\). The number of primes \(p\ge N^\alpha\) dividing \(R\) is \(O_\alpha(m-n)\); each such prime carries \(O(N^{1-\alpha}\log N)\) old factorial log mass. Their total old mass is therefore \(o(L)\). For primes \(p\nmid R\) all old valuations are unchanged. By the scale version of (1), the mass of even-valuation prime powers of \(M_n\) with \(p\ge N^\alpha\) is \(((1-\alpha)/2+o(1))L\) (replacing \(n^\alpha\) by \(N^\alpha\) costs \(o(L)\)). All but \(o(L)\) of this mass occurs in both \(y_n^2\) and \(y_m^2\), by the preceding paragraph and \(\log M_m=L+o(L)\).

Put \(g=\gcd(y_n,y_m)\) and \(y_n=gu,\ y_m=gv\). The common valuations imply
\[
 \log g\ge ((1-\alpha)/4-o(1))L,\qquad
 \max(\log u,\log v)\le(\alpha/4+o(1))L .
\]
The exact factorial ratio now gives
\[
 g^2(v^4-Ru^4)=v^2-Ru^2 .
\]
The right side has absolute value at most \(\exp((\alpha/2+o(1))L)\), strictly less than \(g^2\ge\exp(((1-\alpha)/2-o(1))L)\) because \(\alpha<1/2\). Hence both sides vanish. The equations \(v^4=Ru^4\) and \(v^2=Ru^2\), with positive integers \(u,v\), force \(R=1\), contradiction. This proves the claimed gap and count. The result concerns only indices of the constructed Pell solutions, not all solutions of Brocard-type square equations.

The weighted equidistribution and Pell arguments were independently checked by AI mathematical reasoning. They establish unconditional restrictions in actual fixed factorial families. The remaining fundamental Pell solution may still have a repeated exterior prime in its coefficient (for example the square factor of \(M+1\)); none of the conclusions above rules out such a singleton square owner. In particular they leave the fixed-shift squarefree-infinitude problem unresolved.


## 4. Uniform extension to small moving factorial divisors

The index and fourth-index count extend uniformly to \(M=n!/c\) over **all divisors** \(c\) of \(n!\) bounded by a prescribed envelope \(B(n)\) with \(\log B(n)\le n^{o(1)}\). This includes \(c\le n^K\) for every fixed \(K\). This is a moving-divisor extension, not a statement that a shift is held fixed.

For any fixed \(\eta>0\), among primes \(p>n^\eta\) at most \(n^{o(1)}\) divide \(c\), and each contributes at most \(O(n^{1-\eta}\log n)\) to the old factorial log mass. The primes at most \(n^\eta\) contribute at most \(\eta n\log n+O(n)\) in total. Letting \(\eta\to0\) gives
\[
      \sum_{p\mid c}v_p(n!)\log p=o(n\log n)
\]
uniformly. Hence all the weighted residue and scale distributions of (1) persist for \(M\), with the same leading constants, and \(\log M\sim n\log n\). Only \(n^{o(1)}\) top primes can have been lost, so the lower bound on \(D_\pm\) and the ramified prime \(3\bmod4\) still hold. The proofs of the full-ring and Pell index restrictions in §2 carry over unchanged, uniformly under the envelope.

For the fourth-index count compare two qualifying pairs \((n,c),(m,d)\) with \(n,m\in[N,2N]\), \(n\le m\), \(\Delta=m-n\le N^{1/2-\epsilon/2}\), where \(0<\epsilon<1/4\). The rational ratio
\[
 R=\frac{M_m}{M_n}=\frac{c}{d}\prod_{n<i\le m}i=\frac{A}{B}
\]
in lowest terms has \(\log A+\log B=O(\Delta\log N+N^{o(1)})=o(L)\), \(L=\log M_n\). Take \(\alpha=1/2-\epsilon/4\), so that the exponent of \(\Delta\) is strictly below \(\alpha\). The number of primes \(p\ge N^\alpha\) dividing \(AB\) is \(O_\alpha(\Delta+N^{o(1)})\); their old valuation mass is \(o(L)\), using the same individual bound as in §3. Thus exactly the preceding common-even-mass argument gives
\[
 \log g\ge((1-\alpha)/4-o(1))L,\qquad
 \max(\log u,\log v)\le(\alpha/4+o(1))L .
\]
Clearing the denominator of the ratio now gives
\[
 g^2(Bv^4-Au^4)=Bv^2-Au^2 .
\]
The right side has absolute value strictly below \(g^2\) for large \(N\) since \(\alpha<1/2\). It follows that both sides vanish, and hence \(A=B\), \(u=v\): the two values of \(M\) are identical. Thus each index interval of length \(N^{1/2-\epsilon/2}\) contains at most one distinct fourth-index quotient \(M\). For a fixed \(M\) each \(n\) determines \(c\), and repetition across \(m>n\) requires \(N^{m-n}\le d/c\le \exp(N^{o(1)})\), so it has at most \(N^{o(1)}\) such pairs. Summing gives a bound \(O_{\epsilon,B}(X^{1/2+\epsilon})\) for **all** qualifying pairs \(n\le X, c\mid n!, c\le B(n)\), not just for a single sampled divisor. With a fixed polynomial envelope \(B(n)=n^K\), the multiplicity of an equal \(M\) is bounded by a constant depending on \(K\). The moving-divisor extension was also independently audited.


## 5. An elementary mean-square rate for the valuation law

The all-\(n\) result (1) concerns convergence without an explicit rate. There is also a quantitative mean-square estimate, independent of any prime exponential-sum theorem. For fixed \(r\ge2\) and any residue \(j\bmod r\), write
\[
    B_j(n)=\sum_{p\le n,\ v_p(n!)\equiv j\bmod r} v_p(n!)\log p.
\]
Then
\[
 \frac1X\sum_{X\le n\le 2X}
    \left|B_j(n)-\frac1r\log(n!)\right|^2\ll_r X^2\log X .
 \tag{5}
\]
Consequently for any fixed \(\epsilon>0\), outside \(O_{r,\epsilon}(X/(\log X)^{2\epsilon})\) rows of this dyadic range, the error is \(O_r(X(\log X)^{1/2+\epsilon})\).

For a nontrivial \(r\)-th root of unity \(\zeta\), put \(f_p(n)=\zeta^{v_p(n!)}\), \(w_p=\log p/p\). Within each block of length \(p^2\), the contributions to the exponent from floors \(\lfloor n/p^i\rfloor\) with \(i\ge2\) are constant. The remaining factor \(\zeta^{\lfloor n/p\rfloor}\) has a bounded geometric-sum cancellation across the successive length-\(p\) subblocks. It follows for any integer interval \(I\) that \(\left|\sum_{n\in I}f_p(n)\right|\ll_r |I|/p+p\): each complete \(p^2\)-block contributes \(O_r(p)\), and partial blocks obey the same bound. For \(p<q\le X\), \(f_q\) can change only at multiples of \(q\). Partitioning the dyadic range into those pieces and applying the inner bound to \(f_p\) gives
\[
 \frac1X\left|\sum_{X\le n\le2X}f_p(n)\overline{f_q(n)}\right|
       \ll_r 1/p+p/q+p/X.
\]
Thus expanding the square and using Mertens' estimate and \(\vartheta(t)\ll t\),
\[
 \frac1X\sum_{X\le n\le2X}\left|\sum_{p\le X}w_p f_p(n)\right|^2
  \ll_r 1+\sum_{p<q\le X}w_p w_q(1/p+p/q+p/X)\ll_r\log X .
\]
For the three terms, respectively use \(\sum_p w_p/p<\infty\), \(\sum_{p<q}p w_p\ll q\), and \(\sum_{q\le X}q w_q\ll X\); the diagonal \(\sum_p w_p^2\) converges. The extra primes \(X<p\le n\le2X\) have total \(w_p\)-mass \(O(1)\). Replacing \(n w_p\) by \(v_p(n!)\log p\) costs \(O(n)\) as above. Fourier inversion over residues modulo \(r\) proves (5), and Chebyshev's inequality proves the stated exceptional count. In particular this elementary argument alone is enough for a density-one version of the Pell index restrictions, while the stronger uniform theorem is needed for the all-sufficiently-large-\(n\) assertions.
