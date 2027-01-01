# Tame character depth transfer: actual native source depths on prime-index neighbors

1 January 2027. AI-assisted proof note. Unlike the previous same-shift fresh banks obtained from nonzero OWNER-RELATIVE principal logarithms, this theorem constrains the extracted sources' OWN actual exponents. In the odd-coindex case it forces genuinely odd source depths (and, on a depth≤2 sector, ordinary primes). It is not an exclusion of an arbitrary isolated native square owner.

Let n≥1 and p odd with ord_p(2)=2n, a native prime of 2^n+1, at any exact depth. Put k=(p−1)/(2n), its true coindex. There is an absolute c>0 and a density-one set of actual n such that EVERY such p (no height or depth cutoff) satisfies the following. For EACH prime ℓ|2n there are ≫n/log²n distinct actual rational primes q with:
* q divides some same-shift actual 2^a+1, where a is an odd PRIME in [c n,(2−c)n], a≠n, and its paired complementary 2n−a is also prime;
* ord_q(2)=2a, q∤(2^n+1)(2^n−1);
* letting h_q=v_q(2^a+1)=v_q(2^{ord_q(2)}−1) be q's exact native depth, one has v_ℓ(h_q)≤v_ℓ(k). More precisely for a generator g of F_p^*, the residue log index b_q=ind_g(q) satisfies v_ℓ(h_q b_q)≤v_ℓ(k), with valuation of b_q interpreted by its congruence mod ℓ^{v_ℓ(p−1)}.

In particular if k is odd, taking ℓ=2 gives odd h_q and (q/p)=−1 for every extracted q. If among these physical prime-index neighbor rows every repeated native source has exact depth two (or more generally all repeated depths even), then these q are genuine ordinary primes (depth one). Without that extra own-depth hypothesis, an odd repeated depth 3 or higher also satisfies the theorem. The coindex k odd sector is possible only for n of 2-adic valuation 0 or 1, since if 4|n then p≡1 mod8 and 2 is a square modp, implying k even.

The same density-one conclusion holds relative to PRIME multipliers m in any fixed color n=2^s m. More strongly for every fixed B, it holds simultaneously for a relative-density-one set of prime m for all colors s with 2^s≤(log m)^B. Section 4 gives a different all-growing-color variant with a weaker 2-primary depth bound using same-color prime neighbors.

## 1. Central prime decompositions independent of owners

Use the classical weighted almost-all Goldbach theorem (Chudakov–van der Corput–Estermann): for every fixed A>0, apart from O_A(X/log^A X) even targets N≤X, the ordered representation count
G(N)=Σ_{u+v=N} Λ(u)Λ(v)
is at least c_0 N S(N), with S(N)=2∏_{ℓ>2}(1−1/(ℓ−1)^2)∏_{ℓ|N,ℓ>2}(ℓ−1)/(ℓ−2) uniformly bounded below. Primary classical reference Estermann doi:10.1112/plms/s2-44.4.307; weighted statement and arbitrary log saving explicitly derived in Bhowmik–Grimmelt arXiv:2607.27282 §4, Theorem 4.3 proof. Apply this to N=2n. Removing prime powers of exponent≥2 costs O(√N log³N) weight, so ≫N S(N)/log²N ordered actual prime pairs remain. Require each prime at least εN: the same fixed dimension-two upper fundamental lemma as previous Goldbach bank applies on endpoint interval length εN, with odd sieve factors ν(q)=1 if q|N and 2 otherwise, and product
V_N(Y)≪S(N)/log²Y, Y=(εN)^θ,
for fixed sufficiently small θ. Thus endpoint count O(ε N S(N)/log²N)+o(N/log²N), discarding any summand below Y first. Choose absolute ε small, retain ≫n/log²n pairs u,v≥c n. This step gives a good set independent of p. For prime m in a fixed color 2^s m, the exceptional even targets ≤2^{s+1}X have count O_A(2^s X/log^A X), negligible relative to X/log X. Uniformly for 2^s≤(log m)^B and m∈(X/2,X], sum these error bounds over O(loglog X) colors with maximal 2^s≤(log X)^B; choose A>B+3. Every retained m then has all the claimed colors good. Dyadic summation gives the asserted densities.

Delete also pairs with a summand dividing n, including u=v=n if n happens prime. There are at most O(1) such ordered pairs, since any distinct such large prime divisor ≥cn costs log(cn) in log n. Both primes exceed 3 for large n. This deletion ensures fresh source ranks and that u,v are prime-to-every ℓ|2n.

## 2. Exact tame ratio and own-depth detection

Fix any actual native p and any retained pair u+v=2n. Since ord_p(2)=2n, the only exponent j in 0<j<2n for which 2^j=−1 modp is j=n. Thus both neighbors 2^u+1,2^v+1 are p-units. Using 2^{u+v}=1 modp yields the exact tame ratio congruence
(2^u+1)/(2^v+1) ≡ 2^u mod p.
This is the same sign as −2^{u−n}, since 2^n≡−1. Let g generate F_p^*. In the cyclic additive residue-index group Z/(p−1), factor the two actual positive integers to obtain
Σ_{q≠p} [v_q(2^u+1)−v_q(2^v+1)] b_q ≡ u b_2 mod (p−1).         (1)
All prime factors of 2^u+1 are either q=3 (tame order 2) or have order exactly 2u, because u prime odd. For q=3, LTE gives v_3(2^u+1)=1 since u≠3; likewise v_3(2^v+1)=1. It therefore cancels EXACTLY in (1). For any remaining q the valuation difference is a signed single native depth, because a q of order 2u cannot have order 2v unless u=v, excluded. It cannot divide either center 2^n±1 because then its order 2u would divide 2n, forcing u|n, excluded. The same argument holds for rank 2v.

For fixed ℓ|2n, let t=v_ℓ(k), b=v_ℓ(2n)>0. The order formula in F_p^* implies gcd(b_2,p−1)=k, hence b_2 has exact valuation t modulo ℓ^{t+b}. Since u is prime to ℓ, RHS u b_2 also has exact valuation t. It is therefore not divisible by ℓ^{t+1} in this cyclic residue group. Not all summands on the left can be divisible by ℓ^{t+1}. Some actual source q at own depth h_q satisfies v_ℓ(h_q b_q)≤t (where b_q is considered modulo ℓ^{t+b}); in particular h_q is not divisible by ℓ^{t+1}. This selects a q for each pair and each fixed ℓ. Its rank 2a identifies its prime exponent and hence the complementary exponent uniquely; any q can be selected for at most the two orderings of that pair. Thus ≫n/log²n DISTINCT actual q per ℓ as asserted, uniformly owner p. The same exceptional rows work for ALL p and ℓ.

For ℓ=2, t=0, the selected depth h_q and residue index b_q are both odd, giving (q/p)=−1. The native depth equality h_q=v_q(2^{2a}−1) holds because q odd dividing 2^a+1 cannot divide 2^a−1. Since q≥2a+1>a, this is also the first-base-lift depth (no q factor in exponent 2a), exactly one iff q is genuinely non-Wieferich to base2.

## 3. What this does and does not transfer

For an owner p at depth two with odd coindex, the result is not merely a relative log bank: it proves many fresh source q whose own depths are odd. On the actual sector in which all neighbor repeated primes have even depths, these are forced ordinary first-lift primes. It does not follow that the neighboring rows themselves are squarefree, as some different q' can still own a square there. Nor does any odd depth imply q ordinary absent exclusion of odd repeated depths≥3. For general even coindex t>0, the condition v_2(h_q)≤t allows depth2 and has no obligatory ordinary implication. The result holds for every actual native p, including ordinary owners, and is a tame arithmetic necessary constraint, not a probability model. We do not infer the same q is nonzero in p's wild logarithm; this is an independently detected actual-depth bank with a tame relative character.

## 4. Arbitrary growing binary colors with same-color neighbors

Write n=2^s m with m odd. For density-one odd m and relative-density-one prime m, the weighted Goldbach theorem on 2m yields ≫m/log²m central prime pairs u+v=2m, u,v≥cm, neither dividing m (discard O(1)). Use same-color actual neighbor exponents a=2^s u, a'=2^s v, with offsets r=2^s(u−m). Their ratio modp is 2^{2^s u}. Every prime source q is either pure rank 2^{s+1} from the seed F_s or has native rank 2^{s+1}u (or 2^{s+1}v). Pure-rank valuations from F_s have the constant baseline on both rows and extra LTE only when q=u or q=v. The total number of such seed primes ≥cm is O(2^s/logm) by log mass and also O(m/2^s) because q≡1 mod2^{s+1}, q>1. Thus discarding O(√(m/logm)) pairs suffices uniformly in arbitrary s, and all pure contributions then cancel as before. High-rank q cannot divide center signs because that would require u|m or v|m, deleted. They are native to actual row a with own depth v_q(2^a+1), and distinct ranks identify pairs.

For each odd prime ℓ|m, the ratio exponent 2^s u is prime to ℓ, so the previous v_ℓ(h_q b_q)≤v_ℓ(k) bound holds. For ℓ=2, its valuation is exactly s, and the RHS discrete log has valuation t+s< v_2(p−1)=t+s+1. Thus the conclusion is v_2(h_q b_q)≤t+s, rather than t of the prime-index lower-color neighbors. This still implies at least one source term not divisible by 2^{t+s+1} and ≥c m/log²m distinct such actual q with order ≥c n, for every s including s growing arbitrarily. More generally any fixed lower-color displacement a≤s can use Goldbach target 2^{a+1}m and true neighbor color s−a; replacing 2^s by 2^{s−a} yields depth bound t+s−a, with simultaneous density for all bounded displacements by finite union. Full t bound is recovered when displacement equals s, under the prime-index theorem above.

This is an independent character-based depth transfer for actual source primes; no claim of fixed-shift squarefree infinitude or owner exclusion.
