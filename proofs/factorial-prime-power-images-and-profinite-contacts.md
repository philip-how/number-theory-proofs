# Factorial images modulo prime powers and profinite square contacts

*AI-assisted proof note, 16 December 2026. The metric and topological statements below are on profinite shifts, not on fixed ordinary integers.*

For an odd prime \(p\) and \(e\ge2\), write
\[
 V_e(p)=\{n!\bmod p^e:1\le n<p\}.
\]
Then
\[
 |V_e(p)|\ge \tfrac14\,\pi(p-1)^{e/(e+1)}.
\]
In particular \(|V_2(p)|\gg(p/\log p)^{2/3}\) pointwise. The same argument works on any interval of rows, with the count of prime steps contained in the interval in place of \(\pi(p-1)\); a fixed proportional interval inside \([1,p-1]\) preserves the asymptotic order.

## A high-girth graph

Make a bipartite graph with two copies of \(V_e(p)\). For every prime \(q<p\), put an edge from \((q-1)!\) on the left to \(q!\) on the right, labelled \(q\). These edges are distinct: their endpoint ratios recover the labels in \((\mathbb Z/p^e\mathbb Z)^\times\). An alternating cycle of length \(2j\le2e\) would give equality modulo \(p^e\) between the products of the \(j\) alternating labels. Both products are positive and below \(p^j\le p^e\), so they are equal as integers, contrary to unique factorization and distinctness of the edge labels. Thus the graph has no cycles of lengths \(4,6,\ldots,2e\).

If \(v=|V_e(p)|\) and \(E=\pi(p-1)\), delete vertices of degree strictly below \(E/(2v)\) until none remain. A nonempty subgraph remains since otherwise the total removed edge count would be strictly below \(E\). If \(E/(2v)\ge2\), a nonbacktracking breadth-first tree through radius \(e\) has at least \((E/(2v)-1)^e\) distinct vertices by the girth. This gives \(2v\ge(E/(4v))^e\), which yields the asserted lower bound. The case \(E/(2v)<2\) is immediate.

A variant uses the joint label \((n!\bmod p,H_n^{(1)},\ldots,H_n^{(e-1)})\), with \(H_n^{(i)}=\sum_{a\le n}a^{-i}\bmod p\) and fixed \(e<p\). Use all steps \(2\le q<p\) and recover each label from the factorial coordinate. A cycle of length \(2j\le2e\) would equate the products of the two lists of \(j\) reciprocals and their first \(j-1\) power sums; Newton's identities then equate the lists as multisets. This again contradicts the distinct labels, giving \(\gg_e p^{e/(e+1)}\) joint labels. In particular the tame factorial–harmonic pair has \(\gg p^{2/3}\) distinct labels pointwise.

## An exact metric dichotomy

Put independent normalized Haar probability on each \(c_p\in\mathbb Z_p\setminus p^2\mathbb Z_p\), and call \(p\) a square contact at row \(n\) if \(c_p+n!\in p^2\mathbb Z_p\). The following criterion is exact:
\[
 \text{almost surely infinitely many rows have a square contact}
 \quad\Longleftrightarrow\quad
 \sum_p\frac{|V_2(p)|+|V_1(p)|}{p^2-1}=\infty .
\]
For \(1\le n<p\), the forbidden residues \(c_p\equiv-n!\bmod p^2\) form \(|V_2(p)|\) unit classes. For \(p\le n<2p\), write \(n=p+a\), \(0\le a<p\). Then \((p+a)!/p\equiv-a!\bmod p\) by Wilson's theorem, giving \(|V_1(p)|\) distinct nonzero multiples of \(p\) modulo \(p^2\). Including \(a=0\) does not change the set. For \(n\ge2p\), \(p^2\mid n!\) and \(c_p\) is outside that residue class. The displayed sum is consequently the sum of the probabilities of independent prime-coordinate events. Borel–Cantelli gives the dichotomy in the number of contact primes; the contact rows are unbounded when there are infinitely many such primes, since for every finite initial row set the total remaining probability is summable. In the all-unit product model the corresponding criterion is just \(\sum_p |V_2(p)|/(p^2-p)\). The prime 2 makes no difference to convergence.

If the series converges, the probability of **no** contacts at any row is positive: the independent survival product is positive, since no individual prime coordinate covers its full allowed space. If it diverges, then almost surely there are infinitely many rows with exactly one squared prime, and that prime occurs at valuation exactly two. In fact cubic contacts across \(n,p\) are summable by \(n<2p\) and a probability \(O(p^{-3})\); the probability of two distinct squared primes in one row is \(O((\sum_{p>n/2}p^{-2})^2)\), also summable. For each fixed \(\epsilon>0\) almost surely every sufficiently late square witness \(p\) satisfies \(p\le n(\log\log n)^{1+\epsilon}\): the sum of larger-prime probabilities over \(n\) converges by the prime number theorem. The expected number of rows with a contact through \(X\) is \(O(\log\log X)\), from \(\sum_{p>n/2} p^{-2}\ll1/(n\log n)\). Markov and Borel–Cantelli along a sequence with \(\log\log X\) doubling show an almost-sure count \(O_\epsilon((\log\log X)^{1+\epsilon})\) for each \(\epsilon>0\), whether or not the series diverges.

The graph lower bound does not decide this series: the exponent \(2/3\) is too small to force divergence. An average lower bound close to \(p/\log\log p\) on sufficiently many primes would be enough. Nor would the divergence alone select any ordinary integer \(c\).

## The topology gives a different notion of genericity

In the product topology on the same allowed space, a residual set of shifts has infinitely many distinct exact valuation-\(e\) contacts at **each** fixed row \(n\), for every integer \(e\ge2\). Indeed given any finite-coordinate cylinder, choose an unused prime \(p>n\) beyond any prescribed size and prescribe \(c_p\equiv-n!+p^e\bmod p^{e+1}\). This is an allowed unit coordinate and specifies an open subcylinder. For each \(n,e\) and prime bound the union over such \(p\) is open dense; Baire's theorem applies to their countable intersection. Thus topological genericity and Haar genericity cannot be interchanged here. In particular neither is a recurrence theorem for a fixed positive squarefree integer shift.

## Global collision gaps from a ramified Frobenius lift

For every fixed \(H\), there is a positive-density set of primes \(p\) such that \(n!\bmod p\), and hence \(n!\bmod p^2\), never repeats at any gap \(1,\ldots,H\) anywhere in \(1\le n<p\). More generally, for a fixed finite nonzero odd shift menu, these primes can simultaneously exclude paired same-prime contacts at every gap \(2,\ldots,H\) for every pair of shifts in the menu.

Let \(L\) be the compositum of the splitting fields of the finitely many polynomials \(aP_h(T)-b\), with odd nonzero \(a,b\), where \(P_h(T)=\prod_{j=1}^h(T+j)\). For factorial collisions use \(a=b=1\). At a chosen place above 2, every root is integral because \(a\) is odd. No root reduces to an element of \(\mathbb F_2\): every consecutive product with \(h\ge2\) is even there, whereas \(b\) is odd. Pick **any lift** of the residue-field arithmetic Frobenius to the decomposition group at this place. Such a lift exists even if 2 ramifies. If the lift fixed a characteristic-zero root, the root's residue would be fixed by \(x\mapsto x^2\), a contradiction. Thus it moves every root of all the polynomials at once. Its Chebotarev class gives the required primes, after excluding the finitely many bad-reduction primes. At a good prime, distinct characteristic-zero roots remain distinct after reduction, so an \(\mathbb F_p\) root would give a fixed point. If a polynomial is not initially separable, take its distinct-root factors. To work with monic integer polynomials one may scale the variable to \(Y=aT\).

A collision in the factorial table at gap \(h\) requires \(P_h(n)\equiv1\), by cancellation of the unit \(n!\). The case \(h=1\) is impossible in the stipulated rows. Two shifted contacts with odd shifts \(c_1,c_2\) require the transfer \(c_1 P_h(n)\equiv c_2\); for large \(p\) all these shifts are units. The same construction therefore applies to the whole finite menu at gaps \(h\ge2\).

### An unconditionally growing gap

For same-factorial collisions, the splitting degree at odd \(h\) is at most \(h!\), while at even \(h\) the centered reflection pairs the roots and the degree is at most \(2^{h/2}(h/2)!\). A possible central root is rational and costs no degree. Thus \(\log [L:\mathbb Q]\le(3/8+o(1))H^2\log H\), summing over the odd and even indices. For **both** signs \(P_h\pm1\), the two odd-\(h\) fields coincide by reflection, so the analogous constant is \(1/2\). All roots have magnitude at most \(h+1\), and the log discriminant of the monic squarefree part is \(O(h^2\log(2h))\). For each irreducible factor the splitting field is the compositum of its conjugate root fields, so its root discriminant is bounded by the product of their root discriminants, at most the absolute polynomial discriminant. It follows that the log root discriminant of \(L\) is \(O(H^3\log H)\).

Adjoin a quadratic field with squarefree radicand divisible by 2 and each odd bad-reduction prime, making every such prime ramified. Also adjoin \(\zeta_q\) for a prime \(H<q<2H\). This costs at most a factor \(2(q-1)\) in degree and preserves the polylogarithmic-in-degree root-discriminant bound above. A 2-Frobenius lift now also acts on \(\zeta_q\) by squaring, so any unramified prime \(p\) in its conjugacy class satisfies \(p\equiv2\bmod q\) and \(p\ne2\), hence \(p>H\). The [Lagarias–Montgomery–Odlyzko least-prime theorem as stated by Lichtenstein, Theorem 2.2](https://doi.org/10.1090/S0002-9939-08-09333-7) gives \(p\le 2D_L^A\) with absolute \(A\). Consequently \(\log\log p\le(3/8+o(1))H^2\log H\). As \(p>H\), this proves that infinitely many primes have a globally collision-free factorial gap through
\[
 (\sqrt{16/3}-\epsilon)\sqrt{\frac{\log\log p}{\log\log\log p}}
\]
for each fixed \(\epsilon>0\). The both-sign constant is \(2-\epsilon\) for gaps starting at 2. With the checked Dedekind ERH input and the class-sensitive effective Chebotarev bound, one also gets such primes in every sufficiently large dyadic shell \([P,2P]\) at \(H=\lfloor c\sqrt{\log P/\log\log P}\rfloor\) for \(c<\sqrt{8/3}\) (both signs \(c<\sqrt2\)). The error is \(O(|C|\sqrt P(\log P+\log D_L/[L:\mathbb Q]))\), smaller than the main term \(\asymp |C|P/([L:\mathbb Q]\log P)\) in that range, using the [effective Chebotarev formulation in Cojocaru–Fouvry–Murty, Theorem 2.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf#page=7).

## Averaged local injectivity and a finite census

Across \(P\le p<2P\), the total number of collisions modulo \(p^2\) at gaps \(h\le H\) is \(O(PH^2)\): for each \(n,h\) the integer \(P_h(n)-1\) has log size \(O(h\log P)\) and hence at most \(O(h)\) distinct squared-prime divisors in the shell. A collision contributes to at most \(H\) different length-\(H\) windows. Thus for almost all primes in the shell, almost all such windows have \((1-o(1))H\) distinct factorial values if \(H=o(\sqrt{P/\log P})\); if \(H=o((P/\log P)^{1/3})\), almost all windows are exactly injective. This does not address collisions between distant windows.

A finite exact census of all 9,591 odd primes up to \(100{,}000\), using all 454,386,944 factorial residues \(n!\bmod p^2\) with \(1\le n<p\), found 5,861 injective tables and 4,783 unordered collision pairs. The independent-uniform unit benchmark is about 4,793.29 pairs. There was one triple fiber, at \(p=107\), with rows \(23,42,72\) and residue 6237, and no larger fiber. The largest number of pairs at one prime was five. These are finite data, not a lower bound on the global image size for almost all primes. The census is reproducible by maintaining the residue \(x\leftarrow xn\bmod p^2\) and a histogram for each prime; an increment of a bin of size \(j\) adds \(j\) pairs and \(\binom j2\) triples. All products in this range are less than \(10^{15}\), so exact 64-bit arithmetic suffices.

### A lower density \(\exp(-O(H^2))\) for the global cone

The Chebotarev class from the 2-Frobenius lift has density at least \(\exp(-O(H^2))\), with a menu-dependent constant for any fixed odd shift menu. This improves the density bound using the full splitting degree.

At odd gap \(h\), after monic scaling modulo 2 the polynomial is \(T^m(T+1)^{m+1}+1\) up to switching the two factors. Its derivative is nonzero at every root, since the roots avoid 0 and 1 and exactly one exponent is odd. At even gap \(h=2m\), the polynomial reduces to \((T(T+1))^m+1\), and every root has multiplicity \(L_h=2^{v_2(m)}\): the polynomial left on pulling out that power is separable. Put \(L_h=1\) for odd \(h\). The number of characteristic-zero distinct roots reducing to any given residue is at most \(L_h\).

A root in a \(j\)-cycle of the chosen Frobenius lift reduces into \(\mathbb F_{2^j}\). Hence its permutation on the roots at gap \(h\) has a number \(c_h\) of cycles bounded by \(O(h/D+L_h2^D)\), by splitting short and long cycles at \(D\). Take \(D=\lfloor\log H/(4\log 2)\rfloor\) for large \(H\). Since \(\sum_{h\le H} L_h\ll H\log H\) by summing the 2-adic valuations, \(\sum_{h\le H} c_h\ll H^2/\log H\).

The centralizer of a permutation with \(a_j\) cycles of length \(j\) has order \(\prod_j j^{a_j}a_j!\le \exp(O(h))c_h!\). Faithfully embed the field Galois group into the product of these symmetric groups. The log order of the centralizer of the chosen lift is at most \(O(H^2)+(\log H)\sum_{h\le H}c_h=O(H^2)\), with a fixed factor for the number of shift pairs. The Chebotarev density of its conjugacy class is the reciprocal of its centralizer order, proving the claim. In the same effective ERH shell range one consequently obtains \(\gg P\exp(-O(H^2))/\log P\) primes, which is \(P^{1-o(1)}\) at \(H\asymp\sqrt{\log P/\log\log P}\). This does not by itself increase the allowable cutoff in that error comparison.
