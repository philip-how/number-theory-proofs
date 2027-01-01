# Symmetric owner-erasing fresh rational wild profiles for actual shifted powers
AI-assisted partial theorem, 1 January 2027. Scope: any actual ordinary square owner, not merely private, without a cofactor shape or height assumption. No owner rarity or fixed-shift squarefree conclusion.

## Theorem
Fix integers b≥2, C≠0 with gcd(b,C)=1, and n≥1 such that N=b^n+C>0. Let P be any nonempty finite set of distinct primes p>3 with p∤bC, h_p=v_p(N)≥2, and a_p=Q_p(b)≠0, where Q_p(x)=(x^{p−1}−1)/p mod p for rational p-local units x. Thus every selected p is an ordinary prime for base b. Let R0 be any positive integer coprime to N. Choose R0=1 generally, or R0=n if n is prime, coprime to N and distinct from P, permitting private-phase erasure.

There exist actual positive-exponent rows N_+=b^{n+j}+C and N_-=b^{n−j+T}+C, both positive, with j,T positive integers, whose rational ratio W=N_+/N_- is supported solely on primes outside N. The choices realize at least
    ∏_{p∈P} (p−1)/2^{|P|}
distinct simultaneous vectors (Q_p(W))_{p∈P}. More precisely, if d_p=ord_p b shares a prime with R0 ∏P, or h_p≥3, its coordinate ranges over all nonzero residues; otherwise we prescribe d_p|j and its exact coordinate is
    Q_p(W)=j a_p − 2(N/p²)/(C j a_p)  (mod p).
This coordinate has at least (p−1)/2 distinct values and at most two j mod p producing zero. In particular one pair can be chosen so all Q_p(W) are nonzero simultaneously. For every selected p there must then be at least one actual fresh prime q|N_+ N_- with q∤N, p∤v_q(W), and Q_p(q)≠0. The same fresh prime can serve several coordinates; no distinctness across p is claimed.

For b=2,C=3, at a prime original row n=r>5 with all chosen p>r, take R0=r. Private owners (r|ord_p2) always have the FULL nonzero linear coordinate j a_p. No primality of the two auxiliary exponent rows is required or asserted.

## Proof: simultaneous erasure or depth cancellation
Write d_q=ord_q b for every prime q|N. Such q never divides bC. Put B=R0∏_{p∈P}p. For old primes q|N outside P define
    S={q∉P : gcd(d_q,B)=1}.
For each such q, h_q=v_q(N) and the lifted order ord_{q^{h_q+1}}b divides d_q q^{h_q}, so is coprime to each p∈P. It may share a prime with R0 via q itself. The hypothesis gcd(R0,N)=1 ensures all lifted orders of S are coprime to B (automatically for the prime +3 specialization, r>5, since N≡5 mod r).
Let L be the lcm of these lifted orders, and also of all d_p with p∈P and gcd(d_p,B)=1 (empty lcm 1). Then gcd(L,B)=1. Choose j>0 with L|j, gcd(j,B)=1. CRT permits independent nonzero residues j mod p for every p∈P, since gcd(L,B)=1. We can enlarge j arbitrarily in the simultaneous congruences without affecting them.

Choose positive T divisible by every d_q for old q|N, by L and by ord_{p^{h_p+1}}b for every chosen p, sufficiently large that n−j+T>0 and both rows positive (enlarge j if necessary). All q∈S retain the original exact depth: u=b^j and b^T are both 1 modulo q^{h_q+1}, hence N_±≡N mod q^{h_q+1}. For q outside S∪P, d_q shares a prime with B, while gcd(j,B)=1. Thus d_q∤j, b^{±j}≠1 mod q. Because b^n≡−C mod q and b^T≡1 mod q, neither row is divisible by q.

For p in P with d_p∤j both terms also avoid p. If d_p|j then, by ordinary status, v_p(b^{d_p}−1)=1, and p∤j implies v_p(b^j−1)=1 by LTE. Write y=N (v_p(y)=h_p≥2) and u=b^j. Then
    b^{n+j}+C=(y−C)u+C = yu−C(u−1),
    b^{n−j}+C=(y−C)/u+C = (y+C(u−1))/u.
Both have exact valuation1. Actual b^{n−j+T}+C agrees with the rational second expression mod p^{h_p+1}, since b^{n−j} is p-local unit. Hence both actual terms have depth exactly1 at p; their ratio has valuation0. This also proves that replacing the rational denominator by actual denominator preserves W modulo p^h_p if d_p|j, or modulo p^{h_p+1} otherwise. In particular the replacement preserves W modulo p². Every old prime cancels or is absent, so W has exclusively fresh rational prime support.

## Exact local profile
Let A=(u+1)/(u−1), Z=y/(2C−y), rational and p-adically well-defined; v_p(Z)=h_p (provided p>3 and p∤C). Algebraic identity:
    −u^(−1) (b^{n+j}+C)/(b^{n−j}+C) = (1−AZ)/(1+AZ).
The rational denominator is nonzero here: if it vanished, b^{n−j} would be |C| with C<0. Coprimality forces |C|=1 and n−j=0, but then every selected p with d_p|j would contradict its denominator valuation1, and every other selected p would contradict its unit valuation. Equivalently the valuations above already prove nonvanishing uniformly. Also 2C−y cannot vanish for ordinary selected p since p∤2C. We may replace the left ratio by W modulo p² after multiplication by the p-unit −u^(−1).

Definition Q_p is additive on rational p-local units, and Q_p(−1)=0, Q_p(1+pω)=−ω modp, all by binomial expansion. If d_p∤j, A is p-integral and v_p(AZ)≥h_p≥2. If d_p|j, v_p(A)=−1 since u≡1 modp, so v_p(AZ)=h_p−1. Thus if d_p∤j or h_p≥3, normalized W is 1 modulo p², giving Q_p(W)=j a_p.

In remaining case h_p=2 and d_p|j, put M=N/p² (a p-unit). Write u=1+p b1 modp²; b1≠0 modp and b1=−j a_p by Q_p(u)=j a_p=−b1. Therefore
    (AZ)/p ≡ [2/b1]·[M/(2C)] = −M/(C j a_p) modp.
The normalized W is 1−2AZ modp², so its Fermat quotient is 2 AZ/p modp. Consequently
    Q_p(W) = j a_p − 2M/(C j a_p).
Each nonzero prescribed j residue maps linearly or to a rational function a_p t−K/t with K nonzero; a quadratic equation gives at most two preimages per output and at most two zero preimages. The d_p|j choice is fixed throughout CRT, because all d_p coprime B divide L and all others share B. Hence the coordinate images multiply. The support claim follows from additivity applied to W=∏_{fresh q}q^{v_q(W)}. This completes the theorem.

## Scope / caution
This is an unconditional actual-owner necessary companion theorem, with elementary exact p-adic proof and no height restriction, not a high-owner exclusion. Fresh q may be an ordinary simple divisor or a new square owner; Q_p(q)≠0 describes base q at modulus p, not ord_q b or Wieferich status at q. Even the independent vector image does NOT force |P| different fresh primes or a positive density of fresh contacts. The nearby exponents can be extremely far apart. To derive #1102 one would need control of actual square owners in the fresh rows or effective high-tail incidence, still missing.


## Actual prime exponent auxiliary rows at prime original index
In +3 case with b=2,C=3,n=r>5 prime and P any chosen ordinary square owners p>r, we may strengthen the ordinary erasing theorem to BOTH auxiliary exponents prime, arbitrarily large, while retaining the same exact original-prime erasure/cancellation and nonzero Fermat quotient profile. The number of simultaneous realized profile vectors is at least ∏_{p∈P}(p−3)/2^{|P|}, and a vector with every coordinate nonzero still exists.

Proof: take R0=r as before. Fix T initially divisible by every d_q for old q|N, by L and by each ord_{p^{h_p+1}}2. Enlarge T to include r and every selected p if desired. Require in addition j divisible by every prime factor of T outside B=r∏P; this can be absorbed into L as it remains coprime B. For each p∈P prescribe j modp avoiding the three classes 0,r,−r; these are distinct because p>r≥7. Require j≠0 modr. CRT still realizes independently the p−3 allowed j residues. The original proof applies unchanged to symmetric rational offsets j and −j. Both r+j and r−j are relatively prime to T: for primes ℓ|T outside B, j≡0 modℓ and r≠ℓ; at r, j≠0; at p∈P the forbidden residues guarantee nonvanishing. By Dirichlet's theorem both APs r±j (mod T) contain arbitrarily large positive prime exponents r_+,r_−. Replace their exponents independently by any such primes; exact original depth/profiles persist because T is a multiple of the old tame orders, retained lift orders, and selected p^{h_p+1} lift orders. Thus the same local formulas hold for W=(2^{r_+}+3)/(2^{r_-}+3). This remains exclusively fresh-prime supported, with all originally selected p either absent or exact depth1 in both prime rows. Each coordinate now has p−3 inputs, linear or rational of fiber size at most2. At most two nonzero j inputs give zero, leaving ≥p−5>0 possible nonzero outputs simultaneously.

In particular if the original prime row has a genuine unique ordinary square owner p>r, then both auxiliary prime rows have NO square owner in the original row: p is now absent or depth1, and all other original primes were depth1 and are retained or erased. Under the fixed +3 eventual-badness hypothesis, choose the two prime exponents arbitrarily far beyond the badness cutoff; each must then have an actual new square owner outside the original row, while the rational fresh support also satisfies the arbitrary nonzero Fermat digit profiles above. This does NOT mean the new square owner supplies those digits; simple fresh factors may suffice, and there is no contradiction with eventual badness. Prime exponents follow only for the ordinary *erasing* theorem, not the all-status depth-preserving theorem when the selected owner has r in its tame order.


## Disjoint fresh prime supports of the two actual prime exponent rows
For the +3 prime-row specialization immediately above, the two auxiliary prime rows may additionally be required to have no common fresh prime. Their gcd is then exactly the canceled old part, and the same simultaneous Fermat profile is retained.

Proof: before choosing T and j, include in L the tame orders d_q=ord_q2 of every prime q|2^r−3 with gcd(d_q,B)=1 (B=r∏P odd). This preserves gcd(L,B)=1. Choose T as above divisible by this new L and even. As before require j divisible by all prime factors of T outside B, gcd(j,B)=1, j modp≠0,±r, so r±j are reduced modT and the ordinary profile is unchanged. Pick any arbitrarily large prime exponent r_+≡r+j modT. Denote N_+=2^{r_+}+3.

For any fresh prime q|N_+ (q∤N), with d_q|T, no exponent r_-≡r−j modT can have q|2^{r_-}+3. Indeed otherwise d_q|2j, so 2^j≡±1 modq. The positive sign would give q|N (impossible); the negative sign gives q|2^r−3, and since B odd and gcd(j,B)=1, d_q|2j gives gcd(d_q,B)=1. Thus d_q was included in L and divides j, again impossible. (All q are odd since the rows are odd.)

For every remaining fresh q|N_+ with d_q∤T, let M be the lcm of T and these d_q. For every rational prime ℓ such that v_ℓ(M)>v_ℓ(T)=a, choose a reduced residue modulo ℓ^{v_ℓ(M)} agreeing with r−j modℓ^a but NOT with r_+ modulo ℓ^{a+1}. If a≥1 there are ℓ≥2 possible lifts modulo ℓ^{a+1}, all units, and at most one forbidden. If a=0 then ℓ is odd (T even) and there are ℓ−1≥2 unit residues; again at most one forbidden. Extend arbitrarily to the required precision. At primes where M and T exponents agree retain the given reduced residue. CRT yields a reduced residue class A modulo M with A≡r−j modT. For any d_q∤T there is at least one ℓ with v_ℓ(d_q)>v_ℓ(T); chosen A differs from r_+ modulo that ℓ^{v_ℓ(T)+1}, so d_q∤A−r_+. This excludes q from any row with exponent A modM. Dirichlet now supplies an arbitrarily large prime r_- in this class, with every fresh prime of N_+ absent from N_-=2^{r_-}+3. All original-prime cancellations and local Fermat quotient profiles persist because r_- remains in the prescribed original AP modT.

Thus gcd(N_+,N_-) is precisely the old factors retained at their matched depths: h_q for q∈S, depth1 for selected p with d_p|j, and none otherwise. The proof gives genuinely disjoint fresh supports, not merely disjoint after rational cancellation. With true ordinary singleton original row, under fixed +3 eventual badness these two actual prime auxiliary rows must have distinct new square owners (neither in N), yet their ratio has the prescribed nonzero Fermat profile at the old p. No link between that digit and the new square owner rather than a simple fresh prime is proved.
