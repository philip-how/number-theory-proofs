# Moderate-height native owner: character sieve forces fresh genuine own-depth sources at all coindices

1 January 2027. AI-assisted proof note. Fix 0<δ<1. There exists θ=θ(δ)>0 such that for all sufficiently large odd m, every binary color s≥0, n=2^s m, and every actual native p of 2^n+1 with
    ord_p(2)=2n,      p≤m^(2−δ),
the following holds. For EVERY prime ℓ|p−1 and every multiplicative character χ:F_p^*→μ_ℓ of exact order ℓ, there are ≫_δ m^θ distinct actual rational primes q dividing same-shift neighbors
    2^{n+2^s t}+1,    m/4<t≤m/2 (integer t, chosen t≡4−m mod8),
such that:
* q∤(2^n+1)(2^n−1), genuinely fresh;
* ord_q(2)=2^{s+3} d' with d' odd and ≥m^θ;
* q is not a divisor of the neighboring multiplier m+t, so its actual valuation there equals its true first native (base-lift) depth w_q=v_q(2^{ord_q(2)}−1);
* ℓ∤w_q and χ(q)≠1 (in fact χ(q)^{w_q}≠1).

In particular taking ℓ=2 gives genuinely odd OWN native depths, independently of the owner's coindex parity (unlike the previous tame ratio fan). If all repeated native depths in these physical neighboring rows are even, the extracted q are genuine ordinary primes. In general odd depths≥3 remain possible. The theorem includes every moderate-height native squareowner at any depth, but does not exclude it.

A shorter-window version for arbitrary H, 2H<m and p≤H^(2−δ), guarantees the same count of sources with ℓ∤their ACTUAL neighbor depth and χ(q)≠1, without asserting that the depth is first native unless surplus factors are separately removed. The proof below includes the genuine native depth by taking H=m/4; it works unchanged for H≥m^(2/3+ε) and p≤H^(2−δ).

## 1. Uniform Jacobi Fourier bound along tame rank progressions

Write η=2^{2^s} mod p; it has true order 2m. For t∈(H,2H] with 2H<m (or with 2H=m/2 as in full-scale window), η^t≠1, and since 2^n≡−1 mod p,
    2^{n+2^s t}+1 ≡ 1−η^t mod p.
Let e be any squarefree odd sieve divisor ≤D, and t restricted to one residue class t0 modulo 8e. Put ω=η^{8e}; its order M is m/gcd(m,e). The t-interval corresponds to consecutive k in t=t0+8e k of length at most H/(8e)+1. Since e≤D<H<m/2 and M≥m/e, this length is smaller than M for all sufficiently large H with our choices below (indeed at most M/16+1).

For any nontrivial multiplicative character ξ on F_p^*, the periodic function k↦ξ(1−η^{t0}ω^k) of period M (extend ξ(0)=0) has every finite Fourier coefficient bounded in absolute value by √p. To verify, for Fourier mode j the weight exp(−2πi jk/M) is a multiplicative character on the subgroup C=<ω> and extends to a character ψ on F_p^*. The subgroup indicator is (M/(p−1)) Σ_ν ν(x), over all (p−1)/M characters trivial on C. Thus the coefficient is the same normalized sum over ν of full twisted Jacobi sums
    Σ_(x∈F_p^*) ξ(1−η^{t0}x) ψ(x)ν(x).
Change variable y=η^{t0}x. Each is a constant of absolute value one times J(ψν,ξ). Since ξ nontrivial the classical elementary Gauss/Jacobi identity bounds its absolute value by √p (if the first character is trivial or their product trivial, absolute value 1; otherwise √p). The normalized average retains the √p bound. This standard Gauss-sum identity follows by multiplying τ(ψν)τ(ξ), separating x+y=0, then grouping by x+y and using the ordinary Gauss sum norm √p for a nontrivial character; no distribution theorem is required.

Completion of the incomplete k-interval of length ≤M now gives bound O(√p log(2M)): the L1 norm of its interval Fourier transform is O(M log(2M)), from the geometric sum bound min(length, M/min(j,M−j)) for j≠0, and inversions divide by M. Uniformly M≤p−1 this is O(√p log p), with absolute constant, independent of s,e,χ,ξ and t0.

Fix an exact prime-order ℓ character χ and let γ=χ(F_{s+2}) (the seed F_{s+2}=2^{2^{s+2}}+1 is a p-unit because its prime orders have different 2-adic color from p). On such a progression the indicator
I(t)=1_{χ(1−η^t)≠γ}
is 1 minus (1/ℓ)Σ_{j=0}^{ℓ−1} \barγ^j χ^j(1−η^t), since the argument is a p-unit in the physical interval. The j=0 part gives mean 1−1/ℓ≥1/2, and every j≥1 obeys the bound in the previous paragraph. Consequently in EACH progression class the count of I=1 is (1−1/ℓ) times its size + O(√p logp), uniformly even for ℓ growing with p; character averaging does not introduce an ℓ factor.

## 2. Sieve the genuine neighbor character

Let t range in (H,2H] and t≡4−m mod8, making v2(m+t)=2 and v2(m−t)=1. Restrict to Σ where both m±t avoid every odd prime <R. As in the previous native fresh bank, forbidden classes modulo odd z are ±m, with ν(z)=1 if z|m and 2 otherwise, multiplicative ν on squarefree moduli. Uniform dimension-two product condition holds by Mertens, and
    V_m(R)=∏_(3≤z<R, z prime)(1−ν(z)/z) ≫ (log R)^−2.
CRT for the nonnegative sequence weighted by I(t) gives for squarefree odd e≤D
    A_e=(1−1/ℓ)(H/8) ν(e)/e + O(ν(e)√p log p).
Indeed there are exactly ν(e) forbidden classes modulo e for event e|(m+t)(m−t), each combined with the mod8 condition in one progression; apply §1. We count odd parts of the products if needed to impose the sieve on actual positive integers. 
Use Tao–Teräväinen JEMS 2025 Lemma 5.1 (fundamental lemma with dimension two and absolute product constant; https://content.ems.press/assets/public/full-texts/serials/jems/27/4/13625437/online/10.4171-jems-1404.pdf). For H=m/4, p≤m^(2−δ) gives √p≪_δ H^(1−δ/2). Choose level D=H^(δ/4), and R=H^θ with fixed θ sufficiently small in terms of δ so sieve parameter logD/logR is large enough to make relative error <1/4. The summed CRT-character remainder is
    O(D logD √p logp)=O_δ(H^(1−δ/4) log²H)=o(HV_m(R)).
The main coefficient (1−1/ℓ)H/8 is uniformly ≥H/16. Thus ≫H V_m(R) offsets t∈Σ have I(t)=1, uniformly in all owner/character parameters. The unweighted sieve also gives |Σ|≍H V_m(R).

Recall the upper activation bound from the earlier fresh-bank theorem, independent of characters: if an integer d'≥R has no smaller odd prime factor, the normalized count on Σ where d'|m+t is O(1/R). For d'≤√H, sieve the resulting progression of length H/d' (using coefficient invertible at every odd sieved prime) to get O(1/d'); for larger d' use raw count H/d'+1 and |Σ|≫H/log²H. All constants can depend only on δ through θ.

## 3. Remove pure rank and surplus actual valuation events

For each q dividing the designated neighbor 2^{2^s(m+t)}+1, its order is D_q=2^{s+3}d' with d' odd divisor of m+t, because the binary exponent color is s+2. The rank d'=1 consists of primes of the Fermat seed F_{s+2}; each has constant baseline valuation v_q(F_{s+2}) and extra v_q(m+t) by LTE. For q<R the extra is zero on Σ. For q≥R, eliminate all t where ANY pure-dyadic-order q divides m+t. We can bound this uniformly over all dyadic orders, not merely the one seed. From previous independently audited native rough-bank §7, pure-dyadic order primes U satisfy
    Σ_{q∈U,q≥R}1/q ≪ log(2R)/√R,      # {q∈U:q≤2m}≪√(m/logm).
For completeness, rank e=2^k primes divide Φ_e(2) of log O(e), lie in 1 mod e, and have count O(e/log e). Their reciprocal mass at rank e is O(log e/e) by distinct progression indices. Split ranks at √R for tail, using total log mass O(√R) below; split at √(m logm) for counting, using progression count O(m/e) above. Thus by raw progression count H/q+1, normalized over Σ, excluded fraction is
    O(log²H [log(2R)/√R + √(m/logm)/H])=o(1)
with H=m/4 (also H≥m^(2/3+ε)). On remaining t all pure-rank factors have exactly baseline valuation, so χ contribution is precisely γ.

For any nontrivial d'>1 we have d'≥R by roughness. LTE says true first depth w_q=v_q(2^{D_q}−1) and actual neighbor depth is w_q+v_q(m+t), since q odd and prime-to-D_q (q>D_q). To ensure actual equals w_q, discard t where a q of such order with q|m+t occurs. This requires q d'|m+t≤2m because gcd(q,d')=1. Write A=2^{s+3}, so D_q=A d'. For each d', the total number of candidate actual rank-A d' primes is O(A d'/log(2A d')), by dividing 2^{A d'}−1 and q>A d', and q≡1 mod A d'. The smaller subset qd'≤2m has count also ≤2m/(A d'^2), since q=1+j A d', j≥1 (no additive 1). Hence the total count of possible q in this surplus union is at most
    Σ_{d'≥R} min(O(A d'), O(m/(A d'^2))) ≪ m^(2/3),
uniformly A. If T=(m/A²)^(1/3)≥1, split at T, giving O(A T²+m/(A T))=O(m^(2/3)A^(−1/3)); if T<1 use the second bound for all d', giving O(m/A)≤O(√m).

For reciprocal mass, at each fixed rank A d' distinct q=1+j A d' with count O(A d'/log(2A d')) have Σ 1/q≪log(2A d')/(A d'). Therefore
    Σ_{d'≥R} Σ_(q:ord=A d') 1/(q d') ≪ log(2A R)/(A R)≪log(2R)/R
uniformly A. Raw progression count H/(q d')+1, normalized over Σ, shows surplus-bearing offsets cover at most
    O(log²H [log(2R)/R + m^(2/3)/H])=o(1)
for H=m/4, or H≥m^(2/3+ε). This uses actual exponent arithmetic, not a conjectured ordinary-prime density or a bound on W primes.

After both discards, ≫|Σ| offsets with I(t)=1 remain. Every prime factor now contributes either the fixed seed χ value or a truly native first-depth factor χ(q)^{w_q} of nontrivial odd rank part. If all these latter values were 1, then χ(2^{n+2^s t}+1)=γ, contradicting I=1. Thus at every retained t at least one such q has χ(q)^{w_q}≠1; exact prime-order ℓ implies χ(q)≠1 and ℓ∤w_q. Each selected q activates at most O(1/R) normalized offsets (odd rank d' divides m+t), so there are ≫R distinct q. All are fresh from BOTH central signs since their order has binary valuation s+3, whereas a divisor of central plus has valuation s+1 and central minus at most s. This proves the theorem with R=(m/4)^θ≍m^θ, after harmless adjustment of constants in the order threshold (or replace θ by a slightly smaller θ).

For shorter H with p≤H^(2−δ), H≥m^{1/(2−δ)}>m^(1/2+c_δ); pure rank removal still costs o(1) using the same raw U bounds. If H<m^(2/3+ε), skip surplus discard. Then the argument forces χ(q)^{v_q(actual neighbor)}≠1, hence the ACTUAL depth coprime to ℓ, but not necessarily the first native w_q. This distinction prevents an unsupported ordinary-prime inference at surplus-bearing sources.

## 4. Limitations and relationship

The character sieve is stronger than the previous tame ratio own-depth transfer in the moderate-height sector because it imposes actual odd first depths for ℓ=2 regardless of the owner's coindex parity. It also independently yields prime-by-prime avoidance for every ℓ|p−1, not necessarily ℓ|2n. The selected q depend on χ; the theorem does not guarantee one q with depth simultaneously avoiding all ℓ. Nor does odd depth exclude higher odd repeated depths. We do not prove owner rarity, or unrestricted p beyond m^(2−δ); in particular no fixed-shift squarefree infinitude follows.
