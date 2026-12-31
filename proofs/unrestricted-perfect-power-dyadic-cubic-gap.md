# Unrestricted perfect-power ratios of dyadic shifted values: composite exponents excluded and near-cubic separation

AI-assisted mathematical note, 31 December 2026. A weighted exponent bound, elementary local gap and binomial truncation extension. Depends on the growing-prime repeated-kernel exclusion in [growing-prime repeated-kernel exclusion](fixed-shift-growing-prime-kernel-separation.md). No priority claim.

## Theorem
Fix a=2^u≥2 and signed integer c≠0. For all sufficiently large n, and every m>n, if
(a^m+c)/(a^n+c)=R^k,   R∈Q_{>0}, k≥2,
then k is necessarily an odd prime q satisfying
κ n/log n < q ≪_{a,c} n log n,
and m≫_{a,c} q n²/log(2q)≫_{a,c}n³/(log n)²,
where κ=log(a)/40. Thus no composite-exponent ratio exists at any m>n, and no rational perfect-power ratio of ANY exponent exists in n<m≤δ_{a,c}n³/log²n for a suitable fixed δ>0. If the reduced denominator is larger than one, at least one valuation of the smaller shifted value is ≥q. This is a statement on ratios and repeated kernels, not a fixed-shift squarefree-infinitude result.

## Uniform upper bound on any possible exponent k
Put M=a^m+c, N=a^n+c, g=gcd(M,N)>0. Both values positive for large n, M>N. Write R=x/y>1 in coprime positive integers, x≥2. Then x^k=M/g, y^k=N/g. Hence the logarithmic height h(R)=log x is at most (m log a+O_{a,c}(1))/k, with |log R|≤h(R). Also k≤log M/log2≪_{a,c}m.

The real nonzero logarithmic form in three algebraic numbers a,N,R is
Λ=−m log a + log N + k log R = log(1+c a^{-m}).
It is nonzero since c≠0, and |Λ|≪_c a^{-m}. If c<0 its argument is positive for the large exponents in question, so ordinary real logarithm is well-defined. Its log absolute value is at most −m log a+O_{a,c}(1).

Apply the weighted real Matveev Corollary 2.3 in degree one, choosing a,N,R in that order with R last, height parameters
A_a=C_a,      A_N=C_{a,c} n,      A_R=C'_{a,c} m/k.
These are valid upper bounds on D h(α), |log α| and 0.16 because k≤C m and all rational numbers are positive nonzero. No multiplicative independence is required in Corollary 2.3; the form is nonzero. The weighted parameter is
B=max(1, m A_a/A_R, A_N/A_R, k)≪_{a,c} k,
since n≤m. Thus Matveev gives
log|Λ|≥−C_{a,c} (n m/k) log(2k).
Comparing with the elementary upper and absorbing fixed constants for large m gives k≤C_{a,c} n log(2k). Writing z=k/n, the same elementary inversion as usual yields k≪n log(2n): if z bounded this holds; otherwise z≪log(2n)+log z and absorb the latter for large z. This is uniform in all m>n.

Every prime divisor q of k would also be a rational qth-power ratio exponent, since R^{k/q} rational. By the simultaneous growing-q theorem (and exact quadratic for q=2), each such prime satisfies q>κ n/log n. If k composite, at least two prime factors counted with multiplicity, so k>(κ n/log n)². This contradicts k≪n log n for all sufficiently large n. Therefore only odd prime k=q is possible, in the stated interval. This rules out ALL composite exponents, not just those built from fixed small primes.

## Elementary 2-adic gap
Put v=v_2(c)≥0, c0=c/2^v odd signed, H=u n−v, Z=u m−v; beyond fixed cutoff Z>H>0. Write R=x/y>1 in coprime positive integers. The ratio of shifted values is (1+2^Z/c0)/(1+2^H/c0), a 2-adic unit, so x,y are odd. Also
v_2(R^q−1)=v_2((a^m−a^n)/(a^n+c))=H
since a^{m−n}−1 is odd. For odd q one has v_2(R−1)=v_2(R^q−1), by the geometric sum of q units congruent1 modulo2. Hence x−y positive integer divisible by 2^H; x≥2^H. As x^q=(a^m+c)/g with g=gcd(a^m+c,a^n+c),
qH≤log_2(a^m+|c|) ≤u m+O_c(1).
This gives m≥q n−O_{a,c}(q), so m≥q n/2 for all sufficiently large n. Combined with q>κn/logn this gives m≫n²/log n, which is sharpened below. It replaces the earlier two-rational-log gap without any logarithmic lower bound beyond the established global exponent result.

## Truncation proof of the stronger gap
Let X=2^H, h=u m/q, and choose an even integer L such that
h/H+3 ≤ L < h/H+5.
We will show no ratio can exist if
m≤η q H²/[u log_2(q² |c0|)]
for a sufficiently small absolute η>0, say η=1/16, and sufficiently large n depending a,c. This implies the stated lower bound m≫q n²/log q.

Because m≥q n/2 and H≤un, H L≤u m/q+5 H≤11u m/q. As q>κ n/log n→∞, this is ≤u m/2<Z for all sufficiently large n. Thus Z≥HL. The rational qth-power identity gives
R^q ≡ (1+X/c0)^{-1} (mod 2^{HL})
in the 2-adic units. Since q odd, raising to qth power is an automorphism of (Z/2^e Z)^* for every e, so
R ≡ S_L := Σ_(j=0)^(L−1) binom(−1/q,j)(X/c0)^j   (mod 2^{HL}).
For justification, −1/q∈Z_2 and the binomial series in X/c0 (2-adic valuation H) converges with integral binomial coefficients; its qth power is (1+X/c0)^{-1} by the formal power series identity, and truncating after j=L−1 leaves valuation at least HL. Thus the compatible qth root residue is the stated S_L.

The rational coefficient binom(−1/q,j) belongs to Z[1/q]: for any rational prime r≠q, −1/q∈Z_r, and the binomial polynomial maps Z_r into Z_r by density of nonnegative integers and continuity. Moreover its q-valuation is exactly −j−v_q(j!) by the numerator product ∏_(i=0)^(j−1)(−1−iq), a q-unit. Thus the odd integer
B=(q²|c0|)^L
clears all denominators in S_L, because v_q(j!)≤j/(q−1)≤j and j<L. The binomial coefficients in absolute value are at most 1 (each factor (i+1/q)/(i+1)≤1). Consequently, for large X,
|S_L|≤Σ_(j=0)^(L−1)(X/|c0|)^j≤2 X^(L−1).

Since x^q=(a^m+c)/g and y^q=(a^n+c)/g,
log_2 x≤h+O_c(1),   log_2 y≤un/q+O_c(1)=O_{a,c}(log n),
the latter using q>κn/log n. Under the assumed small m, the choice of L gives
log_2 B = L log_2(q²|c0|)
< u m log_2(q²|c0|)/(qH)+5 log_2(q²|c0|)
≤η H+O_{a,c}(log n),
since the prior global bound q≪n log n applies. For large n, therefore log_2 B+log_2 y≤H/4. Also H(L−1)≥h+2H by the choice of L.

The congruence R=x/y≡S_L yields the integer Bx−y B S_L divisible by 2^{HL}, since B,y odd and B S_L integral. Its absolute value is at most Bx+B y |S_L|. The first term has binary log ≤H/4+h+O_c(1)≤HL−(11/4)H+O_c(1). The second has binary log ≤H/4+1+H(L−1)=HL−3H/4+1. Their sum is strictly less than 2^{HL} for large H. Thus the integer must vanish, i.e. R=S_L exactly as a rational number.

This is impossible:
- If c0>0, S_L is an alternating sum with L even and strictly increasing consecutive term magnitudes, because the ratio of magnitudes is (X/c0)(j−1+1/q)/j≥X/(q c0)>1 for j≥1, using q≪nlog n. Pair consecutive terms, each sum strictly negative; thus S_L<0 while R>1.
- If c0<0, all terms are positive, and the last term magnitude is at least (X/(q|c0|))^{L−1} because each binomial successive ratio in magnitude ≥1/q. Its binary logarithm is ≥H(L−1)−(L−1)log_2(q|c0|)≥h+2H−log_2 B≥h+7H/4. Thus S_L>x≥R, contradiction for large n.

So the hypothesized ratio requires m>η q H²/[u log_2(q² |c0|)], hence m≫_{a,c} q n²/log(2q). Since q>κ n/log n and q≪n log n, q/log(2q)≫n/(log n)^2, yielding m≫n³/log²n as claimed. All thresholds and δ constants depend only fixed a,c, not m,q.

## Reduced denominator
If the reduced quotient denominator is y^q>1, some prime dividing y has valuation at least q in the smaller shifted value, since y^q divides a^n+c. It is not asserted that the denominator is greater than one.

## Source
Matveev primary weighted parameter and Corollary 2.3, E.M. Matveev, Izv. Math. 64:6 (2000), eq.(1.3) p1218 and Cor.2.3 p1219, DOI 10.1070/IM2000v064n06ABEH000314. As verified in companion notes, Cor.2.3 permits arbitrary nonzero forms (not requiring independent logs), with weighted B=max(1,max_j |b_j|A_j/A_last). Primary pages https://m.mathnet.ru/links/99d5f9a0c7b2d21034ac5e3ed959c9f4/im314_eng.pdf#page=2 and https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf#page=3 .

The argument does not prohibit a fresh kernel or an isolated actual square owner. No fixed-shift case of Erdős #1102 is solved.


## Sharp leading constant for the near-cubic gap

This refines the preceding truncation using the exact denominator of the binomial coefficients.

Fix A=2^u≥2 and integer c≠0. For any sequence of distinct n<m tending to infinity in the smaller index and satisfying (A^m+c)/(A^n+c)=R^k with R positive rational, the prior unrestricted exponent theorem gives k=q odd prime, κ n/log n<q≪_{A,c}n log n. Put v=v_2(c), c0=c/2^v odd signed, H=un−v, Z=um−v. Then

liminf [ u m log_2(q |c0|) / (q H²) ] ≥1,

where the liminf ranges over any such sequence (vacuously if none). This implies m≥(1−o(1)) q H²/[u log_2(q|c0|)] uniformly in all actual ratio exponents.

Proof. Write R=x/y>1 in coprime positive integers, g=gcd(A^m+c,A^n+c)>0. Then x^q=(A^m+c)/g and y^q=(A^n+c)/g, x,y odd. Since v_2(R^q−1)=H and q is odd, v_2(R−1)=H, so x≥2^H. In particular m≥qn−O_{A,c}(q), hence m≥qn/2 for large n. Set h=um/q and X=2^H. Fix ε∈(0,1) and suppose for contradiction
m≤(1−ε) q H²/[u log_2(q|c0|)].
Choose even L with h/H+3≤L<h/H+5. Because h≥un/2 and q→∞, HL<h+5H≤11h<Z for large n. The odd-power map on the units mod 2^{HL} is invertible. By the 2-adic binomial identity, whose coefficients for −1/q are integral at 2,
R≡S_L=Σ_{j=0}^{L−1} binom(−1/q,j)(X/c0)^j mod 2^{HL}.

The reduced denominator of each coefficient binom(−1/q,j) is exactly q^{j+v_q(j!)}: numerator product factors −1−iq are q-units, and for primes r≠q the binomial polynomial takes Z_r into Z_r by continuity from integer arguments. Therefore the odd integer
B=|c0|^L q^{L+ceil(L/(q−1))}
clears S_L, since j+v_q(j!)≤j(1+1/(q−1)) for j<L. This improves the earlier q² denominator choice. Set D=log_2(q|c0|) (positive). The assumed bound gives h/H≤(1−ε)H/D. Hence
log_2 B≤L[D+log_2(q)/(q−1)]+log_2 q
≤(1−ε)H+O(H/q+D+log q)
≤(1−3ε/4)H
for all sufficiently large n uniformly in q,m under the assumed bound; here q→∞ and log q=O(log n). Since log_2 y≤ un/q+O(1)=O(log n), we have log_2 B+log_2 y≤(1−ε/2)H.

All binomial coefficients have absolute value ≤1, so |S_L|≤2X^(L−1); also log_2 x≤h+O(1). Thus the integer Bx−y BS_L, divisible by 2^{HL}, has absolute value at most Bx+By|S_L|. The first term has binary logarithm ≤(1−ε/2)H+h+O(1)≤HL−(2+ε/2)H+O(1). The second has binary logarithm ≤(1−ε/2)H+1+H(L−1)=HL−εH/2+1. Their sum is strictly less than 2^{HL} for sufficiently large H. Therefore R=S_L as rational numbers.

If c0>0, the L terms alternate and their magnitudes strictly increase, since consecutive magnitude ratio is (X/c0)(j−1+1/q)/j≥X/(q c0)>1. Even L means pairing each positive term with the following larger negative term, so S_L<0<R, impossible. If c0<0 all terms are positive and the last alone is at least (X/(q|c0|))^(L−1). Its binary logarithm is ≥H(L−1)−(L−1)D≥h+2H−log_2 B>h+H, so S_L>x≥R, again impossible.

For every fixed ε>0 the small-m bound fails for every sufficiently large actual n, uniformly in q,m. This is precisely the displayed liminf. The refinement changes only the leading constant, not the near-cubic scale nor the open unrestricted singleton problem.
