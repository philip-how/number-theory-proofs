# Universal weighted equal-order support and quadratic moderate-index surplus square sieve
31 Dec 2026. Unconditional arbitrary fixed odd c>1, either sign. This gives a simultaneous positive-proportion prime-row ordinary/unknown-W surplus screen through a true nearly quadratic period in the moderately growing residual-index sector, as well as an unrestricted linear prime-height screen. Unlike the earlier c=±3 weighted period cutoff with smooth index under named ERH, this uses only the already checked unconditional moderate-index Kummer count. It does not exclude generic high-index or common-W plateau squares.

Let d_p=ord_p(2), i_p=(p−1)/d_p, ν_p=v_p(2^{d_p}−1). Fix any B>1. On a positive lower relative proportion of prime exponents r≤X, every p∤2c with
  p≤.79 X, OR [p d_p≤.6241 X² AND i_p≤ log d_p/(loglog d_p)^B]
fails the surplus contact p^(ν_p+1)|2^r±c. Ignore finitely many d where the menu logarithms are undefined (the height screen already handles every fixed p at surplus depth). Ordinary primes ν_p=1 are screened at square depth. Both known Wieferich square contacts are removed outright, and at p≤.79X the same holds for any unknown Wieferich prime whose true odd-row square period lcm(2,d_p)>X. Surplus at all E≥1 larger than one is automatically included. For a fixed shift and chosen sign, the lower positive margin is uniform over all actual owners, not a heuristic phase law.

## 1. Weighted finite Kummer mass
Let S be any finite odd prime set containing all odd primes≤499. Write c=u_l^(l^{e_l}) where u_l is positive odd not an lth power. At 2 write c=v^(2^e) with v nonsquare. Use exactly the previously checked finite independent relative Kummer towers over F=Q(ζ_L,√v), with L containing sufficiently deep powers of 2 and each l in S. We impose equality of the primary orders of 2 and target ±c at every l in S and at 2. In the tested finite probability model, write the base logarithm valuation j (assign zero residue valuation t) when t=v_l(p−1); its weight factor l^{j/2} equals the square root of the l-part of the residual index. At 2 the weight is 2^{j/2}. Define weighted support as expectation of the product of these factors times the tested equality indicator. This bounds every sum of candidate prime densities weighted by sqrt(i_p) on any fixed finite menu of exact indices i_p all of whose prime factors lie in S. More generally it is the moment of sqrt(i_S), where i_S=the part of i_p at 2 and S. Finite towers truncated at height H compute these events and weights on t≤H, with omitted weighted tail bounded by constant times ∑_{t>H} l^{−t/2}→0 coordinatewise (finitely many coordinates). Conditional Frobenius lift independence and finite Chebotarev are exactly as before; no infinite-field claim.

### Odd primes
For l odd, p−1 has exact exponent t≥1 with density l^−t. Conditional on t and cyclotomic data, the base log uniform mod l^t and target log uniform over multiples of l^{e_l}, independently. Put b=√l, A_l=(l−1)²/(l²−b). For primitive power e_l=0 the weighted conditional equality is
 g_0(t)=A_l+(1−A_l)l^(−3t/2)
by summing weighted valuation probabilities ((l−1)/l^(j+1))² l^{j/2} and the joint zero residue weight. For e'=e_l>0 the answer is l^(−t/2) if t≤e', and l^(−e'/2)g_0(t−e') otherwise, by the same sum shifted by e'. These are ≤g_0(t) always: for l≥5 they are ≤1/√l while A_l≥(1−1/l)²>1/√l; for l=3 the t=1 case checks 1/√3<g_0(1), t≤e' with t≥2 or e'≥2 is bounded by1/3<A_3, while t>e'=1 is at most g_0(1)/√3<4/9≤A_3. Also all g_0(t)≤1. The averaged l-factor w_l is therefore at most
 w_l^0 = 1−1/(l−1) + A_l/(l−1) + (1−A_l)/(l^(5/2)−1).
As earlier the weighted Legendre average is −δ_l where δ_l=1−w_l, since only p≡1 mod l changes its local weight from baseline 1. We have 0≤δ_l≤1/(l−1). At primitive value δ_l^0≤2l/(l³−1), because the weighted equality is ≥the unweighted equality at each valuation. In particular δ_l^0/(1−δ_l^0)≤3/10 for all odd l.

Set W=∏w_l. The product of primitive upper factors for l≤499 is <.685, and extra factors ≤1 can only decrease it. Here is an exact upward-rounded rational certificate at scale 10^12 (all calculations BigInt):
```js
function isqrt(n){if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}}
let S=1000000000000n,W=S;
for(let p=3;p<=499;p+=2){
 let q=3;for(;q*q<=p;q+=2)if(p%q===0)break;if(q*q<=p)continue;
 let l=BigInt(p),u=isqrt(l*S*S);
 let AD=l*l*S-u-1n,AN=(l-1n)*(l-1n)*S;
 let D=l*l*u-S;
 let N=(AD-AN)*(D-S*(l-1n)),den=AD*(l-1n)*D;
 let wi=((den-N)*S+den-1n)/den;
 W=(W*wi+S-1n)/S;
}
if(W>=685000000000n)throw Error("certificate");
console.log(String(W)); // 684793214950
```
Indeed AN/AD is A_l with an upward root bound, D/S lower bounds l^(5/2)−1, so N/den lower bounds 1−w_l^0=(1−A_l)[1/(l−1)−1/(l^(5/2)−1)]. All upward rounds thus preserve a valid upper product.

### 2-primary condition, nonsquare c
Let D>1 be odd squarefree part of c, T=∏_(l|D)(−δ_l)∏_(l∤D)(1−δ_l) if D|∏S, else0. This is exactly the old quadratic entanglement correction. Put η=(-1)^((D−1)/2), b=√2, q=b/4, u=q/2. At p≡3,5 mod8 the base log is odd (index 2-part weight 1), target must be nonsquare; at p≡7 the base log is zero mod2 (weight b), target square. Their combined contribution is (2+b)W/8 + [−1±(b−1)η]T/8, with sign according to target. At p≡1 mod8 both logarithms must be even, requiring χ_c=+1. Conditional on χ_c=+1 and t=v₂(p−1)≥3, independent even logs give weighted equality ∑_(j=1)^(t−1) q^j +4q^t; average with density 2^−t to obtain
 C=q/4+u²/(1−u)+4u³/(1−u).
This multiplies (W+T)/2. Total weighted support is A W+B' T, where A=(2+b)/8+C/2 and B'=[−1±(b−1)η]/8+C/2. Exact substitution of the rational bounds 1.41421356237<b<1.41421356238 gives A<.5034, |B'|<.1003, and A>|B'|.

For all varying odd δ_l, this expression is coordinatewise decreasing by the same argument as before: factor the other positive product; a coordinate not in D yields a positive constant times (1−δ_l), and one in D gives A(1−δ_l)+B''δ_l with |B''|≤|B'| since all other ratios δ/(1−δ)≤1. Thus the maximum uses primitive δ^0. At these values |T|≤.3 W (D>1, or T=0), W<.685 by certificate, so weighted support <.685*(.5034+.3*.1003)<.366.

### Square c
Target c square, so class5 cannot pass base nonsquare and one of classes3,7 can pass for each sign, contributing at most bW/4. At p≡1 mod8 the base log uniform even independently of target log, regardless of e. For fixed target valuation j<t its match probability weighted by 2^(j/2) is 2^(−j/2)≤1/√2, and if j=t it is 2^(1−t/2)≤1/√2 since t≥3. The contribution is therefore at most W/(4√2). Total ≤(3√2/8)W<.364, using W≤primitive upper product. Thus .366 is a uniform bound for all odd c>1.

## 2. Simultaneous prime-height and moderate true surplus period cutoff
Use the previous conditional-three graph lower bound >.29081 for actual low/medium surplus periods p d at any p, including unknown Wieferich, and the larger .68172 deletion bound if p3 absent. Known W square classes still removed. High p d>2X cause at most one hit per prime. At prime height p≤κX with κ=.79, all required candidates can be charged one hit including unknown W true odd-square period>X; surplus subset of this latter event is not charged twice. For the extra moderate-index branch take C=κ²=.6241. If p d≤C X² then p≤√(C i_p)X+O(1), and d≤√C X. On every prime row r≥εX, any order drop r|d forces d=r s with bounded s in terms of ε,C, hence p divides one of finitely many nonzero (±c)^s−1, impossible for large X. Prime-height branch already has same order equality after ε-discard. Let ε→0.

Fix large H. For the additional moderate branch with i_p>H, use the unconditional rank-two weighted Kummer count in [moderate residual indices, §2 equation (4)](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-moderate-index-actual-phase-cutoffs.md) with its standard mean bound ∑_(k≤z) k/φ(k)≪z. That proof applies to fixed independent rational bases 2,c²: even if −c is supported in a subgroup of odd order while c is not, c² is always supported. Precisely, the band-wise unweighted count at exact index k and d∼D is ≪ D(k/φ(k))/(log D k²) in the stipulated moderate range. Since d≤√C X/√k, split d≤√X first (there p≪√X log X), costing o(X/logX) singleton candidates. For larger d sum geometrically over D, then all k>H, obtaining count ≪(X/log X)∑_(k>H)(k/φ(k))/k^(5/2)≪(X/log X)H^(−3/2). This counts candidates independently of actual depth. High-period multiplicity already at most one; low/medium periods have been handled by the uniform graph/tail. Let H→∞ after X.

For remaining additional indices i≤H choose finite S containing every odd prime≤max(H,499). Split the tested Kummer conditions by their actual S-primary residual index i_S (and include 2), using finite depth ranges first. For any tested i_S, every height-branch p≤κX and every additional branch with i≤H have p≤κ√(i_S)X+O(1), because i_S=i in the second case and i_S≥1 in the first. Thus sum the high-prime candidate counts using the weighted support of §1, costing ≤(κ*.366+o(1))π(X). This argument does NOT require exact full index distributions of infinitely many primes: it is a finite local test upper bound for the possible support in each S-coordinate class. For rigor with unbounded i_S, when taking finite tower limit one need only separate finitely many i≤H; remaining height candidates can all be charged ≤κX, and any omitted cyclotomic-depth tails cost at most O_S(κ√H X) times their density if we pessimistically include every such p, tending to zero as finite depth increases. The displayed weighted bound more than covers these finite charges. It suffices to use the S-test candidate densities at finitely many endpoints κ√i X (i≤H) and κX.

Finally .79*.366=.28914<.29081. Hence after H→∞, ε→0 there is a positive uniform lower margin in every fixed-c case. This proves the claimed simultaneous avoidance on prime rows. One may also impose the prior density-one rank-two Ford surplus period exclusions at any fixed higher depth without additional mass. No arbitrary high-index or native plateau owner is claimed absent.
