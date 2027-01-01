# Symmetric full-depth preservation yields actual all-status fresh principal digits
AI-assisted partial theorem, 1 January 2027. This complements the [ordinary erasing profile](shifted-powers-symmetric-owner-erasure-wild-profile.md), and is simpler when retaining p is desirable. Exact unrestricted singleton result includes common-W/native primes. Not a squarefree conclusion.

## Statement
Fix integers b≥2, C≠0, gcd(b,C)=1, original positive row N=b^n+C, n≥1. Let P be any nonempty finite set of odd primes p|N (square owners in particular). Put d_p=ord_p b, s_p=v_p(b^{d_p}−1)≥1, h_p=v_p(N)≥1, M_p=N/p^{h_p}. No assumption of ordinary status or independence.

For each p∈P assign any integer e_p satisfying
    e_p≥max(0,h_p+1−s_p, max_{q∈P}v_p(d_q)).
Set k_p=s_p+e_p−h_p≥1. For every arbitrary simultaneous vector (a_p)∈∏_{p∈P} F_p^×, there exist actual positive rows N_+=b^{n+j}+C and N_-=b^{n−j+T}+C (j,T positive integers) such that
1. Their ratio W=N_+/N_- has prime support disjoint from N.
2. For every selected p both rows precisely retain its original depth h_p, and
    W≡1+a_p p^{k_p} (mod p^{k_p+1}).
In particular if k_p=1 then Q_p(W)=−a_p≠0 and some actual fresh prime q∤N has Q_p(q)≠0 and exponent v_q(W) not divisible by p.

In the unrestricted single-owner case P={p}, choose e=max(0,h+1−s), so k=max(1,s−h). Thus every ordinary prime square owner and EVERY native prime with h≥s−1 (including any native plateau h=s) gives all nonzero first Fermat digits via fresh rational support, retaining exact depth h in both rows. If s>h+1, the theorem gives all nonzero principal digits at native reduced depth k=s−h instead. This works for any actual owner, private or not, regardless of height.

## Exact proof
For every old prime q|N outside P, retain it if v_p(d_q)≤e_p for all p∈P (where d_q=ord_q b, including d_2=1 if necessary). Let S be precisely these retained primes and L the lcm of all d_p for selected p and all lifted orders ord_{q^{h_q+1}}b for q∈S, h_q=v_q(N). Each lifted order divides d_q q^{h_q}; since q∉P, for all selected p its p-adic valuation is v_p(d_q)≤e_p. Hence v_p(L)≤e_p. Include all factors p^{e_p} into L to obtain L1 with v_p(L1)=e_p. Choose j=L1 m with m>0 and coprime to ∏P. The quantities j/p^{e_p} mod p are independently arbitrary nonzero residues by CRT, because L1/p^{e_p} is a p-unit. Choose j arbitrarily large in these congruences if desired.

Choose T>0 divisible by all d_q for old q|N, by all lifted orders of retained q∈S and by ord_{p^{h_p+k_p+1}}b for every selected p. Enlarge T so n−j+T>0 and the actual rows positive. For q∈S both j and T are multiples of ord_{q^{h_q+1}}, so both rows retain exact original h_q. For old q outside S∪P, some selected p has v_p(d_q)>e_p=v_p(j), so d_q∤j. Since b^n≡−C mod q and b^T≡1 modq, both rows avoid q. For every selected p, d_p|j (by construction) and b^j−1 has exact p-adic valuation s_p+e_p≥h_p+1 by ordinary LTE (valid regardless of ordinary base status, p odd). Thus both rows retain h_p exactly. Every old prime cancels or is absent; W is supported on fresh primes only.

Fix p∈P, abbreviate d,s,h,e,k,M accordingly. Write X=b^n, u=b^j, and denote the rational symmetric ratio W0=(Xu+C)/(X/u+C)=u(Xu+C)/(X+Cu). Rational negative exponents cause no difficulty because b is a p-unit and the denominator has exact valuation h. Exact identity:
    W0−1 = X(u²−1)/(X+Cu).
Since X≡−C modp is a unit (gcd(b,C)=1), u≡1 modp and p odd, numerator has valuation s+e and denominator has exact h. Thus v_p(W0−1)=k. Put c=(b^d−1)/p^s, a p-unit. By binomial expansion (or the linear first coefficient in LTE),
    (u−1)/p^{s+e} ≡ c (j/p^e)/d (mod p).
To see this even for e≫1, (1+p^s c)^p≡1+p^{s+1}c mod p^{s+2} and iterate e times (p odd); the final exponent j/(d p^e) is a positive p-unit. Hence
    (W0−1)/p^k ≡ −2 C c (j/p^e)/(d M) modp.
All constants multiplying j/p^e are p-units. Since T is a multiple of ord_{p^{h+k+1}}b, the actual denominator differs from rational denominator by a term divisible by p^{h+k+1}. Both denominators have exact valuation h, and numerator also valuation h; therefore v_p(W−W0)≥k+1. The displayed leading digit formula holds for W.

Independent CRT choices of j/p^{e_p} therefore realize arbitrary nonzero leading digits a_p simultaneously. If k=1, for rational p-local units Q_p(1+ap)≡−a modp. Its additivity on multiplicative rational units then gives the asserted nonzero fresh q contribution.

## Interpretation
This is a local actual-ratio lifting theorem using all original-row valuations, not a statement about arbitrary prime banks. It preserves every selected owner in both auxiliary rows, so the two rows are necessarily nonsquarefree if h≥2. The resulting norm-one-like ratio can force fresh prime wild digits even for common-W native plateau. The depth k≥2 branch only controls deeper principal-unit residues of the total ratio; it does not force an individual fresh prime to have a nonzero ordinary Fermat quotient. The selected owner itself is not erased in this version; its exact depth cancels in the rational ratio. No bounded row offsets, no new-owner inference, no fixed-shift squarefree closure.


## Full arbitrary finite principal-unit precision (strengthening, same choices)
In fact replace the leading-digit condition by ANY simultaneous congruences
    W ≡ w_p mod p^{k_p+t_p},  v_p(w_p−1)=k_p,
where t_p≥1 arbitrary integers and w_p any integer representatives of such classes. All original prime cancellation and exact depth claims remain unchanged.

Proof: fix selected p and abbreviate. Let L1 as above, so v_p(b^{L1}−1)=s+e=h+k and choose j=L1 m with m p-unit. As m ranges through units modulo p^t, u=b^{L1 m} ranges bijectively over all classes of exact depth v_p(u−1)=h+k modulo p^{h+k+t}. Indeed its order at that modulus is exactly p^t by LTE, and restricting to m coprime p yields exactly the p^{t−1}(p−1) classes of the annulus. Define the rational map F(u)=u(Xu+C)/(X+Cu). For any u,v both congruent 1 modulo p^{h+1}, the identity
    F(u)−F(v) = X(u−v)[X(u+v)+C(uv+1)]/[(X+Cu)(X+Cv)]
holds. The bracket is congruent 2N modulo p^{h+1}, so its exact valuation is h. Both denominators also have exact h. Consequently
    v_p(F(u)−F(v))=v_p(u−v)−h
for distinct u,v. This proves that the map from the annulus of u classes at depth h+k modulo p^{h+k+t} is well-defined and injective into the annulus of classes F(u) at depth k modulo p^{k+t}; both sets have exactly p^{t−1}(p−1) classes, so it is bijective. The target w_p selects one unit m modulo p^{t_p}. Independently prescribe these m classes by CRT for all selected p. Choose actual T divisible by ord_{p^{h_p+k_p+t_p}}b for selected p, along with earlier orders, so W and F(u) agree modulo p^{k_p+t_p}. This is a full finite interpolation theorem of the actual fresh rational ratio in the indicated principal-unit annuli. The depth conditions and interpretation are exactly as above.


## Disjoint fresh supports at every finite precision
The full all-status interpolation can additionally have disjoint fresh integer prime supports in the two actual rows, so gcd equals precisely the original retained part. This holds as follows. Before choosing L and j, include d_q for every prime q|b^n−C with q∤bC and v_p(d_q)≤e_p for every selected p. This does not increase the selected valuation bounds on L; selected p are all odd. The number b^n−C is nonzero: if zero then C=b^n and gcd(b,C)=1 impossible. Negative value is harmless. Take T even and divisible by this enlarged L and all previously prescribed periods, including precision periods. Choose actual positive exponent n_+=n+j+T_+ with T_+ an arbitrarily large multiple of T; it preserves the previous local profiles. Suppose q|b^{n_+}+C is fresh. If d_q|T, it cannot also divide a row with exponent n_-≡n−j modT: then d_q|2j, b^j≡±1 modq. Positive sign gives q|N; negative sign gives q|b^n−C. Since selected p odd and v_p(j)=e_p, d_q|2j implies v_p(d_q)≤e_p for every selected p, hence this reciprocal prime's d_q divides L|j, a contradiction. If q=2, signs coincide, positive sign argument already suffices. For all fresh q with d_q∤T, extend T to M=lcm(T, all such d_q). For each ℓ with a=v_ℓ(T)<v_ℓ(M), choose congruence modulo ℓ^{v_ℓ(M)} agreeing with n−j modℓ^a but not with n_+ modulo ℓ^{a+1}; at least two lifts exist and no primality of n_- is needed. Keep the old congruences for other primes. CRT gives arbitrarily large positive exponents n_-≡n−j modT, avoiding every one of these q since d_q∤n_-−n_+. By construction they avoid all fresh q of the first row, and retain all desired old-prime valuations and local target precision. Both fresh supports disjoint. Note that original selected p with h≥2 are deliberately retained in BOTH rows, so this does not force either to have a new square owner.
