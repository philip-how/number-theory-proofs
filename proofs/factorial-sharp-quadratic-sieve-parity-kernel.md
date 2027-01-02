# Sharpened density-one factorial power-kernel cutoff using the dyadic quadratic large sieve — 2027-01-01 10:13 UTC

## Exact status / named input

This extends the published classical large-sieve result `proofs/factorial-small-parity-kernels.md` (cutoff coefficient 1/2). It uses as a named external theorem the extremely recent preprint Yujiao Jiang, Yuk-Kam Lau, Ziyang Tang, *The quadratic large sieve on dyadic intervals*, arXiv:2612.48721v1, 30 December 2026, Theorem 1.1, https://arxiv.org/html/2612.48721v1, HTML lines 75–85. The actual theorem and hypotheses were checked in its primary text, not a secondary report. It states that for M,N≥1, complex a_m supported on odd squarefree m∈[N,2N), the sum over positive squarefree d∈[M,2M) of |Σ_m a_m (d/m)|² is at most 25(M+N) Σ_m |a_m|². It admits both parities of d; negative discriminants are treated by absorbing (-1/m) into coefficients, as Remark 1.2 explicitly explains. This note is a deduction from that named theorem as stated; we have not independently reproduced its new proof. No fixed-shift squarefree-infinitude result.

## Theorem

Fix r≥0. For any fixed η>0 and sufficiently large n, let
Y_η(n)=exp(η (log n)²/loglog n).

The number of rows n≤X admitting any nonzero integer c with |c|≤n^r, n!+c≠0, and positive parity kernel K(n!+c)≤Y_η(n) is at most X^{η+o(1)}. Here K(m)=product of primes of odd valuation in |m|. At η=1 it is in fact
X exp(-(1+o(1)) log X/loglog X)=o(X).
The estimate also holds at the slightly larger moving cutoff
Y(n)=exp((1+λ/loglog n)(log n)²/loglog n)
for any fixed λ<1, with exceptional-row count at most
X exp(-(1−λ+o(1)) log X/loglog X).
All these are upper estimates, not claimed asymptotics.

Consequently for density-one rows n, simultaneously for all nonzero integer shifts |c|≤n^r, there is no square divisor a²|n!+c satisfying
a≥sqrt(n!+c) exp(−(1+λ/loglog n)(log n)²/(2loglog n))
for any fixed λ<1. In particular coefficient 1/2 in the old parity-kernel exponent is doubled to 1, hence the old 1/4 in the square-divisor upper endpoint is doubled to 1/2. This controls only near-upper-root owners, possibly composite square divisors, not arbitrary isolated moderate p².

## 1. Local discriminants and uniform fixed-discriminant row multiplicity

Work in X≤n≤2X, ignoring bounded small n. Choose one admissible c per row. Let
B=1+n!/c=D z², with D signed squarefree integer and z∈Q_{>0}; y=X/(2r+3).
As in the existing published note §1, for every prime ℓ≤y, v_ℓ(n!)>v_ℓ(c) for large X, and at ℓ=2 the difference is ≥3. Indeed for ℓ≤sqrt X the factorial exponent is ≫sqrt X, whereas v_ℓ(c)=O_r(log X); for sqrt X<ℓ≤y, v_ℓ(n!)≥floor(2r+3) and v_ℓ(c)≤2r+o(1). At odd ℓ≤y, B is a square unit by Hensel, and at 2 likewise by congruence mod 8. Hence D is odd, D≡1 mod 8, and χ_D(ℓ)=1 for every ℓ≤y, including D=1. Also |D|≤|c|K(n!+c), since the square class of B is the product of the square classes of n!+c and c.

For completeness, fixed D contributes O_r((log X)²) rows on X≤n≤2X, with constant uniform over D. Partition into O(log X) intervals [N,N+H] with H≤δN/log N for small fixed δ. Write e_p=v_p(N!), W=log N!, w_2=e_2 log 2. For each solution i, choose root label ± at each p≤N depending on the nearer root of Dz²=1 over Q_p whenever e_p>v_p(c_i), arbitrary otherwise. For true labels v_p(z_i−root)≥e_p−v_p(c_i)−1_{p=2}; follows by factorization and root separation (valuation 0 for odd p, 1 for p=2). Roots exist whenever needed (at 2, D≡1 mod8 independently). If z_i=z_j, then factorial ratio n_j!/n_i!=c_j/c_i implies gap ≤O_r(1); keep distinct z at bounded cost.

For distinct i,j, c_i c_j(z_i−z_j) is a nonzero integer: c_i z_i is rational whose square c_i(n_i!+c_i)/D is an integer, hence is integral. Its valuation at matching labels is at least e_p−v_p(c_i)−v_p(c_j)−1_{p=2}, including arbitrary labels where the right side ≤0. Therefore matching-label weighted agreement (Σ e_p log p over matches) is at most L0=(1/2)log((N+H)!)+O_r(log X), using |c_i c_j(z_i−z_j)|≪_r X^{O_r(1)}sqrt((N+H)!) and lost log weights ≤log|c_i c_j|+log2. Retain ≥half of rows on the same label at 2. Among k retained rows, each binary label column has ≥k²/2 ordered-pair matches, while 2 has k². Summing agreement gives k²(W+w_2)/2≤kW+k(k−1)L0. Since w_2=Θ(N) and log((N+H)!)-log(N!)≤H log(2N)≤2δN, we have (W+w_2)/2−L0≫N. Thus k=O_r(log X) and the claimed uniform row multiplicity follows.

## 2. Odd squarefree smooth bank in a fixed dyad

Put Q=X^{r+1}Y(2X), with Y the relevant cutoff (monotone eventually), and u=log Q/log y. In all cases η fixed or η=1+λ/loglog(2X), u∼η log X/loglog X and tends to infinity, with y∼_r X.

Write Ψ(t,y) for the number of positive y-smooth integers at most t, and ρ for the Dickman function. Classical Hildebrand uniform asymptotic Ψ(t,y)=tρ(log t/log y)(1+o(1)) is applicable for all Q/y²≤t≤2Q: log y∼log X≫(loglog t)^{5/3+ε}, Q/y²≥y for large X. A primary reference is A. Hildebrand, *On the number of positive integers ≤x and free of prime factors >y*, J. Number Theory 22 (1986), 289–307, or A. Hildebrand and G. Tenenbaum, *Integers without large prime factors*, J. Théorie des Nombres Bordeaux 5 (1993), 411–484, Thm 1.1. For the uniform Dickman ratio use r(v)=−ρ'(v)/ρ(v)=ξ(v)+O(1/v), where ξ(v)=log v+loglog v+O(loglog v/log v). See Ofir Gorodetsky, *Smooth integers and de Bruijn's approximation Λ*, Appendix A, Lemma A.4 (from de la Bretèche–Tenenbaum Lemma 3.7), and Lemma 2.1; https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/smooth-integers-and-de-bruijns-approximation/68FF9370894E1142B975BAC783DFF162. This gives r(v)=O(log(v+1)) uniformly. Thus for |δ|≤3,
ρ(u−δ)/ρ(u)=exp(O(|δ|log(u+1))),
and in particular ratio→1 if δ=O(1/log y).

Let A be all y-smooth integers m∈[Q,2Q), and S be the odd squarefree subset. Then |A|∼Qρ(u), since ρ(u+log2/log y)∼ρ(u). Even m∈A contribute asymptotically (1/2)Qρ(u), by scaling the interval by 2. For each fixed odd prime p, m∈A divisible by p² contribute asymptotically (1/p²)Qρ(u), by scaling by p². For uniform summation over odd p≤y, the contribution is at most Ψ(2Q/p²,y), which is ≪Qρ(u) p^{-2+O(log(u+1)/log y)} ≪Qρ(u)p^{-3/2}. This summable majorant holds because 2 log p/log y≤2 and log(u+1)/log y→0. By dominated convergence, total odd-prime square contamination divided by Qρ(u) tends to Σ_{odd p}p^{-2}<Σ_{m≥3}m^{-2}<∫_2^∞ t^{-2}dt=1/2. (Endpoint rounding ≤O(1) per fixed p is irrelevant; uniform bound handles the rest.) Removing evens and all odd-prime squares by the union bound proves |S|≫Qρ(u).

## 3. Sharp quadratic sieve transfer

For every admitted signed D, |D|≤(2X)^rY(2X)≤Q and χ_D(m)=(D/m)=1 for all m∈S since every prime factor of m≤y splits. For positive D this is directly the Jacobi symbol. For negative D absorb (-1/m) into the coefficients; then the sum still equals |S| at those |D|. Separate the signs. For each dyad M≤|D|<2M with M≤Q, choose the fixed input coefficients 1_S or 1_S(-1/m). JLT Theorem 1.1 gives
(# admissible D in that dyad)|S|² ≤25(M+Q)|S|≤50Q|S|.
Therefore total #D≤O(log(2Q)/ρ(u)), summing O(log Q) dyads. The local argument in §1 gives signed fundamental discriminants but the theorem even applies to all positive squarefree absolutes, so no omitted type. Trivial D=1 can be included in M=1 or counted separately. No assumptions about exterior owner positions, smooth predecessor, or fixed rational corridors occur.

## 4. Asymptotics and endpoint

For L=log X, l=log L, fixed η>0,
u=η L/l+O_r(1),
−logρ(u)=u(log u+loglog u−1+o(1))=(η+o(1))L.
Use de Bruijn’s asymptotic, cited in Hildebrand–Tenenbaum survey Thm 2.1 / Cor. 2.3 and previous published note. At η=1, log u+loglog u=l+o(1), so
−logρ(u)=L−(1+o(1))L/l.
More generally moving η=1+λ/l gives u=L/l+λL/l²+O_r(1), hence
−logρ(u)=L+(λ−1+o(1))L/l.
Every factor log Q, (log X)² can be absorbed into exp(o(L/l)). Combining §1 and §3 proves the dyadic exceptional-row counts. Sum dyads to get estimates up to X: near top dyads (X^1/2≤T≤X) are bounded by O(log X) times the maximum bound T exp(-(1−λ+o(1))log T/loglog T), which is increasing for large T; for T<X^1/2 use trivial O(X^1/2). For fixed η>0 use the same split at T<X^{min(η/2,1/2)} or geometric series after uniform o(1) control. Log factors are absorbed. This establishes density zero whenever η<1 or at moving endpoint λ<1, in particular fixed η=1.

Finally if a²|n!+c then K(n!+c) divides (n!+c)/a² up to its sign (and n!+c positive for all sufficiently large n), so a at the displayed upper endpoint forces the row into the exceptional set. There is no conclusion for moderate isolated p².


AI-assisted research note. The derivation was separately checked internally, relying on the stated external preprint theorem; that theorem itself has not been reproduced here. No claim of fixed-shift closure.


## 5. Further inverse-Dickman endpoint (2 January 2027)

The fixed-shift window can be sharpened without additional arithmetic input. Put \(L=\log X\), \(l=\log L\), \(y=X/(2r+3)), and let (u_X>1) be the unique solution of \(\rho(u_X)=1/X\). Set \(T=y^{u_X-10}\). The standard fixed-shift Dickman ratio, obtained by integrating \(-\rho'(v)/\rho(v)=\xi(v)+O(1/v)\) over the length-ten interval, gives

\[\rho(u_X-10)=X^{-1}\exp(10\xi(u_X)+o(1))=X^{-1}(\log X)^{10+o(1)}.\]

Here \(u_X\sim L/l\) and \(\xi(u_X)=l+o(1)\). The smooth bank argument of §2 applies directly with \(T\) in place of \(Q\); there are \(\gg T\rho(u_X-10)\) odd squarefree test integers in \([T,2T)\). The named dyadic quadratic sieve, taking \(|D|\le T\), gives \(O(\log T/\rho(u_X-10))\) admissible signed normalized discriminants. The classical primitive-character large sieve instead gives \(O(1/\rho(u_X-10))\) when \(|D|\le\sqrt T\). In both cases the uniform \(O_r((\log X)^2)\) row multiplicity of §1 applies after selecting one offending shift per physical row. Thus the number of exceptional rows in \([X,2X]\) is \(O_r(X/(\log X)^{6-o(1)})\) with the named sieve, and even smaller with the classical sieve. For all remaining rows simultaneously for every nonzero \(|c|\le n^r\), the normalized kernel exceeds \(T\) (named input) or \(\sqrt T\) (classical). For the unnormalized kernel of \(n!+c\), divide these bounds by \((2X)^r\), using the relation in §1.

For an explicit expansion, the classical de Bruijn saddle-point estimate gives, writing \(U=\log u,V=\log\log u\),
\[ -\log\rho(u)/u=U+V-1+(V-1)/U+O(V^2/U^2).\]
Indeed solving \(e^\xi=1+u\xi\) gives \(\xi=U+V+V/U+O(V^2/U^2)\); integration by parts gives \(I(\xi)/u=1+1/\xi+O(1/\xi^2)\) for \(I(\xi)=\int_0^\xi(e^t-1)\,dt/t\). Substitution into the saddle-point formula proves the displayed expansion. If \(u=(1+1/l+\mu/l^2)L/l\), then the \(1/l\) terms in \(U+V-1+(V-1)/U\) cancel, yielding \(-\log\rho(u)=L[1+(\mu-1+o(1))/l^2]\). Therefore the new inverse-Dickman threshold includes every fixed \(\mu<1\) in the exponent coefficient \(1+1/l+\mu/l^2\) with the named input, and half this coefficient classically. The constant ten is conservative slack, not an optimal boundary; changing \(y\) to \(X\) and subtracting the polynomial shift-loss changes only the lower-order \(O_r(L)\) term in \(\log T\). This is still only a bound on individual extreme square-root-height divisors, not a joint-product theorem or arbitrary square-owner exclusion.
