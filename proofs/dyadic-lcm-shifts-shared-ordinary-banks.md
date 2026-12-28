# Explicit LCM shifts with large simultaneous ordinary banks, no ERH

*AI-assisted proof note, independently checked.* The ordinary-prime conclusion is a consequence of the named unconditional Ogarko v2 preprint estimate, fixed-field Chebotarev, and elementary cyclotomic arithmetic/CRT. It does not use ERH, Artin density, ABC, or conditional target membership. Ogarko's Lean archive has not been independently replayed here; the analytic input is cited explicitly. The targets are an explicit family, not arbitrary fixed shifts. Each target is fixed once its parameter is chosen, and all its resulting recurrences are genuinely infinite. No squarefree-infinitude assertion is made.

Fix N≥4 and define
  L_N=lcm(2^j−1:1≤j≤N),    b_N=L_N−2.
Then b_N is a positive odd non-square: 5|L_N for N≥4, so b_N≡3 mod5. It grows without bound, with
  log₂ b_N=(3/π²+o(1))N².
For every sufficiently large N there is a set of M_N≫N/log N distinct ordinary primes p_i≤N, all ≥N/12, each individually an original unbounded-contact prime for BOTH signs of this same fixed shift b_N. Moreover for any specified exact depths H_i≥2, bounded by a fixed H, there are positive exponents n,K with
  v_{p_i}(2^(n+2jK)+b_N)=v_{p_i}(2^(n+(2j+1)K)−b_N)=H_i
for all j≥0 and all p_i. One may take n,K≤exp(O_H(N))=exp(O_H(sqrt(log b_N))). Thus the bank size is ≫sqrt(log b_N)/loglog b_N and both signed rows have simultaneous shared exact-depth witnesses on alternating arithmetic progressions. The primes are actual ordinary (not merely possible native Wieferich) and the target b_N need not be square-core.

## 1. Exact LCM and native depths

The elementary identity
  L_N=∏_{m≤N} Φ_m(2)
holds exactly. Indeed let d_p=ord_p(2) and s_p=v_p(2^{p−1}−1) for odd p. By LTE the valuation of 2^j−1 is zero unless d_p|j, and otherwise equals s_p+v_p(j/d_p). The maximum for j≤N is s_p+floor(log_p(N/d_p)) if d_p≤N, or zero otherwise. Möbius inversion on 2^j−1=∏_{m|j}Φ_m(2) gives v_p(Φ_m(2))=s_p for m=d_p, equals 1 for m=d_p p^k,k≥1, and is zero otherwise: use the sum of μ over divisors and the identity v_p(t)=∑_{k≥1}1_{p^k|t}. Since all terms are odd, the LCM and product match at every prime.

The cyclotomic product formula gives uniformly m≥1
  log₂ Φ_m(2)=φ(m)+O(1),
because the sum of absolute logarithms of factors (1−2^{−j}) over all j≥1 converges. The standard elementary summatory totient estimate ∑_{m≤N}φ(m)=3N²/π²+O(Nlog N) follows from φ(n)=n∑_{d|n}μ(d)/d. Hence log₂ L_N=(3/π²)N²+O(Nlog N); subtracting 2 changes this by o(1), giving the claimed height.

If p≤N is ordinary to2, d_p≥2 and d_p≤p−1≤N, so p divides L_N. If also p≥N/12 and N sufficiently large, then d_p≥log₂(p+1)>12 since p|2^{d_p}−1. Therefore d_p p>N and v_p(L_N)=s_p=1. Thus every such ordinary p has exact tame valuation one in the actual original plus row 2+b_N=L_N, and b_N≡−2 modp. In particular p∤b_N.

## 2. Positive ordinary-prime mass with two bounded even-order colors, no residual-index tail

Define a fixed tame prime set
  T={p≡3 or5 mod8} ∪ {p≡9 mod16, 2 is not an eighth power modp}.
Its relative natural prime density is 19/32, unconditionally by fixed-field Chebotarev. Every p in T has even d_p with v₂(d_p)∈{1,2}.

The first two classes have density 1/2 by Dirichlet/PNT; they have (2/p)=−1 and v₂(p−1) respectively 1,2, so d_p has those same 2-adic valuations. In p≡9 mod16, the 2-part of p−1 is exactly 8, and (2/p)=1 implies v₂(d_p)≤2. If 2 is not an eighth power, then d_p is not odd, since in a cyclic group of order 8t (t odd), the subgroup of eighth powers has exactly the odd-order elements. Thus v₂(d_p) is 1 or2.

For the density of the last part, put K=L_8=Q(ζ_8,2^(1/8)). Its exact degree is 16, and K∩Qζ_16=Qζ_8. Here is a direct proof: the cyclotomic base Qζ_8 contains √2 but not 2^(1/4), since it is abelian whereas the pure quartic field is nonnormal. The radical extension over Qζ_8 is cyclic degree4 (degree at most4 from α^4=√2; any proper degree would put a fourth root of2 in base). Its unique quadratic subextension is Qζ_8(2^(1/4)), nonabelian over Q and hence different from Qζ_16. Over their common base the intersection is trivial, as Qζ_16/Qζ_8 is quadratic. Consequently the compositum has Galois group the fiber product over Qζ_8, order32. In p≡9 mod16, 2 is an eighth power modp exactly when p splits completely in K (p≡1 mod8 already). This means the unique compatible automorphism with identity projection on K and class9 on Qζ_16; it is central in the fiber product, so its Frobenius class has density 1/32. Thus the second part has density 1/8−1/32=3/32, disjoint from first two, total 19/32=.59375.

Apply the explicit compact kernel from Ogarko arXiv:2612.36233v2 Proposition 7.1, already used in prior notes:
  F(t)=max(0,min(11t/12−1,t/3,1−t/12)), I=1728/385, maxF=4/5,
  Σ_{p∈W} F(p/z)log p ≤(R+o(1))z,    R/I<.5254231,
where W is the native base-two Wieferich set and F support [12/11,12]. Fixed T has exact natural density 19/32, so PNT and partial summation give
  Σ_{p∈T}F(p/z)log p=((19/32)I+o(1))z.
Subtract the full W upper bound. The difference is a positive constant times z, since 19/32−.5254231>.068. Taking z=floor(N/12), support lies in [N/12,N] for large N, and each summand ≤(4/5)log N. Hence there are ≫N/log N ordinary primes in T∩[N/12,N] for all sufficiently large N. This uses no infinite Kummer-index approximation; the only analytic input beyond ordinary PNT/Chebotarev is the named unconditional determinant theorem.

Partition [N/12,N] into at most 4 bands of upper/lower endpoint ratio≤2, and partition additionally by v₂(d_p)=1,2. At least one of these at most8 classes has M_N≫N/log N ordinary primes. Retain that class (or any subset with the same order of cardinality). Its common 2-adic color e∈{1,2} may depend on N. Within its dyadic band, if p_i<p_j then p_j−1<2p_i and p_j−1 even, p_i odd. Therefore p_i cannot divide p_j−1, hence cannot divide d_{p_j}; reverse divisibility impossible as d_{p_i}<p_i<p_j. There are no cross-wild obstructions.

## 3. Shared exact depths and linked exponents, already actual plus tame row

The plus family has simultaneous tame contact n≡1 mod d_i at all selected primes because 2+b_N=L_N. At each ordinary p_i, v_{p_i}(2^{d_i}−1)=1, so its order modulo p_i^{H_i+1} is d_i p_i^{H_i}. All lifts of the tame class modulo p_i^{H_i} occur, and exactly one class of the p_i lifts modulo p_i^{H_i+1} yields valuation ≥H_i+1; choose any of the others to get exact H_i. These choices correspond to integer exponent classes modulo d_i p_i^{H_i}; they are pairwise compatible, as tame parts all agree with 1 and p_i∤d_j for other j. CRT gives positive n≤P in their common class, where
  P=lcm_i(d_i p_i^{H_i}).
Set K=P/2. Since all d_i have the same positive 2-adic color e and p_i odd, each ratio P/(d_i p_i^{H_i}) is odd. Therefore 2^K≡−1 mod p_i^{H_i+1}, being the unique element of order2 in the cyclic unit group, and 2^P≡1 there. It follows that the plus value at n+2jK and minus value at n+(2j+1)K are negatives of each other modulo p_i^{H_i+1}, with exact depth H_i preserved for all j≥0. If desired, add P once to n so all minus values are positive: P≥∏p_i^{H_i}≥(N/12)^{M_N}≫exp(cN)>log₂ b_N for sufficiently large N. Then n≤2P, K=P/2. Since
  log P≤∑_i[log d_i+H_i log p_i]≤(H+1) M_N log N≪_H N
by PNT, the claimed bound follows. This is one explicit family of fixed shifts with large shared ordinary-prime recurrence banks; it is not a solution for a general fixed b.

## 4. Separate elementary multirank bank without any ordinary density theorem

For comparison, one can construct even larger banks of actual unbounded-contact primes if ordinary status is not required. This is a quantitative multirank refinement of the earlier local criterion in [the prior cyclotomic norm-packet criterion](dyadic-cyclotomic-norm-packet-shifts.md); the native-transfer criterion itself is not new. Let Y=N/(log N)^2, retain all ranks m≤N with m>Y and P^+(m)≤Y. There are M=N−o(N) such ranks: ranks ≤Y are negligible, and the number divisible by a prime q>Y is ≤N Σ_{Y<q≤N}1/q=o(N) by Mertens for primes. For each rank choose a primitive prime divisor p_m of 2^m−1 by Bang–Zsigmondy (m>Y>6 for large N). Then d_p=m, p_m>m>Y and all labels distinct. Since all selected rank moduli are Y-smooth, no p_i divides any selected d_j.

Put J_N=∏_{retained m}Φ_m(2), n₀=ceil(log₂ J_N)+1, c_N=2^n₀−J_N positive odd, with J_N<c_N≤3J_N. At this actual row 2^n₀−c_N=J_N every p_m has full native valuation s_p (only its own cyclotomic factor contributes, because p_m∤each m_j and unique order). Comparing (p−1)st powers of 2^n₀ and c_N gives s_{c_N}≥s_p, so these are all actual original unbounded-contact primes even if Wieferich. All tame phases agree with n₀. For simultaneous square divisibility only, each p needs no additional wild congruence if s_p≥2, and one extra p factor in its period if ordinary. For simultaneous exact depths H_i=max(2,s_p), each period is m_i p_i^k with k≤2. Cross-wild coprimality gives a common class by CRT in either case. Since ∏p_i≤J_N and lcm_i(m_i)≤lcm(1,...,N)=exp(O(N)), the square period is ≤J_N exp(O(N))=c_N^(1+o(1)); exact max-native/square period ≤J_N² exp(O(N))=c_N^(2+o(1)). The same bounds allow adding a period to avoid any isolated zero. Sum of removed φ(m) is at most N·o(N)=o(N²), so log₂ c_N=(3/π²+o(1))N². Thus the fixed target c_N has
  M=(π/√3+o(1)) sqrt(log₂ c_N)
distinct actual simultaneous recurring square primes, all >N/log²N, with the above effective periods. This auxiliary construction is wholly elementary apart from Bang–Zsigmondy and prime estimates, but does not guarantee ordinary status or handle arbitrary fixed targets.

## 5. Optimized-height family from the ordinary bank

The same bank of M≍N/log N ordinary primes in one dyadic band with common 2-adic order color gives an even smaller constructed target: put P₀=∏p_i and b=5P₀−2. This is odd, positive, nonsquare (≡3 mod5), and b≡−2 mod every p_i, so all tame phases again equal 1. The exact lift and alternating half-period CRT argument from §3 applies unchanged. (Exact valuation one at the initial row is not needed for this argument; ordinary base status and the tame contact suffice.) Here log b=(1+o(1))M log N≍N, so M≫log b/loglog b with p_i≍log b. For any bounded prescribed depths H_i≤H, the common period is ≤∏d_i p_i^H <P₀^(H+1)<b^(H+1). This yields an unbounded family of explicitly constructed odd nonsquare shifts with the same shared ordinary primes in both signs, no ERH, conditional only on the named preprint input. It does not say that an arbitrary fixed target has such a bank.
