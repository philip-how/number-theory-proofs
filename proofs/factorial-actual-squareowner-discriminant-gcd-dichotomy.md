# Arbitrary-height actual weighted cofactor gap: squarefree-discriminant or large factorial-overlap gcd

2 January 2027, 09:30 pass. Direct pointwise strengthening of the audited polynomial-height factor-gap theorem, repository proofs/factorial-pointwise-actual-squareowner-weighted-factor-gap.md. Uses the classical Burgess character-sum bound, 1963, https://doi.org/10.1112/plms/s3-13.1.524, with the standard Vinogradov smooth-number argument. The new step is to allow arbitrary magnitude of the discriminant and a linearly exponential gcd with the factorial: the exceptional small-prime harmonic mass, rather than the entire discriminant size, controls Burgess positivity. No arbitrary isolated-owner closure; this is a new arbitrary-height structured cofactor exclusion.

## 1. General square-identity pointwise dichotomy at arbitrary heights

For each fixed 0<epsilon<4 sqrt(e), there is a fixed eta=eta(epsilon)>0 such that, for all sufficiently large n, every positive nonsquare integer Δ appearing in an exact identity
  V²=A n!+Δ,       A positive integer, V nonzero integer,
satisfies at least one of
  sf(Δ)>n^(4 sqrt(e)−epsilon),   log gcd(Δ,n!)>eta n.   (1)
Here sf denotes the squarefree kernel, with exponents reduced modulo2, not the ordinary radical. There is NO height bound on A,V,Δ. The large-n cutoff and eta are uniform across all such identities. The square exception is explicit.

Proof. Put F=n!, D=sf(Δ)>1, and suppose contrary to (1) that log gcd(Δ,F)<=eta n and D<=n^(4sqrt(e)−epsilon). At q=2, v_2(Δ)<v_2(F)−2 for large n provided eta<log(2)/4: otherwise the gcd valuation times log2 would be >=(v_2(F)−2)log2=(1+o(1))n log2, contradiction. For any odd prime q<=n with v_q Δ<v_q F, the exact identity gives
  V²/Δ=1+ A F/Δ
a principal q-adic unit, hence a square in Q_q by Hensel. At q=2 the same holds by the stronger depth >=3. Thus Δ itself, and its squarefree kernel D, are local squares at all these good primes, including2. In particular D≡1 mod8 and D odd, so its primitive real quadratic character χ_D has odd squarefree conductor D and takes value +1 at every good prime. This uses local squares, not a claim about the residue of Δ when its valuation is positive. The exceptional odd primes are contained in
  E={q odd prime <=n : v_q Δ>=v_q F}.
For every q∈E the gcd contributes v_q(F)log q >= floor(n/q)log q >= (n/(2q))log q. Summing yields the uniform bound
  Σ_(q∈E) 1/q <= (2/log 2) log gcd(Δ,F)/n <= 2eta/log 2.   (2)
There is no assumption on the number, placement, or magnitude of these bad primes.

Choose fixed 1<u<sqrt(e) sufficiently close to sqrt(e) that u> (4sqrt(e)−epsilon)/4 (this also works when the latter is less than1). Set x=floor(n^u). The fraction of positive integers <=x having a prime factor >n is at most
  Σ_(n<q<=x prime) 1/q = log u+o(1)
by Mertens for prime reciprocals. The fraction divisible by a bad q∈E is at most the right side of (2). Every integer in the remaining set is a product of good primes, so χ_D is exactly +1 there by complete multiplicativity. It follows without needing any sign information on the excluded integers (character values are at least −1) that
  Σ_(m<=x) χ_D(m) >= [1−2 log u−4eta/log 2−o(1)]x.
Since log u<1/2 choose eta sufficiently small in terms of u to make the coefficient uniformly positive; e.g. eta<min(log(2)/4, (1−2 logu)log2/8) suffices.

This contradicts Burgess power cancellation at x=n^u. More explicitly choose a fixed positive δ with (4sqrt(e)−epsilon)(1/4+δ)<u. Then x>=D^(1/4+δ) for sufficiently large n. For D>=x, the classical Burgess inequality for primitive cubefree modulus D states, for fixed positive integer moment r and arbitrarily small fixed slack,
  |Σ_(m<=x) χ_D(m)| <<_{r,slack} x^(1−1/r) D^((r+1)/(4r²)+slack).
Here D is odd squarefree by the good 2-local square. Choose r sufficiently large fixed and slack small in terms of δ; the strict exponent margin gives o(x), uniformly in this range. If D<x, the ordinary Pólya-Vinogradov bound O(sqrt(D) log(2D)) is o(x) uniformly, also covering bounded nonprincipal D by periodicity. This completes the contradiction and proves (1). The case eta n overlap includes gcd as large as exp(eta n), substantially beyond polynomial/stretched-small total Δ assumptions of the earlier theorem.

## 2. Actual repeated-owner weighted factor gap with arbitrary leftover factor and no owner-height restriction

Fix nonzero signed integer c, sufficiently large n. Suppose a literal actual owner Z>n satisfies Z²|F+c, F=n!. Take any factorization of its actual positive cofactor
  F+c=Z² u v W,
with positive integers u,v,W, and write W=R s² with R squarefree, s positive. The factor W is unrestricted, including arbitrary leftover cofactor primes. Choose positive integer weights a,b such that au≠bv, and assume
  Z s |au−bv| > 4ab|c|.                              (3)
For instance ab|c|<=n^(1−theta) with any fixed theta>0 guarantees (3). Define the ACTUAL discriminant
  g=R Z s (au−bv),
  Y=R Z s (au+bv),
  Δ=g²+4ab c R.
The identity
  Y²−4abR F = Δ
is exact, by expanding the difference of the squares and substituting F+c. Condition (3) makes Δ positive even for negative c: |g|=R Zs|au−bv|>4ab|c|R≥1 and hence g²>4ab|c|R. It also makes Δ nonsquare. Indeed if Δ=w², then
  (w−|g|)(w+|g|)=4ab c R ≠0.
The first factor is a nonzero integer and the second positive at least |g|, so |g|<=4ab|c|R, contradicting (3).

Consequently for every fixed epsilon>0 in the range above, the actual isolated-owner factor profile necessarily obeys the following dichotomy:
  sf((R Zs(au−bv))²+4abcR)>n^(4sqrt(e)−epsilon)
  OR
  gcd((R Zs(au−bv))²+4abcR,n!)>exp(eta(epsilon)n).    (4)
This is a pointwise actual owner exclusion if the discriminant has both small squarefree kernel and small common factorial support, even at arbitrary actual owner height. There is no bound on Z, u,v,W, R,s, a,b except the literal factorization and (3), and no bound on total Δ or even the gap. It applies when the erased divisor is an arbitrary integer Z>n whose SQUARE really divides the literal F+c, in particular every actual exterior prime-square owner.

Some concrete sufficient conditions for the small-overlap side: if the square part of Δ is coprime to n!, while sf(Δ)<=n^K for any fixed K, then gcd(Δ,n!) divides that squarefree kernel and has logarithm O(log n)=o(n); thus (4) forces the indicated kernel to be huge in the full Burgess sense. Also if gcd(Y,A F) has no prime support common to F except a fixed set on which Δ has bounded valuations, then from Δ=Y²−AF the gcd with F has bounded logarithm, giving the same conclusion. These are sufficient additional arithmetic profiles, not asserted automatic. In the polynomial-height gap regime of the previous theorem, Δ itself has polynomial height so the gcd alternative is impossible for large n, and the previous direct weighted-gap exclusion is recovered. With arbitrary leftover W the old gap threshold is recovered under ab|c|<=n^(1−theta) and RZs|au−bv|<=n^(2sqrt(e)−epsilon), since Δ then has polynomial height and sfΔ≤Δ<=n^(4sqrt(e)−epsilon) for large n after adjusting the margin.

This proves a direct arbitrary-height small-discriminant-kernel exclusion, with the precise alternative that failure of the local-square positivity must carry at least a fixed positive linear-in-n log mass in gcd(Δ,n!). It does not prove that the gap discriminant of an arbitrary cofactor has either small kernel or small overlap, and generic isolated p² owners remain unresolved.
