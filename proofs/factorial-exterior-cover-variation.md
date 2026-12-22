# Necessary geometric complexity of an exterior square cover

AI-assisted proof note for the fixed-factorial-shift question in Erdős #1102, 22 December 2026. None of the inequalities below proves that a cover exists or rules out an arbitrary cover. They constrain actual singleton-owner assignments without imposing an upper bound on the owner primes.

Fix a nonzero signed squarefree integer \(c\). For large rows \(n\), any prime with \(p^2\mid n!+c\) satisfies \(p>n\): primes dividing \(c\) are eventually below \(n/2\), and every other prime at most \(n\) divides \(n!\) but not \(c\). We call a chosen such \(p\) an owner. The arguments in fact count exterior contacts at any depth \(r\ge1\); the squarefree hypothesis is only needed to infer that all late square owners are exterior.

## Total variation, on any long subinterval

Let \(I\) be any interval of \(L\) consecutive integers in \([N,2N]\), with \(L\to\infty\), and let \(n_1<\cdots<n_k\) be distinct rows of \(I\), where \(k\ge\rho L\) for fixed \(0<\rho\le1\). For **any** choice of owners \(p_i\) on these rows,
\[
 \boxed{\displaystyle
 V=\sum_{i<k}|p_{i+1}-p_i|
 \ \ge\ \frac{k}{16}\log L+\frac{3k}{16}\log\log L-O_\rho(L).}
 \tag{1}
\]
In particular, if all late rows are bad, every proposed covering assignment has this variation on every sufficiently long subinterval of a dyad. If in addition a complete assignment has \(p_n\le Bn\) for fixed \(B\), its upward and downward variations separately are at least
\[
 \frac{N}{32}\log N+\frac{3N}{32}\log\log N-O_B(N)
\]
on \([N,2N]\): the net change is only \(O_B(N)\).

## Span and number of bands in typical sliding windows

Take \(H=\lfloor(N/\log N)^{1/4}\rfloor\). Outside \(O(N/\sqrt{\log\log N})\) starts \(x\) with \([x,x+H-1]\subseteq[N,2N]\), the following holds simultaneously for every choice of \(k\ge\rho H\) selected rows and their owners. Their span in the prime coordinate satisfies
\[
 \max p_i-\min p_i
 \ \ge\ \frac{k}{4}\big(\log H+\log\log H\big)
       -O_\rho\!\big(H\sqrt{\log\log N}\big).
 \tag{2}
\]
Thus for a complete cover it is at least \(\frac{H}{16}(\log N+3\log\log N)-o(H\log\log N)\) in these typical windows. In particular a cover cannot follow any uniformly Lipschitz center with error \(o(H\log H)\) in a positive proportion of the windows. More generally any collection of prime intervals of length \(H\) containing all the chosen owners must have size at least
\[
 \left(\frac{k}{4H}-o(1)\right)\log H.                  \tag{3}
\]
The assertions are universal over assignments, even adaptive ones.

## The needed short-triple estimate

For completeness the elementary square-owner bound is
\[
 \mathcal T_H=\#\{(n_1,n_2,n_3,p):N\le n_1<n_2<n_3\le2N,\ 
 n_3-n_1\le H,\ p^r\mid n_i!+c\ \text{for all }i\}
 \ll \frac{H^4\log(2H)}{r\log N}.
 \tag{4}
\]
This is the fixed-shift instance of the [triple resultant method](factorial-squarefree-menu-triple-contacts.md); the argument below explains why it charges actual triples without a height assumption.

For the two gaps \(a,b\) and middle row \(w=n_2\), \(p>w\) and \(n_i!+c\equiv0\bmod p^r\) imply
\[
 P_a(w)-1\equiv Q_b(w)-1\equiv0\pmod{p^r},
 \quad P_a(T)=\prod_{i=0}^{a-1}(T-i),\quad Q_b(T)=\prod_{j=1}^{b}(T+j).
\]
Here \(p\nmid c\), so division by an earlier factorial residue is legitimate. These two polynomials are coprime. In fact any \(\prod_{i=1}^{m}(T-u_i)-1\) with distinct integer centers is irreducible: a monic integral factor of degree at most \(m/2\) would take values \(\pm1\) at all \(m\) centers. Its square minus one must either vanish identically, impossible, or equal \(\prod(T-u_i)\) if the degrees agree. In the latter case the putative factor would divide \(2\), also impossible. With the present disjoint center sets the two irreducible polynomials do not coincide (compare degrees or the coefficient of the next power below the leading term).

Their nonzero resultant has absolute logarithmic height \(O(ab\log(2H))\), because each root is within distance one of some center (the product of its distances to the centers is one). For fixed gaps and prime, different physical middle rows give distinct residues modulo \(p\). Replace as many coefficient rows of the Sylvester map by evaluation rows at those distinct middle values; the Vandermonde minor ensures an invertible change over \(\mathbb Z_p\). Each such evaluation row has all its entries divisible by \(p^r\). Thus the resultant valuation charges \(r\) for each distinct actual triple at that prime. Because \(p>N\) and \(\sum_{a+b\le H}ab=O(H^4)\), summing the log-height budgets gives (4).

## Converting repeated-owner scarcity to prime geometry

Use the uniform [Montgomery–Vaughan Brun–Titchmarsh inequality](https://www.cambridge.org/core/journals/mathematika/article/abs/large-sieve/2B0269C6D6662EED351C6C06AA8D62ED) in its modulus-one case: an arbitrary interval of length \(s\) contains at most \(2s/\log s\) primes (enlarge by one for endpoint conventions if necessary). It is this uniform form, not a prime asymptotic at the height of \(p_i\), that makes the conclusions independent of the largest owner.

For (1) partition \(I\) into \(B=\lceil L/H\rceil\) packets of length at most \(H=\lfloor(L/\log L)^{1/4}\rfloor\). For each packet let \(D_j\) be the prime-coordinate diameter of its selected owners, or zero if empty. Its prime set is contained in an interval of length \(D_j+H\). Also \(\sum D_j\le V\), since a diameter is at most the total variation inside that packet. At most two rows can use each distinct prime before a triple is charged; \(u\) hits with the same owner contribute at least \(u-2\) triples if \(u\ge3\). Then
\[
 k-\mathcal T_H\le 4\sum_{j=1}^B f(D_j+H)
       \le 4B f(H+V/B),\qquad f(s)=s/\log s ,
\]
by concavity and monotonicity for large \(s\). Here \(\mathcal T_H=O(L/\log N)\). Set \(y=(k-\mathcal T_H)/(4B)\asymp_\rho H\). If \(z/\log z\ge y\) and \(y\) is large, iterating \(z\ge y\log z\) gives \(z\ge y(\log y+\log\log y)\). Thus
\[
 V\ \ge\ \frac{k}{4}(\log H+\log\log H)-O_\rho(L).
\]
Since \(\log H+\log\log H=\frac14\log L+\frac34\log\log L+O(1)\), this proves (1).

For the sliding windows in (2), let \(U_x\) be the number of all actual triples inside the window, regardless of assignment. Each triple in (4) is counted in at most \(H\) windows. With the displayed \(H\), (4) gives \(\mathcal T_H=O(N/\log N)\); hence \(U_x\le H\sqrt{\log\log N}/\log N\) outside the stated number of starts. Each assignment in such a window uses at least \((k-U_x)/2\) distinct prime owners. If their diameter is \(D\), apply the same inversion to \(s=D+H\) and \(y=(k-U_x)/4\asymp_\rho H\). This yields (2), since replacing \(k-U_x\) by \(k\) loses at most \(O(H\sqrt{\log\log N})\) after multiplication by the logarithm. For (3), each length-\(H\) band supplies at most \((2+o(1))H/\log H\) primes and the same distinct-owner lower bound applies.

These necessary conditions exclude only geometrically concentrated cover assignments. Neither the existence of a highly oscillatory cover nor the existence of infinitely many genuinely squarefree fixed-shift rows is decided here.


## Unconditional exclusions along arbitrary low-variation corridors

The same proof also gives a direct density-one result for a fixed \(c\), for ordinary exterior divisors as well as for squares. Take \(H=\lfloor(N/\log N)^{1/4}\rfloor\), a real-valued reference \(g(n)\) of arbitrary height on the dyad, and a halfwidth \(w\ge0\). Let \(W_g=\sum_{N\le n<2N}|g(n+1)-g(n)|\). Count all rows \(k\) that have at least one exterior owner of depth \(r\ge1\) in \([g(n)-w,g(n)+w]\). The function \(g\), the width and the choices of owners may all be chosen **after** examining the actual data. With \(B=\lceil(N+1)/H\rceil\) the count obeys
\[
 k\le 4B f\bigl(H+2w+W_g/B\bigr)+\mathcal T_H,\qquad
 f(s)=s/\log s.
 \tag{5}
\]
Indeed the diameter of a selected prime set in each packet is at most \(2w\) plus the total variation of \(g\) inside that packet. Apply the per-packet prime count and Jensen as in (1); a row with several owners only needs one chosen owner.

In particular, if \(W_g=o(N\log H)\) and \(w=o(H\log H)\), then all but \(o(N)\) rows have **no** such exterior divisor. More quantitatively, \(W_g\le(\nu+o(1))N\log H\), \(w\le(\kappa+o(1))H\log H\) give
\[
 \limsup k/N\le \min\{1,\ 4(\nu+2\kappa)\}.
\]
In the common case \(W_g=O(N)\), \(w=O(H)\), (5) gives \(k=O(N/\log N)\). A line of any fixed real slope has \(W_g=O(N)\) independently of its intercept. Thus, for example, any such corridor of halfwidth less than \((1/32-\varepsilon)N^{1/4}(\log N)^{3/4}\) leaves a positive proportion of rows clear, uniformly in the intercept. The same asymptotic statement holds for slopes of magnitude \(o(\log N)\).

For a union of \(m\) corridors with widths \(w_i\) and center variations \(W_i\), sum the per-packet prime counts with denominator at least \(\log H\). This gives
\[
 k\le \frac4{\log H}\left(mBH+2B\sum_iw_i+\sum_i W_i\right)+\mathcal T_H.
\]
In particular \(m=o(\log H)\), \(\sum_iw_i=o(H\log H)\), and \(\sum_iW_i=o(N\log H)\) suffice for a density-one exclusion in the union. These are geometric restrictions on the prime coordinates; no bound is implied outside the chosen corridors.


### The critical corridor width \(N^{1/4}\log N\)

Retaining the numerical leading bound in (4) gives the full logarithmic factor in the corridor width. In fact \(|\operatorname{Res}|\le (H+2)^{ab}\) and \(\sum_{a,b\ge1,\ a+b\le H}ab=(1+o(1))H^4/24\). At \(H=\lfloor\gamma N^{1/4}\rfloor\) with fixed \(\gamma>0\), this gives
\[
 \mathcal T_H\le \left(\frac{\gamma^4}{96r}+o(1)\right)N .
\]
Use the packet count with denominator at least \(\log H\), \(B H=N+o(N)\). For \(W_g\le(\nu+o(1))N\log N\) and \(w\le(\kappa+o(1))N^{1/4}\log N\) one obtains for every fixed \(\gamma>0\)
\[
 \limsup\frac{k}{N}\le \min\left\{1,\ 16\nu+\frac{32\kappa}{\gamma}+\frac{\gamma^4}{96r}\right\}.
 \tag{6}
\]
In particular \(W_g=o(N\log N)\), \(w=o(N^{1/4}\log N)\) suffice for a density-one exclusion, by letting \(\gamma\downarrow0\) after the limsup. When \(\kappa>0\) one may take \(\gamma=(768r\kappa)^{1/5}\). For zero variation cost this leaves a positive proportion of clear rows throughout any corridor of halfwidth \(\kappa N^{1/4}\log N\) with \(\kappa<(96/5)^{5/4}r^{1/4}/768\). The constants are sufficient values from this argument, not claimed to be optimal. Likewise, for several tracks with \(m=o(\log N)\), total variation at most \((\nu+o(1))N\log N\), and summed halfwidths at most \((\kappa+o(1))N^{1/4}\log N\), the same bound (6) holds. The ordinary-divisor case \(r=1\) needs no squarefreeness of \(c\) for these exterior conclusions.

### Why the geometric conditions alone do not forbid a cover

As a purely combinatorial example, there is an assignment of primes in ((2N,3N]) to all rows of a dyad, of total variation (O(N\log N)), with at most two uses of any prime in every window of (H\asymp N^{1/4}/(\log N)^{1/4}) consecutive rows. Indeed, partition ((2N,3N]) into intervals of length a sufficiently large constant times (H\log N); the ordinary prime number theorem and pigeonhole give one interval containing at least (H) primes. Assign these primes in increasing order, twice in succession each, and repeat the cycle. Its period is at least (2H) and its total variation is at most twice the interval width per period. This is not an assignment of actual owners, but it satisfies the height and short-triple constraints, so an exclusion of a complete cover still needs additional arithmetic input.


### Endpoint refinement for a bounded-slope center

For one center with \(W_g=O(N)\), write \(L_0=\log N\), \(\ell_0=\log\log N\), \(\gamma_*=(96r/5)^{1/4}\), and \(\kappa_*=\gamma_*^5/(768r)\). At the critical leading coefficient in (6), there are still provably clear rows. More precisely, for fixed \(\tau<4\), if
\[
 w\le\kappa_*N^{1/4}(L_0+\tau\ell_0),
\]
then at least \(\bigl(\frac45(4-\tau)+o(1)\bigr)N\ell_0/L_0\) rows have no owner in the corridor. Use \(H=\lfloor\gamma_*N^{1/4}\rfloor\) and the full denominator in (5). The argument of \(f\) is at most \(N^{1/4}\bigl(2\kappa_*L_0+2\kappa_*\tau\ell_0+O(1)\bigr)\); its logarithm is \(L_0/4+\ell_0+\log(2\kappa_*)+O(\ell_0/L_0)\). Since \(32\kappa_*/\gamma_*=4/5\), the prime contribution divided by \(N\) is at most
\[
 \frac45\left(1+(\tau-4)\frac{\ell_0}{L_0}\right)+O(1/L_0).
\]
The exact log-resultant majorant summed over the gaps is \(N/5+O(N/L_0)\) here. Subtracting the two upper bounds gives the stated endpoint gain.


## Many thin tracks and sparse arithmetic progressions

There is a useful stronger multitrack form when tracks are very thin. Let \(m\ge1\) be the number of tracks, \(W=\sum_iW_i\), and assign each selected owner to one of its matching tracks. In each packet use the diameter of that track's assigned primes plus 8 as the prime interval length. Taking the sum over tracks and packets and then applying Jensen on lengths at least 8 gives
\[
 k\le 4mB f\left(8+\frac{2\sum_iw_i}{m}+\frac{W}{mB}\right)+\mathcal T_H.
 \tag{7}
\]
The actual triples used for excess hits are disjoint across these categories because each selected row belongs to just one track. If \(H=o(N^{1/4})\), \(H\to\infty\), \(m=o(H)\), \(\sum_iw_i=o(H\log(H/m))\), and \(W=o(N\log(H/m))\), this is \(o(N)\). Indeed \(s=f^{-1}(O(H/m))\) is of order \((H/m)\log(H/m)\), and \(f(8+o((H/m)\log(H/m)))=o(H/m)\). This sometimes permits many more near-static tracks than the coarse bound obtained by padding every prime interval by \(H\).

The same method applies when the sampled rows are one arithmetic progression of step \(q\) in \([N,2N]\), with \(q\le N^{1/3-\epsilon}\). Write \(M\asymp N/q\) for its number of rows, and measure packet lengths and variation along the sampled-row order. A packet of \(H\) sampled rows has physical gaps \(qa,qb\) in its triples. The total triple budget is therefore
\[
 \mathcal T_{H,q}\ \le\
 \frac{q^2\binom{H+2}{4}\log(qH+2)}{r\log N}.           \tag{8}
\]
In particular choose \(H=\lfloor(M/(q^2\log N))^{1/4}\rfloor\). Then \(\mathcal T_{H,q}=O(M/\log N)\), and for any \(k\ge\rho M\) sampled rows with owners their variation is at least
\[
 \frac{k}{16}\left(\log(M/q^2)+3\log\log N\right)-O_{\rho,\epsilon}(M).
\]
This follows from the same Jensen inversion, since
\(\log H+\log\log H=\tfrac14\log(M/q^2)+\tfrac34\log\log N+O_\epsilon(1)\). For corridors along the sampled sequence, let \(G=(rM/q^2)^{1/4}\) with \(r\) fixed. As before, \(W_g=o(M\log N)\), \(w=o(G\log N)\) imply \(o(M)\) hit rows, by taking \(H=\lfloor\gamma G\rfloor\) and letting fixed \(\gamma\downarrow0\) after taking the limsup. In detail, if \(q=N^{a+o(1)}\) with \(a<1/3\), \(W_g\le(\nu+o(1))M\log N\), \(w\le(\kappa+o(1))G\log N\), then
\[
 \limsup k/M\le \min\left\{1,\
 \frac{16\nu}{1-3a}+\frac{32\kappa}{\gamma(1-3a)}
                 +\frac{\gamma^4(1+a)}{96}\right\}.
\]
Here the last term is (8), with \(\log(qH)/\log N\to(1+a)/4\), while the prime interval term has \(\log H/\log N\to(1-3a)/4\). The total variation of a center in this assertion is across successive sampled rows, not across individual gaps counted repeatedly.

At very high owner heights one can dispense with triples. If only owners \(p\ge P\) are counted and \(H\le r\log P/\log(2N)\), two sampled or unsampled rows at physical gap less than \(H\) cannot use the same owner: the positive transfer product minus one is smaller than \((2N)^H\le P^r\). For ordinary consecutive packets of length \(H\), all the preceding count arguments may then use coefficient 2 instead of 4 and \(\mathcal T_H=0\). For example any such high-owner assignment has \(V\ge (k/2)(\log H+\log\log H)-O_\rho(L)\) when \(H\to\infty\), \(H\le L\), and \(k\ge\rho L\). This is a conditional-on-height improvement, not an upper bound on the possible owner height.

## Complementary arithmetic constraint for repeated owners

For one fixed \(c\), take a physical row window of width \(W\) and upper endpoint \(B\), with all the hits considered strictly below the owner prime \(p\) and \(p\nmid c\). Put \(\mu=r\log p/\log B\). Let \(K_h\) count distinct starts in the window for which the same prime \(p\) owns both the start and the row \(h\) steps later (at depth \(r\)), also in the window. Then \(K_h=0\) if \(h<\mu\). If \(k=K_h\ge1\), write \(d=k-1\) and \(L=h-d\). One has the exact inequality
\[
 p^r\le \binom{h}{d} B^L ,
 \tag{9}
\]
and for \(d\ge1\) its right side may be divided by the integer
\[
 G(h,d)=\prod_{\ell\ {\rm prime}}
      \ell^{\sum_{j\ge1}(\lfloor L/\ell^j\rfloor-d)_+}.
 \tag{10}
\]
In particular \(K_h\le 1+(h-\mu)/(1-\log h/\log B)\) when \(h<B\). Thus, for fixed \(\varepsilon>0\), there are \(O_\varepsilon((s+1)^2)\) such gaps with nonnegative excess at most \(s\) over \(\mu\) and with \(h\le B^{1-\varepsilon}\).

To prove this, write \(x_1,\ldots,x_k\) for the starts. The transfer polynomial \(f(T)=\prod_{j=1}^h(T+j)-1\) vanishes at all of them modulo \(p^r\). Its remainder upon division by \(\prod_i(T-x_i)\) has integer coefficients all divisible by \(p^r\), because the residue evaluations form a Vandermonde system of unit determinant. Its leading coefficient is the divided difference \(f[x_1,\ldots,x_k]\). It is positive and bounded above by the right side of (9), by the real mean value theorem for divided differences: \(f^{(d)}/d!\) is a sum over choices of the \(d\) factors that are differentiated, with the remaining \(L\) factors each at most \(B\) on the start interval. For \(d=0\) use the direct positive value \(f(x_1)\) instead. This proves (9); if \(h<\mu\), the upper bound at a single start is already insufficient.

For \(d\ge1\), the constant \(-1\) contributes nothing to the divided difference. Expanding the product rule, each term removes \(d\) distinct linear factors (a first divided difference of a linear factor is one, and higher ones are zero). Between the removed factors there are \(d+1\) contiguous runs, of lengths \(l_i\) summing to \(L\), with each run evaluated at its assigned node. The term is therefore divisible by \(\prod_i l_i!\). For any prime power \(\ell^j\), \(\sum_i\lfloor l_i/\ell^j\rfloor\ge\lfloor L/\ell^j\rfloor-d\). The divisor (10) follows termwise, and is coprime to \(p\) since \(p>h\). Also \(\log G(h,d)\ge L\log^+(L/(d+1))-O(L)\) by retaining just \(j=1\) and using the ordinary prime sum \(\sum_{\ell\le z}(\log\ell)/\ell=\log z+O(1)\) and \(\sum_{\ell\le z}\log\ell=O(z)\).

The elementary capacity \(K_h\le h\) alone gives \(K=O(W^{2/3})\) consecutive gaps for any one owner, by splitting at \(h\asymp W^{1/3}\). Inequality (9) gives a quantitative penalty for trying to pack all these gaps almost at the minimum. In the regime \(W\to\infty\), \(B\ge W\), \(\mu=O(W^{1/3})\),
\[
 W\ \ge\ \mu K+\frac{2\sqrt 2}{3}K^{3/2}-o(W).
 \tag{11}
\]
Indeed for \(h=O(W^{1/3})\), the bound \(\binom{h}{d}\le 2^h\) in (9) gives \(K_h\le(h-\mu)_++o(W^{1/3})\). Thus for \(0\le s=O(W^{1/3})\) the number of consecutive gaps of excess at most \(s\) is at most \(s^2/2+o(W^{2/3})\). Integrate the complementary number of gaps over \([0,\sqrt{2K}]\); this bounds their total excess from below by \((2\sqrt2/3)K^{3/2}-o(W)\). Adding their minimum total length \(\mu K\) gives (11). This constraint applies to repeated owners; it cannot bound a prime that occurs on just one row.


## Local spread cannot be caused by a few outliers

Use the typical windows of (2), and select \(k=(\rho+o(1))H\) owners, \(0<\rho\le1\). Fix any \(u>0\). Every real interval of prime-coordinate width \(uH\log H\) contains at most \((4u+o(1))H\) of these assigned owners, **counted with multiplicity**. Indeed each distinct prime contributes at most two before charging an actual triple from \(U_x=o(H)\); the uniform prime-interval bound supplies at most \((2u+o(1))H\) primes. Errors are uniform in the interval position, including intervals placed arbitrarily high.

For example, uniformly in any real center \(m\) and for every fixed \(s>0\),
\[
 \sum_{i=1}^k |p_i-m|^s
 \ \ge\ \left(\frac{\rho^{s+1}}{(s+1)8^s}-o(1)\right)
                    H^{s+1}(\log H)^s.
\]
Integrate the lower bound \((\rho-8t-o(1))H\) on the number outside radius \(tH\log H\) up to \(t=\rho/8\); a fixed fine grid in \(t\), then a limiting refinement, suffices for uniformity. Likewise, with the \(p_i\) in increasing order (repetitions retained), intervals between ranks \(i<j\) contain at least \(j-i+1\) entries. The same bound implies \(p_j-p_i\ge ((j-i)/(4H)-o(1))H\log H\) uniformly on rank separations at least \(\epsilon H\), for any fixed \(\epsilon>0\), by discretizing the interval widths. A Riemann sum and then \(\epsilon\downarrow0\) give
\[
 \sum_{i<j}|p_j-p_i|^s
 \ \ge\ \left(\frac{\rho^{s+2}}{4^s(s+1)(s+2)}-o(1)\right)
                         H^{s+2}(\log H)^s .
\]
Thus the necessary spread is present through the bulk of any covering assignment, rather than merely through its extreme primes.


## Reflection forest for a hypothetical lower-side cover of odd rows

For \(n!+1\) on odd rows there is a further concrete necessary condition if a proposed cover uses only the **strict lower side** \(n<p<2n+1\). This is more restrictive than the original fixed-shift question: primes at the midpoint \(2n+1\) and above are excluded from this hypothesis.

If \(p^2\mid n!+1\) for an odd \(n\) and a strict lower-side prime \(p\), set \(m=p-1-n\). Then \(m\) is positive, odd, and \(m<n\). Wilson reflection gives \(n!m!\equiv(-1)^{m+1}=1\bmod p\), so \(p\mid m!+1\). Create a directed edge from \(m\) to \(n\), labelled \(p\). Each \(m\) has only finitely many possible children, since \(p\) is a prime divisor of the fixed positive integer \(m!+1\) and \(n=p-1-m\) is determined by \(p\).

Suppose every sufficiently large odd row admits a strict lower-side owner, and choose just one such owner as parent label on each covered row. The result is a finitely branching forest with finitely many roots, because each edge strictly increases the positive row index. By König's lemma it contains an infinite branch. In any dyad \([N,2N)\), a chain of the forest has at most
\[
 1+\pi(4N)-\pi(2N)=(2+o(1))N/\log N
\]
vertices. In fact the incoming labels \(p_j=n_j+n_{j-1}+1\) rise strictly along a branch. After the first vertex of the dyad, both endpoint rows are in the dyad, so the labels are distinct primes in \((2N,4N)\). Consequently, since the forest contains every sufficiently large odd row, in every large dyad there is an antichain of size at least \((1/4-o(1))\log N\) (partition the induced poset into levels of its longest chains). If the strict lower-side bound is improved to \(p\le (2-\varepsilon)n\) with fixed \(\varepsilon>0\), then \(m<(1-\varepsilon)n\), each dyadic chain is bounded in length in terms of \(\varepsilon\), and the antichain has size \(\gg_\varepsilon N\).

There is a finite all-height check for the first nine positive odd **parent** rows: no \(m\le17\) has any outgoing edge. This is not a cutoff on \(p\). To verify it, factor \(m!+1\) completely for those nine \(m\), discard divisors \(p\le2m+1\), and for each remaining prime test the unique child \(n=p-1-m\) modulo \(p^2\). The [exact Node BigInt verifier](../checks/factorial-odd-reflection-forest-small-roots.cjs) checks the factorization products, verifies every listed prime by trial division and runs the factorial recurrence for all 12 candidate edges (including primes \(39{,}916{,}801\), \(46{,}271{,}341\), and \(75{,}024{,}347\)). In each candidate the child has valuation exactly one, not two. The full factorial residue scans for shifts through \(+1\) separately show no strict lower-side odd square owner at \(p\le30{,}000{,}000\); see the [small-prime census](factorial-square-census.md) and [wide signed extension](factorial-wide-shift-square-census.md).

For fixed positive coprime \(a,b\), the same reflection converts an exterior owner of \(a n!+b\) at an odd child into an ordinary prime divisor of \(b m!+a\) at its odd parent, since \(a n!\equiv-b\bmod p\). An eventual strict lower-side cover of **both** shifted forms on odd rows would similarly give a two-type forest with alternating labels, finite branching, and the same chain bound. None of this rules out an infinite branch from a larger root or a covering assignment that uses the midpoint or the upper side.


### A square-root antichain bound for the odd-row forest

In fact the width required of any covering forest is at least \((2/(3\sqrt3)-o(1))\sqrt N\) in each dyad, not merely logarithmic. The additional input is an ordinary Wilson marker, so the small-gap exclusion below does not need a square test.

For an odd \(n\) and a strict lower-side owner \(p=2h+1\), set \(u=n-h>0\). The parent is \(m=h-u\), so the edge gap is \(n-m=2u\). Wilson gives \((h!)^2\equiv(-1)^{h+1}\bmod p\), and
\[
 n!\equiv h!\,\frac{(2u-1)!!}{2^u}\pmod p .
\]
Because \(n=h+u\) is odd, \((-1)^{h+1}=(-1)^u\). Consequently the very first-power condition \(p\mid n!+1\) forces
\[
 p\mid 4^u-(-1)^u((2u-1)!!)^2 .
\]
The marker is nonzero by parity, and its log absolute value is at most \(2u\log(2u)+O(u)\). Since candidate primes in the dyad exceed \(N\) and \((p,u)\) determines the row, the number of odd rows in \([N,2N)\) having any such candidate with \(u\le C\sqrt N\) is at most
\[
 \frac1{\log N}\sum_{u\le C\sqrt N}\bigl(2u\log(2u)+O(u)\bigr)
     = (C^2/2+o(1))N
\]
for each fixed \(C>0\). Therefore, for \(0<C<1\), at least \(((1-C^2)/2-o(1))N\) of the odd rows have a chosen forest edge of length greater than \(2C\sqrt N\) under the complete-cover hypothesis. Along a chain, successive vertices from this good subset differ by more than \(2C\sqrt N\), even if other ancestors lie between them, because the later vertex's immediate parent is at least as large as its earlier ancestor. Each chain thus has at most \(\sqrt N/(2C)+1\) such vertices. The good subset has an antichain of size at least \((C(1-C^2)-o(1))\sqrt N\), by grouping it by chain height, and \(C=1/\sqrt3\) gives the stated constant.

There is also a complementary endpoint observation: rows with a strict lower-side owner whose parent \(m\) is at most \(A\sqrt N\) count at most \((A^2/8+o(1))N\), because \(m\) is odd, each prime divides \(m!+1\), and
\[
 \frac1{\log N}\sum_{\substack{m\le A\sqrt N\\m\text{ odd}}}\log(m!+1)
       =(A^2/8+o(1))N .
\]
Thus the two estimates can simultaneously force any chosen parent to be away from zero and from the child, on a positive proportion of rows whenever \(A^2/8+C^2/2<1/2\). They do not exclude lower-side owners between these two windows.


One can improve the leading width constant to \((2/3-o(1))\sqrt N\) by integrating gap costs. This applies even to the full reachability poset of the reflected graph, regardless of whether there is a cover. For each odd row \(n\) let \(d(n)\) be the shortest incoming gap (infinite if none) in the full graph. The marker argument shows \(\#\{n:d(n)\le 2C\sqrt N\}\le(C^2/2+o(1))N\) for \(0\le C\le1\). Integrating the complement, or first summing on a fixed mesh and then refining it, gives
\[
 \sum_{\substack{N\le n<2N\\n\ \mathrm{odd}}}
        \min(d(n),2\sqrt N)\ \ge\ (2/3-o(1))N^{3/2}.
 \tag{12}
\]
Associate to row \(n\) the half-open interval \((n-\min(d(n),2\sqrt N),n]\). The intervals lie in a range of length \(N+2\sqrt N\), and their total length is bounded below by (12). At a point of maximum overlap, at least \((2/3-o(1))\sqrt N\) intervals meet. Their rows form an antichain in a **single window of width \(2\sqrt N\)**: if \(n<n'\) are two such rows and \(x\) is the point of overlap, then \(n\ge x>n'-d(n')\) when \(d(n')\) is finite. Any ancestral path from \(n\) to \(n'\) would require a final predecessor at most \(n'-d(n')\), impossible. A vertex with infinite \(d\) simply has no predecessor. This holds even if one allows *ordinary* divisibility at the child when making the graph, since the marker required only first-power divisibility. A covering forest is a subgraph, so its reachability poset cannot have smaller width.

For the two-type version with fixed positive coprime \(a,b\), use the corresponding marker \(b^2 4^u-(-1)^u a^2((2u-1)!!)^2\) at a child of type \(a n!+b\), and the exchanged marker at the other type. Its log-height bound is the same up to \(O_{a,b}(u+1)\). Unlike the unit case a marker can vanish at a fixed \(u\), but there is at most one even \(u\ge2\) per type: \((2u-1)!!/2^u\) is strictly increasing for \(u\ge1\), and the odd-\(u\) marker is positive. Any such fixed line accounts for only \(O(N/\log N)\) rows by the prime number theorem. Thus (12) holds with twice its right side when summing the two types, and the same overlap argument finds an antichain of that size in a single window of width \(2\sqrt N\).


A complete strict lower-side cover would also force **infinitely many branching parents**. Indeed restrict any chosen covering forest to odd vertices at most \(2N\); parents stay in this restriction, and the number \(R\) of roots is fixed for large \(N\). The number of leaves is \(R+\sum_m(\deg^+_{\le2N}(m)-1)_+\), and it dominates the width since incomparable vertices must have distinct descendant leaves in a forest. The localized antichain bound therefore gives
\[
 \sum_m(\deg^+_{\le2N}(m)-1)_+\ \ge\ (2/3-o(1))\sqrt N-R .
\]
Equivalently, at the overlap cut in the localized argument there are that many chosen edges from parents below the cut into the one short block above it, apart from at most \(R\) roots. In particular, to disprove an eventual strict lower-side cover it would suffice to show that only finitely many odd \(m\) have two distinct primes \(p>2m+1\) dividing \(m!+1\) whose reflected rows \(p-1-m\) lift to depth two. No such double-lift estimate is proved here. Large width alone does not imply many infinite rays, because finite branches may contribute to the width.

### Quantitative requirements on branching parents

The necessary branching excess also gives three more precise targets for the same-parent square-lift problem. Suppose, as above, that every sufficiently large odd row has a strict lower-side square owner, and choose one such owner for each row. In the induced forest on rows at most \(X\) define
\[
 S(X)=\sum_m(\deg^+_{\le X}(m)-1)_+ .
\]
The localized width estimate implies \(S(X)\gg\sqrt X\) for all sufficiently large \(X\), since the number of roots is fixed. It is this excess, not merely the number of distinct branching parents, that needs to be bounded to obtain a contradiction.

1. Let \(m_1<m_2<\cdots\) be the parents with at least two children in the entire chosen forest. Every \(p>2m+1\) labelling a child divides \(m!+1\), hence \(\deg^+(m)\le\log(m!+1)/\log(2m+1)\ll m\). Applying the excess bound immediately below \(m_{j+1}\) shows \(\sqrt{m_{j+1}}\ll\sum_{i\le j}m_i+1\ll j m_j+1\). Thus \(m_{j+1}\ll j^2m_j^2\). Taking logarithms and iterating, using convergence of \(\sum_{j\ge1}2^{-j}\log(j+1)\), gives \(\log m_j=O(2^j)\). In particular the number of distinct branching parents up to \(X\) is at least \(\log_2\log X-O(1)\).

2. For each parent, order its children increasingly and call the second and later children secondary. Then \(S(X)\) counts exactly the secondary children through \(X\). Summation by parts and \(S(t)\gg\sqrt t\) imply
\[
 \sum_{\substack{n\le X\\n\text{ secondary}}}n^{-1/2}\gg\log X.
\]
It would therefore suffice to bound the sum in the full graph over unordered distinct prime pairs \(p<q\) both giving reflected squared children of the same parent \(m\), with \(q-1-m\le X\), giving each such pair weight \((q-1-m)^{-1/2}\), by \(o(\log X)\). Indeed each selected secondary child contributes at least its pair with the first selected child.

3. Let \(B(X)\) be the number of branching parents of the prefix forest. Order all selected children of each such parent and sum the consecutive sibling gaps. Telescoping bounds the sum by \(XB(X)\), while the number of consecutive sibling pairs equals \(S(X)\). Thus at least half these \(\gg\sqrt X\) pairs have gaps \(O(B(X)\sqrt X)\). The same gaps are differences of their two prime labels. Sparse branching in a hypothetical cover would therefore force many concentrated distinct-prime lift pairs. Even without any branching sparsity assumption, the local antichain argument above requires \(\gg\log X\) **distinct** parents to supply the edges crossing its cut into a window of length \(O(\sqrt X)\): for any given parent the candidate child primes are in an interval of that length, containing \(O(\sqrt X/\log X)\) primes by the uniform interval upper bound. These distinct parents need not themselves branch.

These are necessary conditions only. The available ordinary-divisibility bound on a single parent's degree allows all of them; no estimate excluding the required same-parent square lifts has been proved.


## Increasing reflection paths and a hypothetical upper-side cover

Consider the full ordinary reflected graph on positive odd integers: join \(n<m\) by an increasing edge if \(p=n+m+1\) is prime and \(p\mid n!+1\). Wilson's reflection gives \(p\mid m!+1\) as well, so this is the same ordinary graph used above. Edges need not be chosen by a square cover.

Put \(u=(m-n)/2\ge1\), \(h=n+u\), and \(A_u=(2u-1)!!\). Then \(p=2h+1\) and
\[
 (h!)^2\equiv(-1)^u,\qquad
 h!\equiv n!(-1)^u A_u/2^u\pmod p.
\]
Hence
\[
 p\mid M_u,\qquad M_u=A_u^2-(-1)^u4^u\ne0.             \tag{13}
\]
Nonvanishing follows from parity. This is the same marker as in the preceding lower-side argument up to sign. It also has a bilateral square refinement:
\[
 \frac{m!}{n!}\equiv
 \prod_{j=1}^u\frac{p^2-(2j-1)^2}{4}
 \equiv (-1)^uA_u^2/4^u\pmod {p^2}.
\]
Consequently, if both endpoints have depth two at \(p\), then \(p^2\mid M_u\); conversely that marker divisibility and a square contact at either endpoint imply a square contact at the other. Ratios are unit ratios since \(m<p\).

### A uniform path-length bound

Take any increasing path with all vertices in \([N,N+Y]\), where \(1\le Y\le N\). Let \(L\) be its edge count, and weight an edge by one, or by two if it is a bilateral square edge. Its prime labels are strictly increasing, so are distinct; for a given \(u\) the product of the labelled primes raised to their weights divides \(M_u\). Thus the cumulative weighted edge count \(F(t)\) for half-gaps \(u\le t\) satisfies
\[
 F(t)\le \frac{\sum_{1\le u\le t}\log |M_u|}{\log(2N)}
       \le \frac{t^2\log t+O(t^2)}{\log(2N)}\qquad(t\ge1).
 \tag{14}
\]
Here \(\log |M_u|\le2u\log(2u)+O(u)\), and the constants are absolute. In particular the unweighted head count is bounded by the same expression. The sum of the half-gaps is at most \(Y/2\). For every \(T\ge1\), integration over \([0,T]\) gives
\[
 Y/2\ \ge\ TL-\int_0^T F(t)\,dt
 \ \ge\ TL-\frac{T^3\log T/3+O(T^3)}{\log(2N)}.
\]
Choose \(T>1\) by \(T^3\log T=(3/4)Y\log(2N)\). This tends to infinity uniformly for \(Y\ge1\). Then
\[
 \boxed{\quad L\le \left(\frac34+O(1/\log T)\right)\frac{Y}{T}.\quad}       \tag{15}
\]
In particular, if \(Y=N^{\delta+o(1)}\), \(0<\delta\le1\) fixed, this is
\[
 L\le \left((3\delta/16)^{1/3}+o(1)\right)Y^{2/3}.     \tag{16}
\]
For \(Y=N\), summing the dyadic edge bounds along any increasing infinite ray, with at most one additional crossing edge per dyadic boundary, implies that its \(j\)-th vertex is \(\gg j^{3/2}\). For a wholly bilateral-square path the bound (16) has coefficient \((3\delta/32)^{1/3}\), since its head count in (14) is at most half the weighted bound. This does not imply that every edge of a square-owner cover is bilateral.

There is a mixed-depth bound in a dyad as well. Suppose along a subsequence the numbers of other and bilateral-square edges divided by \(N^{2/3}\) tend respectively to \(a,b\). The ordinary bound already makes these normalized counts bounded. Uniformly for fixed \(s>0\), the weighted head count at \(t=sN^{1/3}\), divided by \(N^{2/3}\), is at most \(s^2/3+o(1)\). If \(A=s^2/3\), the unweighted head count is bounded by \(\min(A,(A+a)/2,a+b)+o(1)\): it uses at most \(a\) units of single-weight edges. Integrating the complement of this upper bound, with a factor of two for the full gaps, yields
\[
 1\ge \frac{2\sqrt3}{3}\bigl[a^{3/2}+(a+2b)^{3/2}\bigr].
\]
For clarity, integrate \(2(a+b-s^2/3)\) from \(0\) to \(\sqrt{3a}\), then \(2(a+b-(s^2/3+a)/2)\) from \(\sqrt{3a}\) to \(\sqrt{3(a+2b)}\). The two integrals sum to the displayed expression. The limiting integration follows by taking fixed meshes, using (14), and then refining the mesh.

Since all edges increase, any chain in the reachability order restricted to \([N,N+Y]\) lies on a path entirely within that interval (concatenate the connecting paths). The resulting chain bound means every polynomial-length interval \(Y=N^{\delta+o(1)}\) has an antichain of at least \(((1/2)(16/(3\delta))^{1/3}-o(1))Y^{1/3}\) odd vertices: assign each vertex the length of its longest preceding chain within the interval and group by equal length. This assertion holds without assuming any square cover.

### Upper-side square-cover consequence

The localized antichain estimate above also has an outgoing version. Write \(d^\uparrow(n)\) for the smallest full outgoing ordinary gap, infinite if there is none. For odd \(n\in[N,2N)\), the number having \(d^\uparrow(n)\le2C\sqrt N\) is at most \((C^2/2+o(1))N\) for fixed \(0<C\le1\), by (13): each pair \((p,u)\) determines its lower row uniquely, and \(p>2N\). Therefore
\[
 \sum_{\substack{N\le n<2N\\n\ {\rm odd}}}\min(d^\uparrow(n),2\sqrt N)
 \ge(2/3-o(1))N^{3/2}.
\]
The intervals \([n,n+\min(d^\uparrow(n),2\sqrt N))\) overlap at some \(x\) in at least \((2/3-o(1))\sqrt N\) instances. Their source rows lie just below \(x\) and are incomparable: the first outgoing edge of any path from such a row must reach strictly beyond \(x\), or reach \(x\) only if its interval ends there, in which case the interval is not counted. In particular it cannot reach another counted row.

Suppose every sufficiently large odd row has a strict upper-side square owner \(p>2n+1\), and choose exactly one such outgoing edge \(n\to p-1-n\) at each late row. The resulting rays increase indefinitely. Every source of the preceding antichain has its first chosen edge crossing the cut \(x\). If the selected graph has a finite number \(R\) of eventual tail classes (two rays are equivalent when they eventually coincide), then for these \(k\) sources the merger excess over vertices above \(x\) must be at least \(k-R\):
\[
  \sum_{m>x}(\deg^-(m)-1)_+\ge k-R.
\]
Indeed each selected ray has one continuation, and any finite collection of coalescing rays requires at least one unit of merger excess for each reduction in the number of distinct rays. One can take their finite initial paths up to their first common vertices to see this without passing to an infinite sum of paths. Since \(k\gg\sqrt N\), a complete strict upper-side cover forces infinitely many tail classes or infinitely many distinct merger vertices. In addition, its first edges from this cut have \(\gg\log N\) distinct targets, since for fixed \(m\) their prime labels \(p=m+n+1\) are contained in an interval of length \(O(\sqrt N)\), containing \(O(\sqrt N/\log N)\) primes.

An upper height bound \(p\le Bn\), even if imposed, does not by itself bound merger locations. The unrestricted upper-side and lower-side singleton problems remain open.


### Local cuts for arbitrary mixed-direction odd square covers

The same marker gives a necessary condition on a hypothetical cover without either a height bound or a choice of side. Suppose that each odd row in \([N,N+Y]\), \(Y=N^{\delta+o(1)}\), has a selected square owner for \(n!+1\), with fixed \(0<\delta\le1\). Discard the midpoint selections \(p=2n+1\); there are only \(O(Y/\log Y)=o(Y)\), by the uniform prime interval bound. For every other selection reflect to \(m=p-1-n\) and orient the corresponding ordinary edge from source \(n\) toward that target \(m\), whether it increases or decreases. Write \(d(n)=|m-n|=2u\).

For each pair \((p,u)\) there are at most two such directed selections, one at each endpoint; if both are selected then both endpoints are square contacts and \(p^2\mid M_u\). Therefore the number of directed selections counted at \(u\le C\sqrt Y\) is bounded by
\[
 \frac{\sum_{u\le C\sqrt Y}\log |M_u|}{\log N}
 \le (\delta C^2/2+o(1))Y,\quad C>0\text{ fixed}.
\]
In this argument charging a bilateral edge twice is essential: no extra factor of two is needed in the log-height budget. Integrate the number remaining up to \(D=2\sqrt{Y/\delta}\), using a fixed mesh and then refining. This gives
\[
 \sum_{n\ {\rm retained}}\min(d(n),D)
 \ge(2/(3\sqrt\delta)-o(1))Y^{3/2}.
\]
Associate to each source the initial segment of length \(\min(d(n),D)\) directed toward its actual target. All these segments lie within an interval of length \(Y+2D\). Some cut \(x\) therefore crosses at least \((2/(3\sqrt\delta)-o(1))\sqrt Y\) selected directed edges, with sources at distance at most \(D\) from \(x\). The cut may be chosen away from integer endpoints. At least half the edges are distinct undirected edges, and \(\gg_\delta\log Y\) distinct targets are needed, again by the uniform prime interval estimate for \(p=m+n+1\) when \(m\) is fixed and the source lies in a window of length \(2D\).

The crossing edges also contain a matching of \(\gg_\delta\log Y\) pairwise vertex-disjoint undirected edges. Each vertex is the source of at most one selected edge and the target of at most \(O_\delta(\sqrt Y/\log Y)\) crossing edges from the compact source window. The undirected graph therefore has this degree bound plus one, and a greedy matching has the stated size.

There must also be \(\gg_\delta Y^{1/6}\) distinct prime labels on these directed edges. To see this, for each fixed \(p\) the source rows lie below \(p\) in a window of width \(O(D)\). Among consecutive occurrences of the same prime, at most \(h\) can have a given physical gap \(h\), since the starts are distinct residues modulo \(p\) satisfying the transfer polynomial of degree \(h\). Splitting the gaps at \(D^{1/3}\) bounds the number of occurrences of that label by \(O(D^{2/3}+1)=O_\delta(Y^{1/3})\). Divide the directed crossing count by this bound. Directions can mix, so the source set need not be an antichain.

For the full ordinary increasing graph, the outgoing-only interval argument of the previous subsection extends to \([N,N+Y]\) unchanged, with minimum outgoing gaps and the same \(D\). Its count bound above uses the ordinary \(p\mid M_u\), with each pair \((p,u)\) contributing only its lower row. No covering assumption is needed; rows without any outgoing edge have infinite minimum gap. It gives an antichain of at least \((2/(3\sqrt\delta)-o(1))\sqrt Y\) vertices in a single window of width \(D\) just below a cut. This is stronger than the global antichain count obtained from (16); the path-length statement itself remains a separate bound.

The mixed cut result applies to every sufficiently late polynomial-length row interval if a complete odd square cover exists. It does not rule out the required collection of isolated square contacts.
