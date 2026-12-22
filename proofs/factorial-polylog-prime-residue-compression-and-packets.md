# Polylogarithmic-prime compression and multiplicative packets at actual factorial owners

AI-assisted proof note, 22 December 2026. All statements below are unconditional. They describe exact divisors and exact product congruences at an actual exterior square owner, not an approximate factorial comparison. They do not rule out an isolated owner.

Fix \(A>1\), fixed integer \(e\ge2\), and fixed nonzero signed integer \(c\). For density-one factorial rows \(n\), **every actual exterior owner**
\[
                   n<p\le n^A,\qquad p^e\mid n!+c
\]
has the following property. Every unit class modulo \(p^e\) has a squarefree representative \(R\mid n!\) of height \(p^{O_{A,e}(1)}\), all of whose prime factors lie in a fixed polylogarithmic-size interval
\[
                c_1(\log n)^C \le q\le c_2(\log n)^C
\]
for sufficiently large fixed \(C\). In particular choose \(R\equiv-c\bmod p^e\); then \(n!=A_0R\) is an exact factorization with \(A_0\equiv1\bmod p^e\). The removal of \(R\) preserves the entire factorial radical.

There is also an exact multiplicative packet decomposition, on the same density-one actual rows, with \(\gg n/\log n\) subexponential blocks of log height \(O(n)\), each congruent to one modulo the actual owner modulus, and a small exceptional residue \(R\) as above. A different matching construction covers \(1-o(1)\) of the original labels \(1,\ldots,n\) by disjoint constant-length packets of polynomial height, each congruent to one. These two decompositions have different support properties.

The density-one statement concerns actual owners; it is not asserted for every prime in the polynomial interval at every row.

## 1. Prime-only product characters

Work on a dyad \(X\le n\le2X\) and a prime band \(P\le p\le2P\), \(X\le P\le O(X^A)\). Let \(H=\lfloor(\log X)^C\rfloor\), \(S=\{q\text{ prime}:H/2\le q\le H\}\), \(s=|S|\asymp H/\log H\). We prove that, for any fixed small \(\eta>0\), at most \(O(P^\eta)\) primes in the band have a nonprincipal character modulo \(p^e\) with sum on \(S\) above \(sP^{-\gamma}\), where \(\gamma>0\) can decrease slowly with \(X\).

Take \(d_0=\lceil2e\log(2P)/\log H\rceil+1\), \(M=H^{d_0}\ge(2P)^{2e}\). The \(d_0\)-th power of the sum is \(\sum_{m\le M}a_m\chi(m)\), with \(a_m\) the number of ordered \(d_0\)-prime products from \(S\). Unique factorization gives \(a_m\le d_0!\), \(\sum a_m=s^{d_0}\), \(\sum a_m^2\le d_0!s^{d_0}\). Use the classical multiplicative large sieve for primitive characters (e.g. Iwaniec–Kowalski Theorem 7.13, also stated as Lemma 3.4 in [*Smooth numbers in arithmetic progressions to large moduli*](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A)):
\[
 \sum_{q_0\le(2P)^e}\frac{q_0}{\phi(q_0)}
           \sum_{\chi\bmod q_0}^{*}|\sum_{m\le M}a_m\chi(m)|^2
                    \ll (M+(2P)^{2e})\sum_m|a_m|^2 .
\]
Any nonprincipal character modulo \(p^e\) is induced by a primitive character of conductor \(p^j\), \(1\le j\le e\), and has the same values on \(S\) since \(H<p\). The number of bad primitive characters, hence of bad prime labels, is bounded by
\[
                      O(d_0!(H/s)^{d_0}P^{2d_0\gamma}).
\]
Uniformly in the polynomial \(P\) range,
\(\log(d_0!)\le(2e/C+o(1))\log P\) and
\(d_0\log(H/s)=o(\log P)\). Choose \(C>16e/\eta\), and \(\gamma=\eta/(8d_0)\). This gives the claimed \(O(P^\eta)\) count, with a margin.

## 2. Exact representation with distinct labels

For a good \(p\) put \(q_*=p^e\). The number of ordered \(d\)-tuples from \(S\) having product a prescribed unit \(v\bmod q_*\), by character orthogonality and Parseval, is
\[
 T_d(v)=s^d/\phi(q_*)+O(s(sP^{-\gamma})^{d-2}).
\]
The ratio of error to main is \(O(P^{e-\gamma(d-2)}/s)\). Choose \(d=\lceil 2e/\gamma\rceil+5\), so \(d=O_{e,\eta}(\log P/\log\log X)\); the same asymptotic is uniform for \(d,d-1,d-2\). Repeated labels occur in at most
\[
       \binom d2\sum_{q\in S}T_{d-2}(v/q^2)
                              \ll d^2s^{d-1}/\phi(q_*),
\]
a negligible fraction since \(d^2/s=o(1)\). Hence there is a distinct-label representation, giving a squarefree divisor \(R\le H^d=p^{O(1)}\); all these primes are \(\le H\ll n\) and have factorial valuation tending to infinity. This gives all classes, in particular the actual residual \(-c\). Removing a fixed number of such distinct-label packets still permits the same uniform representation: one may delete at most \(\tfrac12 sP^{-\gamma}\) labels, absorb the changed nonprincipal bound by replacing \(\gamma\) with \(\gamma/2\), and repeat.

To transfer the exceptional primes to rows, a fixed \(p>X\) can have only \(O(X^{2/3})\) rows \(X\le n\le2X\), \(n<p\), with \(p\mid n!+c\). Indeed if there are \(m\) such rows then at least half their consecutive gaps are \(O(X/m)\); for a fixed gap \(h\) the transfer polynomial \(\prod_{j=1}^h(T+j)-1\) has at most \(h\) roots modulo \(p\), and the physical start interval contains no duplicate residues. Summing the short-gap root counts gives \(m\ll(X/m)^2\), the claimed bound. The bad prime count over all bands times this occupancy bound is \(O(X^{2/3+A\eta+o(1)})=o(X)\) with \(\eta<1/(3A)\). This proves the asserted simultaneous theorem for every actual owner on the retained rows. It also applies to any fixed depth, with the corresponding choice of \(C\).

## 3. Exact subexponential packet factorization

Use \(K\) disjoint fixed dyadic polylogarithmic prime pools \(S_j\), with upper endpoints \(H_j=2^j H\), \(K\) a sufficiently large fixed constant. The same simultaneous character bound holds off an exceptional set \(O_K(P^\eta)\); choose common product length \(d=O(\log P/\log\log X)\) large enough for the representation estimates in all pools.

For an actual owner, reserve a distinct-label packet \(R\equiv-c\bmod p^e\) from one pool. For each prime \(\ell\le n\) outside the pools, target \(\ell^{-v_\ell(n!)}\) by a distinct-label product in one of the pools. We can allocate enough such packets without exceeding any factorial exponent, as follows.

In a pool \(S_j\) of size \(s_j\), choose up to \(M_j=\lfloor X s_j/(8H_j d)\rfloor\) packets, selecting each representation independently and uniformly among the distinct ordered representations of its required target. This is allowed for *any* collection of target residues. The representation count in §2 shows that any specified label appears in a random packet with probability at most \(2d/s_j\): put that label in a specified position and use the uniform \(T_{d-1}\) upper bound, then divide by the distinct tuple count. Thus the mean usage of any label in the pool is at most \(X/(4H_j)\), whereas its available factorial valuation, after the reserved packet is removed, is at least \(\lfloor X/H_j\rfloor-1\). A Chernoff bound for independent Bernoulli variables gives failure probability \(\exp(-\Omega(X/H_j))\) per label, so a union bound over all the polylogarithmically many labels in the fixed pools proves existence of an assignment respecting every valuation budget. Since \(M_j\gg_{A,e,\eta}X/\log X\), finitely many pools with \(K\) sufficiently large provide enough packets for every prime outside the pools.

Write \(R_\ell\) for the packet assigned to \(\ell\). The exact factorization is now
\[
         n!=R\, B_0\prod_{\ell\ {\rm outside\ pools}} B_\ell,\qquad
         B_\ell=\ell^{v_\ell(n!)}R_\ell\equiv1\bmod p^e,
          \qquad B_0\equiv1\bmod p^e .
\]
The remaining factor \(B_0\) consists only of unused powers of pool primes; its congruence follows from \(n!/R\equiv1\bmod p^e\) and the other block congruences. Each \(B_\ell\) has \(\log B_\ell\ll n\) since \(v_\ell(n!)\log\ell\le n\log\ell/(\ell-1)\) and \(\log R_\ell=O(\log n)\). Likewise \(\log B_0\ll_K n\), using the elementary prime-log reciprocal sum over the fixed number of dyadic prime pools. This produces the claimed exact subexponential packet decomposition.

## 4. A near-perfect matching of original factorial labels

There is another version without the prime-power grouping of §3. For all full integer label prefixes \([1,n]\), \(X\le n\le2X\), at all but \(O(X^\beta P^\eta)\) prime labels in \([P,2P]\), the nonprincipal character sums modulo \(p^e\) are \(O(X^{1-\delta})\) for some fixed \(\delta>0\). Here \(\beta,\eta>0\) are sufficiently small with \(\beta+A\eta<1/3\). To prove this, discretize prefix lengths by a grid of step \(\lfloor X^{1-\beta}\rfloor\); there are \(O(X^\beta)\) prefixes to test. For each one use the fixed \(d_0>2eA+2\) product moment and large sieve with \(M=(2X)^{d_0}\). Product coefficients satisfy \(a_m\le\tau_{d_0}(m)\) and \(\sum_{m\le M}a_m^2\ll_{d_0}M(\log M)^{d_0^2-1}\) (the usual divisor moment bound; it also follows from \(\tau_{d_0}^2\le\tau_{d_0^2}\) primewise). Mark as bad those primitive characters exceeding \(XP^{-\gamma_0}\) with \(\gamma_0>0\) sufficiently small; the large sieve gives \(O(P^\eta)\) exceptional prime labels per prefix. The grid union preserves the actual-row transfer of §2. Between grid points use the trivial bound by the grid spacing, yielding a fixed positive \(\delta\).

At an actual owner \(p>n\), all labels are distinct units modulo \(p^e\). Reserve the original labels corresponding to the small prime packet \(R\) of §2; there are \(O(\log n/\log\log n)\), so deleting them preserves the power saving. On the remaining labels the same Fourier argument gives uniform product counts for every fixed sufficiently large length \(d,d-1,d-2,d-3,d-4\), with repeats or finitely forbidden labels negligible. Take the uniform hypergraph whose vertices are remaining labels and whose edges are \(d\) distinct labels with product one modulo \(p^e\). Its vertex degrees are uniformly asymptotic to \(n^{d-1}/((d-1)!\phi(p^e))\), by specifying a vertex and counting the remaining product. Its maximum pair codegree is \(O(n^{d-2}/\phi(p^e))\). Choose the fixed \(d\) large enough that the degree tends to infinity and all the stated tuple counts have the required relative error. The [Pippenger–Spencer hypergraph edge-coloring theorem](https://doi.org/10.1016/0097-3165(89)90074-5) gives a chromatic index asymptotic to the common degree, so a largest color class is a matching covering \(1-o(1)\) of the vertices (there are asymptotically \(n/d\) edges per color). Its packets are disjoint original factorial labels, each has product \(\le n^d\) and congruent one modulo \(p^e\). The residual product of unmatched labels is also congruent one, since \(n!/R\) is, and has log height \(o(n\log n)\).

None of these compressions implies that \(R+c\), or the original factorial shift, lacks a square factor. In particular the representation in §2 works for every unit residue, not only the actual target, and the packet decompositions leave the actual congruence intact.

## 5. Superpolynomial exterior-prime heights

The representation part of §2 extends to a substantially larger prime range, without asserting the packet factorization or constant-length matching there. Fix e≥2, a small η<1/3, and 0<δ<1. Let L=log X, P≥X, U=log(2P); choose

    h=C U log(2U)/L,  H=floor(exp(h)),  S={prime q in [H/2,H]},

where C is a sufficiently large constant depending on e,η and require h≤δ L. In particular this range contains all P≤exp(c L²/log L) for sufficiently small fixed c>0. The same large-sieve estimate of §1 applies verbatim with d0=ceil(2e U/log H)+1, and its bad-label bound is

    O(d0! (H/s)^d0 exp(2d0 γ U)).

Here d0=O_e(L/(C log(2U)))+O(1); log(d0!)+d0 log(H/s)≤O_e(L/C)+o(L), because log(H/s)=O(log h) and h≤δ L. Set γ=η L/(8d0 U) and take C sufficiently large. The exceptional count per band is O(X^η), not O(P^η). All good p have every nonprincipal sum on S ≤s exp(−γ U).

The character count of §2 gives uniform distinct-label representations of every unit with d=ceil(2e/γ)+5=O(U/log(2U)) labels. Indeed the relative error is O(exp(eU−γ U(d−2))/s)=o(1), also at lengths d−1,d−2; the repeat error is O(d²/s)=o(1), since the minimum H in this range exceeds any prescribed power of L by taking C large. Thus R is squarefree, divides n! and preserves its radical on removal, with

    max prime dividing R ≤ exp(O(U log(2U)/L)),
    log R = O(U²/L).

There are O(L²) dyadic prime bands in the entire enlarged range. The actual-contact transfer of §2 therefore costs O(X^(2/3+η) L²)=o(X). On density-one rows, every actual exterior p^e owner up to exp(c (log n)²/loglog n) has this exact representation simultaneously for every unit, in particular the true residue −c of n!. For log p ≍ (log n)^B, fixed 1<B<2, this compresses the factorial transfer to distinct prime labels bounded by exp(O((log n)^(B−1) loglog n)) and total log height O((log n)^(2B−1)). No prime-power-free conclusion for the shifted factorial follows from this representation alone.

For moderate superpolynomial height the prime-by-prime grouping of §3 also extends. Fix ε>0 and suppose U≤L^(3/2−ε). Use K=ceil(C_0 U²/L²) disjoint dyadic pools with log upper endpoints h_j=h+j log 2, 0≤j<K, for a sufficiently large fixed C_0. Their largest log endpoint is o(L), and the same good-character argument is valid in every pool, choosing its moment d0,j and its own product length d_j=O(U²/(h_j L)). Both bounds have uniform constants, since h_j≥h and h_j=o(L). The exceptional set is O(K X^η) prime labels per band, and K is polylogarithmic, so the actual-row transfer still works. Each pool's capacity floor(X s_j/(8H_j d_j)) is ≫ X L/U² using s_j≍H_j/log H_j; their total capacity dominates π(2X) for large C_0. As before the representation counts are uniform, and Chernoff plus a union bound over all labels preserves the factorial valuations (all H_j=X^{o(1)}). Hence at an actual owner n!=R B_0 product B_ell, with each B congruent to one modulo p^e, R squarefree representing −c, and log B_ell=O(n+U²/L)=O(n) for each outside-pool prime. The remainder B_0 has log height O(nK)=o(n log n). This is the same exact factorial decomposition in a superpolynomial range; it does not establish a constant-length full-label matching there.

The compression in §5 is also uniform in growing depth. Write W=e log(2P), and use h=C W log(2W)/L with h≤δ L, d0=ceil(2W/log H)+1, γ=η L/(8d0 W). With the character threshold s exp(−η L/(8d0)), the large sieve takes maximum primitive conductor (2P)^e=exp(W), and gives O(X^η) bad labels since log(d0!)+d0 log(H/s)=O(L/C)+o(L). Fourier inversion requires length d=O(W/log(2W)), with the same uniform relative-error and distinctness estimates. Thus for all pairs of prime bands and integer e≥2 with W≤c L²/log L, the squarefree representative has prime support at most exp(O(W log(2W)/L)) and log height O(W²/L), with absolute constants once η,δ are fixed. Since there are only polylogarithmically many such pairs (P≥X), the actual-contact transfer remains o(X). In particular at polynomial prime heights the full simultaneous depth range extends to a sufficiently small constant times log n/loglog n. The resulting factorization n!=R A_0, A_0≡1 modulo the actual p^e, still imposes no obstruction to the occurrence of that owner.

## 6. Exact factorial power-kernel deletion, simultaneously at every exponent

There is a second, distinct form of compression that preserves the original factorial's full rth-power part, rather than its radical. Fix an owner-height bound A>1 and a fixed prime-power modulus depth h≥2. On density-one rows n, for every actual exterior p≤n^A with p|n!+c, the top prime interval

    S(n)={q prime : n/2<q≤n}

represents **every** unit modulo p^h by a product of a fixed number d=d(A,h) of distinct members. To verify this, work on X≤n≤2X and P≤p≤2P, X≤P≤O(X^A). Discretize n with grid spacing X^(1−β) where β>0 is small. The grid sets have size ≍X/log X by the prime number theorem. A fixed moment d_0>2hA+2 of their character sums has product coefficients ≤d_0! and second moment ≤d_0! |S|^{d_0}. Apply the primitive-character large sieve of §1 with product range (2X)^d_0. For any fixed η>0, choosing a sufficiently small γ>0 gives O(P^η) bad prime labels per grid set at threshold |S|P^(−γ). Choose β>Aγ and β+Aη<1/3. A grid set and its true S(n) differ in O(X^(1−β)) labels, so the power saving survives with a slightly smaller γ. The union of bad labels is O(X^β P^η). The actual-contact transfer of §2 gives O(X^(2/3+β+Aη+o(1)))=o(X) exceptional rows. For each good row and actual owner the Fourier and distinct-label argument of §2, now with fixed sufficiently large d, applies to S(n), yielding the asserted simultaneous representation of every unit.

Let F=n!, and for any integer r≥2 write F=D_r U_r^r with D_r the positive r-power-free class representative. Every q in S(n) has valuation exactly one in F, so divides D_r, for every r. Represent the true unit D_r modulo p^h by a product R of the d distinct top primes. Then R|D_r and

    F'=R U_r^r = F/(D_r/R) | F,    F'≡F mod p^h.

Its canonical r-free part is exactly R (no top prime divides U_r), so it has that kernel of polynomial size while retaining every exponent of the full original rth-power factor U_r^r. This works simultaneously for every integer r≥2, even growing r, with no union over exponents, since the character theorem represented every unit. For fixed r its log height remains (1−o(1))log F; for growing r only the exact factorization is asserted.

For actual p^e|F+c, choose h≥e+1 fixed. Put P=p^e, Q=(F+c)/P, Q'=(F'+c)/P and A_0=F/F'=D_r/R. Then A_0≡1 mod p^h and

    Q−Q'=F'(A_0−1)/P,   Q=A_0 Q'−c(A_0−1)/P,
    gcd(Q−Q',F)=F',      Q'≡Q mod p^(h−e).

The gcd equality follows at removed primes q|A_0 from v_q(A_0−1)=0 and p∤F, and at all other primes from F' carrying the full factorial exponent. If the original owner has exact depth e then the compressed divisor preserves exact depth. This preserves the actual quotient residues modulo every divisor of F' as well as modulo p^(h−e).

The exact preservation of the true F residue and quotient is important. If one ignores it, the universal top-prime representation can also manufacture a divisor of the same shape with p^e dividing its translate at an arbitrary good prime: simply target −c/U_r^r. Thus the modified shape alone cannot exclude the original owner. The additional origin constraint is the exact deleted product D_r/R≡1 mod p^h.

The top-pool statement also holds simultaneously for composite exterior moduli: every M≤n^B, for fixed B, all of whose prime factors are exterior ordinary owners p>n of n!+c, whether or not M itself divides n!+c. Use the same moment and grid with large-sieve conductor ceiling (2X)^B. Each nonprincipal character modulo M is induced from a primitive character of some conductor f>1 dividing M; its values on the top pool agree with the primitive character. For a bad conductor f in this range, choose a prime p|f. If this conductor can occur in such a modulus at a true row, then p>n and p|n!+c, hence it occurs at O(X^(2/3)) rows. Summing over the bad conductor labels and grid points as before proves the simultaneous density-one transfer without any union over products of actual owner primes. This includes arbitrary lift precision satisfying the modulus ceiling, and the top-pool representation and exact compression proof are unchanged.

The same composite-modulus proof gives a superpolynomial ceiling M≤exp(B (log n)^2/loglog n) for any fixed B<1/12. With L=log X and W_max=(B+o(1)) L²/log L, take d0=ceil(2W_max/L)+1, and threshold |S_l| X^(−γ/d0). The multiplicative large sieve with conductor ceiling exp(W_max) and product range (2X)^d0 gives a bad-conductor exponent budget

    log(d0!)+d0 log(2X/|S_l|)+2γ L ≤ (4B+2γ+o(1)) L.

Choose β>γ>0 sufficiently small that β+4B+2γ<1/3. Changing grid point to actual top pool preserves the polylogarithmic saving, as the number of changed labels is O(X^(1−β)). The same bad-conductor transfer over actual rows gives o(X). For uniform product representations choose d=O(W_max d0/L+1)=O(L²/(log L)²), with constants sufficiently large, so Fourier error and repeated-label proportion both tend to zero. The selected distinct top-prime kernel now has log height O(L³/(log L)²), and the full rth-power part is still preserved simultaneously at every r.

Finally this deletion can be chosen compatibly along a nested divisibility ladder of exponents r_1|r_2|⋯|r_k (k=O(log n)). Put V_j=U_{r_j}^{r_j}; then V_{j+1}|V_j. Start from R_k representing F/V_k modulo the good actual exterior modulus M. Descend j, selecting disjoint fresh top-prime packets T_j representing V_{j+1}/V_j modulo M, and put R_j=R_{j+1}T_j. The good-pool character bounds survive deletion of O(kd) labels, hence each selection is possible. All R_j consist of distinct top primes and divide F/V_j. Then F'_j=V_j R_j all divide n!, all are congruent to n! modulo M, and F'_{j+1}|F'_j with quotient congruent to 1 modulo M. The canonical r_j-free parts are the actual R_j, containing at most k−j+1 packets. Taking r_j=2^j through an exponent larger than every factorial valuation gives an exact nested actual-owner divisibility ladder from a large preserved factorial power part down to a small top-prime product, with the same quotient identity proved above when the modulus is a multiple of the actual owner. This is exact arithmetic structure; as with each single deletion, the ladder shape alone can also be manufactured at a good unrelated modulus.

The superpolynomial top-pool kernel representation can in fact be made polynomial in the modulus M, rather than the larger bound just given. In the same good-pool argument let W=log M and r_0=floor(W/log(2X)). Products of r_0 top primes are at most M; because they are units modulo M, equality modulo M forces equality as integers. Unique factorization and orthogonality therefore give the **exact higher moment**

    (1/φ(M)) Σ_χ |Σ_{q∈S(n)}χ(q)|^(2r_0) ≤ r_0! |S(n)|^r_0.

For r_0=0 this is interpreted as the trivial zeroth moment. If the relative nonprincipal character saving is δ=X^(−γ'/d0) (with fixed γ'>0, after the grid stability step), then the absolute error in the ordered d-tuple product count is bounded by r_0! |S(n)|^(d−r_0) δ^(d−2r_0). Its ratio to the principal term is at most

    φ(M) r_0! |S(n)|^(−r_0) δ^(d−2r_0).

The logarithm of the prefactor is O(L+r_0 log L)=O(L) throughout W≤B L²/log L. Choose d−2r_0 to be a sufficiently large constant times d0 (and allow a fixed margin for lengths d−1,d−2); this makes the relative error o(1). The repeated-label proportion is again O(d²/|S(n)|)=o(1). To keep the bound in terms of the actual W, discretize the allowed modulus log heights into O(log L) bands of ratios at most two, choosing the moment d0 separately with each band's upper height W_max≤B L²/log L, comparable to W. This extra polylogarithmic union changes none of the exceptional-row estimates. Thus d=O(1+W/L), and the canonical kernel selected from the top-prime pool has log height O(L+W)=O(W), since M has an exterior prime factor and W≥log X. All exact kernel-deletion, composite-modulus and nested-ladder conclusions remain valid in the enlarged range, with polynomial-in-modulus single-packet height.
