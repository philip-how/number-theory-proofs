# Fixed dilation digital prime strengthening of factorial CM root parity

This is an exact additive improvement to the preceding whole factorial CM owner-ray and root-number sign flip proof. It relies on no square-owner assumption to count root signs, but does not prove that any counted row actually has a square owner.

**Theorem.** For each fixed nonzero integer c, and each of the two signs, the number of n in [X,2X] with that sign for the factorial CM curve E_n is \(\omega(X/\log X)\), meaning the quotient tends to infinity. Here E_n and its coefficient are as defined in the preceding sign-flip note, for F=n!/|c| and fixed s=sign(c). In particular there are that many parity-even and parity-odd rows in the precursor ordinary class/actual depth-two ray parity identity.

**Reduction to digital parity.** Fix q0 prime congruent 7 modulo 8, q0 not dividing 6c, and B=q0². For a base-B digit d define h(d)=floor(d/q0) and extend h strongly B-additively. Legendre's formula, grouping base-q0 digits in pairs, gives v_q0(m!) ≡ h(m) mod 2. If m is coprime to q0 and n=q0² m, then v_q0((n−1)!/|c|)=(q0+1)m−2+v_q0((m−1)!), of parity h(m). For m with every prime factor congruent 1 modulo 144, n is 1 modulo 16 and modulo 3. Thus the coefficient multiplier n between n−1 and n is a fourth power in Q_2 and Q_3. At each prime dividing m the odd-prime local root formula is unchanged because both quadratic symbols (−1/q) and (−2/q) are +1; other primes outside q0,2,3 have unchanged valuation. At q0 the increment of valuation is exactly 2, and if h(m) is even the root sign flips by (−1/q0)=−1. The earlier identity W(E_n)=sW(E0_n) consequently gives opposite W(E_n),W(E_{n−1}) whenever h(m) is even. This uses the already audited Desjardins local root formulas and sign-flip argument; see the preceding note.

**Fixed dilation prime parity.** For any fixed positive integer a, put f(x)=(-1)^{h(x)}, f_a(x)=f(ax). We verify Definitions 1–2 of Mauduit–Rivat, Prime numbers along Rudin–Shapiro sequences, JEMS 2015, primary PDF https://ems.press/content/serial-article-files/32075, and then apply their Theorem 1. The theorem bounds \(\sum_{n\le x}\Lambda(n)f_a(n)e(\theta n)\) uniformly in theta by a power saving times polylogarithmic factors when the Fourier decay parameter grows linearly. The carry constant can depend on fixed a.

For the carry property write n1=l B^κ+k1 and n2=l B^κ+k1+k2 with 0≤l<B^λ, 0≤k1,k2<B^κ, ρ<λ. Exclude l modulo B^ρ in the last two residues, and a*l modulo B^ρ in the last 2a residues. Each exclusion has at most O_a(1) residue classes: multiplication by a has kernel gcd(a,B^ρ), and an interval of length 2a has at most 2a/g+1 multiples of g. If B^ρ≤2a the whole residue set is itself O_a(1). Thus O_a(B^{λ−ρ}) values of l are bad, uniformly in k1,k2. Outside this set, n1,n2 have equal quotients on division by B^{κ+ρ}; an1,an2 also have equal quotients on that division (their lower part after a*l is strictly less than 2a B^κ). Truncating n1,n2 modulo B^{κ+ρ} removes the same multiple of this power, and multiplying the truncated pair by a gives the same low remainders as an1,an2, with equal high quotients. Strong multiplicativity of f makes both ratios equal to the ratio of their low remainders. Hence the carry property holds. If ρ=0 the permitted error includes every l; κ=0 is trivial.

For Fourier decay, f(0)=f(1)=1 and f(q0)=−1. Therefore compactness and equality in the triangle inequality imply
\[
\max_t \left|\sum_{d=0}^{B-1} f(d)e(td)\right|\le \eta B,\qquad \eta<1.
\]
For if equality held, the d=0,1 terms force t integral, contradicting the sign of d=q0. Strong digit multiplicativity factors complete blocks of B^k summands into k digit polynomials, giving O(B^{k(1−δ)}) uniformly in the frequency for some 0<δ<1. An arbitrary initial integer interval of length Y decomposes into at most B−1 aligned blocks of each size B^k; each has fixed high-digit sign and unit phase, so summing the geometric bound gives O(Y^{1−δ}) uniformly. Since f_a(uB^κ)=f(au), the sum over 0≤u<B^λ equals the sum of f(x)e(-tx/a) over 0≤x<aB^λ with a|x. Additive orthogonality for multiples of a yields
\[
 B^{-\lambda}\left|\sum_{u<B^\lambda}f_a(uB^\kappa)e(-tu)\right|
 \ll_a B^{-\delta\lambda}
\]
uniformly in κ,t. Thus choose nondecreasing Fourier parameter γ(λ)=max(0,δλ−log_B C_a), which tends to infinity and satisfies the condition for every allowed κ.

The MR Theorem 1 now gives power saving along von Mangoldt sums uniformly in phase. Additive orthogonality with phases j/144, removal of prime powers, and partial summation imply
\[
 \sum_{\substack{r\le y,\ r\ {\rm prime}\\r\equiv1\bmod144}} f(ar)=o(y/\log y)
\]
for every fixed a. Combined with PNT in the fixed progression, precisely asymptotically half of those primes in any fixed-ratio interval have even h(ar).

**Diverging family count.** Fix A and take every a≤A supported on primes congruent 1 modulo 144, including 1. For each choose prime r≡1 mod 144, r>A, in [(X+1)/(q0²a),2X/(q0²a)] with h(ar) even. The preceding count is asymptotic to X/(2q0² φ(144) a log X). Since r is the unique largest prime of m=ar, all m are distinct across a. Each n=q0²m is odd, and adjacent pairs (n−1,n) are disjoint and lie in [X,2X]. Every pair has one of each root sign. For each fixed A the count of each sign is therefore asymptotically bounded below by
\[
 \frac{X}{2q0^2\varphi(144)\log X}
 \sum_{\substack{a\le A\\q\mid a\Rightarrow q\equiv1\bmod144}}\frac1a.
\]
The reciprocal sums grow without bound as A→∞, already using a prime in the fixed progression by the divergence of those prime reciprocals. Taking the limit inferior in X first for each fixed A proves the stated \(\omega(X/\log X)\) lower bound. No uniformity in a of the MR constants is required.

This strengthens the audited prime-dilation a=1 result, but does not imply a positive density or absence/presence of actual p² owners. It applies to the parity obstruction only.