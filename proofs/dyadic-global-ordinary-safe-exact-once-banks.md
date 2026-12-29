# Large exact-once banks on genuinely ordinary-square-safe dyadic rows

AI-assisted proof note, 29 December 2026. This combines the previously derived base-2 ordinary-prime density / finite order-law certificate with a new randomized blocking argument on actual exponent prime supports. No fixed-shift squarefree infinitude is asserted: intrinsic Wieferich squares remain uncontrolled. "Ordinary" means an odd prime p with v_p(2^(p−1)−1)=1; exact-once refers to its actual valuation in the indicated integer.

## 1. Statements

Assume the named ordinary-density inequality of [the determinant input](non-wieferich-density-asymmetric.md): for any prime set of natural relative density t>0.52683, its intersection with ordinary primes has positive lower relative natural density. This follows from its explicit scaled weighted inequality; alternatively use the later independently reported [Ogarko result, arXiv:2612.36233v2](https://arxiv.org/abs/2612.36233v2) provided its weighted density >0.47458 is used only to obtain infinitely many positive-density dyadic bands. No hypothesis on actual Wieferich ranks is made.

(a) There exist fixed e∈{1,2,3,4} and δ>0 and infinitely many squarefree odd m such that the actual normalized plus row

    M=(2^(2^(e−1)m)+1)/(2^(2^(e−1))+1)

has no square divisor from any ordinary prime, yet has at least c(log m)^(1+δ) distinct ordinary prime divisors of valuation exactly one. In the full unnormalized plus row, the only possible ordinary square divisor comes from its seed B+1 (B=2^(2^(e−1))), which is one of the primes 3,5,17,257. That prime has valuation at most two, and all selected ordinary primes remain exact-once in the unnormalized row. Hence even this one possible ordinary square is a single fixed seed prime. An arbitrary number of intrinsic nonseed Wieferich owners is not excluded.

(b) There exist one fixed sign σ∈{−1,+1}, one fixed v≥0, δ>0, and infinitely many squarefree odd m such that the actual **unnormalized** integer 2^(2^v m)+σ has no ordinary prime square at all and has at least c(log m)^(1+δ) distinct exact-once ordinary prime divisors. The sign is not necessarily plus. The proof below gives v=0 for minus, and v∈{0,1,2,3} for plus. In particular, the log mass of exact-once factors is superlinear in log m in both (a) and (b). This strengthens the previous [large exact-once lcm bank](dyadic-simultaneous-exact-one-smooth-rank-banks.md), which supplied no simultaneous full ordinary-square safety.

## 2. Genuine internally safe donor ranks

Write ord_p(2)=2^{e(p)}d(p), d(p) odd. For a fixed target color e≥1, let d be odd and squarefree. LTE at q of the same color gives

    v_q(2^(2^(e−1)d)+1)=v_q(2^(2^(e−1)d(q))+1)+v_q(d/d(q))

if d(q)|d, and zero otherwise. For ordinary q the first term is exactly 1. In the normalized quotient, primes with d(q)=1 contribute v_q(d) only, at most one. For q with d(q)>1, an ordinary square is exactly q d(q)|d. Since d is squarefree, d(q) must also be squarefree for this to happen. We impose the stronger restriction q d(q)∤d for **all** same-color q with d(q)>1 and squarefree d(q), ordinary or not. This is the exact sufficient internal-safety condition used in the simultaneous result of [the squarefree order-density note](dyadic-squarefree-order-prime-density.md), whose unconditional finite computation and tail prove a density >0.53045 for e(p)∈{1,2,3,4}, d(p) squarefree and these restrictions. Delete the finite d(p)=1 labels. Intersecting with ordinary primes by the named determinant inequality gives positive lower relative natural density of genuine ordinary donors, each with its own internally safe seed-normalized target. For (b), we will include the d(q)=1 obstructions for plus as well; for minus at color e=0 the target is 2^d−1 and no prime has odd order 1, so precisely the nonseed condition applies.

## 3. Random support blocking: preserve many donors while forbidding cross-row ordinary squares

Here is the elementary point that makes a large lcm safe, even though an arbitrary lcm of individually safe donor ranks need not be safe.

For a fixed color e and a finite family of squarefree odd ranks d_i, suppose each d_i is internally safe: for every odd prime q of color e with squarefree d(q)>1 (and optionally with d(q)=1), q d(q)∤d_i. In the seed-gate version with d(q)=1 included, no such seed q may divide any d_i. Let U be the finite union of the odd prime supports of the d_i. Extend U by adjoining all prime factors of d(q) for q∈U of color e with d(q)>1 squarefree. Independently select each prime in this finite universe into a random set A with probability 1/2. For q∈U∩A of color e, d(q)>1 squarefree, remove q if every prime factor of d(q) lies in A. Also remove any color-e seed prime q if enforcing the optional seed gate. Let S be the remaining set.

For every squarefree odd integer m supported on S∩U, no q d(q) with q∈U of color e and d(q)>1 divides m: otherwise q and all prime factors of d(q) belong to S∩U⊂A, which would have deleted q. If d(q) is not squarefree, it cannot divide squarefree m. If q∉U, q∤m. The optional seed gate prevents q|m whenever d(q)=1. Consequently **every squarefree exponent supported on S∩U is ordinary-square-safe**, with the exact seed convention specified.

For each rank d_i and every q|d_i to which the deletion rule applies, there is at least one prime factor b_{i,q}|d(q) not dividing d_i. Indeed q∤d(q) because d(q)|q−1, and the internal safety assumption says q d(q)∤d_i; since d(q) is squarefree, some prime factor is missing. Pick one such blocker. The event that all prime factors of d_i are selected into A, and all chosen blockers are omitted, implies d_i is supported on S∩U. The required included and excluded sets are disjoint. There are at most ω(d_i) distinct blockers, so the probability of survival is at least

    2^(−2ω(d_i)).

This bound does not require independence of different donors' survival events. If d_i has no seed factors when enforcing the gate, the additional deterministic seed deletion has no effect on it. By linearity of expectation, some single S retains at least Σ_i 2^(−2ω(d_i)) donors, while the lcm of their ranks is squarefree and supported on S∩U. In particular all cross-row ordinary squares are excluded, not just the squares tested on each donor individually.

## 4. Many donors with a short lcm; actual exact-once mass

From any positive-lower-density donor set among primes, there exist infinitely many dyadic bands [X,2X) containing at least c X/log X donors for fixed c>0. Indeed if all late dyadic bands had proportion arbitrarily small, summing over bands would contradict positive lower density. The same conclusion holds if the donor set has positive lower weighted density with weight log p/p, by summing the bounded dyadic interval weights. We apply this to the union of the finitely many colors obtained in section 2 or section 5 below.

Two further uniform deletions cost arbitrarily small fixed proportions of X/log X.

First, remove primes with P+(p−1)>X^θ for a fixed θ<1 sufficiently close to 1. Write p=k r+1 with r prime >X^θ, k≤2X^(1−θ). The classical uniform two-linear-form upper sieve gives O((k/φ(k)) Z/log² Z) prime pairs r,kr+1 with r≤Z=2X/k and k even. For θ≥.9, sum this bound over k, using Σ_{k≤H}1/φ(k)≪log(2H), to get O((1−θ)X/log X + X/log²X), with absolute constants. This is the same elementary deletion in the [previous lcm bank, section 2](dyadic-simultaneous-exact-one-smooth-rank-banks.md). Thus choose θ so that the removal is <cX/(4log X) for all sufficiently large X.

Second, Σ_{X≤p<2X} ω(p−1)≪(X/log X)loglog X. For prime divisors ℓ≤√X, Brun–Titchmarsh bounds the count p≡1 modℓ by O(X/(φ(ℓ)log X)), and their reciprocal sum is O(loglog X). At most two factors ℓ>√X divide p−1<2X for sufficiently large X. Markov's inequality shows that by choosing a large fixed C, donors with ω(p−1)>C loglog X cost <cX/(4log X). In particular all remaining d(p)|p−1 have ω(d(p))≤C loglog X. The fixed colors have finite count, so pass to a subsequence of bands with ≫X/log X donors in a single fixed color e.

Apply section 3 to these donor ranks, counting donor primes separately even when their ranks coincide. Its expectation argument gives at least

    D ≫ X/(log X)^(1+2C log 2)

retained distinct donor primes. Set m equal to the lcm of their odd orders d(p). Since the ranks are squarefree with all prime factors ≤X^θ, m is squarefree and log m ≤ Σ_{ℓ prime ≤X^θ}log ℓ ≪ X^θ. All selected donor primes are ≥X, so none divides m. For plus color e, the exponent n=2^(e−1)m is an odd multiple of the donor's own half-order. For minus color e=0, n=m is a multiple of its full odd order. LTE now gives each selected ordinary p actual valuation one in the full signed integer, and in the normalized plus quotient too, since p≥X is not a seed prime. The absence of all other ordinary squares (with the stated seed gate) is the support condition of section 3.

Choose δ=(1/θ−1)/2>0, so θ(1+δ)=(1+θ)/2<1. The lower count D then exceeds c'(log m)^(1+δ) for all sufficiently large bands; its log mass is even larger. The m are unbounded, because a fixed exponent has only finitely many prime divisors whereas selected p≥X→∞. This proves (a) and reduces (b) to finding the unnormalized donor set.

## 5. Unnormalized donor set for one fixed sign

We give a deliberately slack exact density lower bound of the necessary size, so this addition does not rely on knowing which color contains the ordinary primes. Use e=0 for minus and e=1,2,3,4 for plus; the total dyadic-color probability is t_0+t_1+t_2+t_3+t_4=47/48. The unconditional order-law and independence proof in [the squarefree order-density note](dyadic-squarefree-order-prime-density.md) states t_0=t_1=7/24, t_2=1/3, t_j=2^(−j)/3 for j≥3. The unconditional probability that odd rank d is squarefree is C_*=∏_{ℓ odd}(1−1/(ℓ²−1))>0.794988. Conditioned on squarefree d, a fixed odd prime ℓ appears independently with probability (ℓ−1)/(ℓ²−2)≤1/ℓ.

For plus colors 1..4, the same note already bounded the sum of conditional forbidden nonseed probabilities, weighted by color, by 0.0178+0.00244=0.02024 using a finite computation through L=300000 and a dyadic tail. Add the actual seed conditions q∤d, for q=3,5,17,257 in colors 1,2,3,4 respectively. Their weighted conditional union bound is

    (7/24)(2/7)+(1/3)(4/23)+(1/24)(16/287)+(1/48)(256/66047) <0.144.

These are the only rank-1 primes of the four colors because the indicated Fermat seeds themselves are prime.

For the minus color 0, no rank-1 prime exists. The corresponding finite union bound up to L can be computed with exactly the same code as the cited note, retaining precisely ord_p(2) odd and squarefree, and multiplying by 7/24. The following exact certificate gives 6049 retained primes and a rounded-up weighted sum of 14652704789/10^12<0.01466. The finite computation uses all such primes, not only ordinary ones.

~~~python
from math import isqrt
L, scale = 300000, 10**12
spf = list(range(L+1))
for p in range(2,isqrt(L)+1):
    if spf[p] == p:
        for j in range(p*p,L+1,p):
            if spf[j] == j: spf[j] = p
def factors(n):
    a=[]
    while n>1:
        q,e=spf[n],0
        while n%q==0: n//=q; e+=1
        a.append((q,e))
    return a
total=count=0
for p in range(3,L+1,2):
    if spf[p]!=p: continue
    d=p-1
    for q,_ in factors(d):
        while d%q==0 and pow(2,d//q,p)==1: d//=q
    if d%2==0: continue
    f=factors(d)
    if any(e>1 for _,e in f): continue
    a,b=7,24
    for q in [p]+[q for q,_ in f]:
        a*=q-1; b*=q*q-2
    total+=(a*scale+b-1)//b
    count+=1
assert count==6049 and total==14652704789
~~~

For a band R<q≤2R of odd-order primes, the count with d(q)≤T is ≤min(2R,2T²)/log R: the first bound is the standard elementary prime upper bound as in the cited note, and the second follows from divisibility of ∏_{1≤j≤T}(2^j−1), whose log is at most T(T+1)log 2/2≤T² (T≥1). Integrating the count against dT/T² gives Σ 1/(q d(q)) ≤4/(√R log R) (the same calculation as the cited plus tail). Summing R=2^j L and weighting by t_0=7/24 gives <4(7/24)/(1−1/√2) /(√L log L)<0.00058. Thus the minus weighted conditional loss is <0.0153. Passing from finite order conditions to the full union uses exactly the tail argument of the cited note: for q≤X^(1/3) use Brun–Titchmarsh on p≡1 mod q d(q), for larger q use the integer count and the dyadic reciprocal estimate; odd-rank squarefree truncation is treated by q²|p−1. All constants are absolute on this fixed finite color menu.

Therefore the genuine donor set satisfying all internal ordinary-square conditions before requiring ordinary p has natural relative density at least

    C_* (47/48−0.02024−0.144−0.0153) > 0.635,

which is strictly above 0.52683. After intersecting with ordinary primes via the determinant input, there are a positive lower relative density of donors, and the random support construction of sections 3–4 applies to their fixed sign/color subsequence, with seed gate enforced. This proves (b).

## 6. What the result does and does not control

The random blocking is genuinely global in the actual selected exponent's support. It does not merely check small owner primes, or individual donor ranks. The exact LTE condition means **all** ordinary repeated primes are absent in the entire normalized plus row (and the entire unnormalized row in (b)). At the plus seed the remaining full-row valuation is at most two when the optional seed gate is not enforced. A Wieferich prime q with d(q)|m and q∤m can still occur to depth≥2. The blocking of q d(q) never forbids these intrinsic square owners. A singleton high native Wieferich prime remains fully possible, so no fixed-shift whole-squarefree infinitude follows.

## 7. Also exclude both known base-2 Wieferich primes, without losing the bank

The construction admits a finite gate strong enough to remove 1093 and 3511. Their exact orders are 364=4·91 and 1755=3^3·5·13, respectively (verified by modular exponentiation at each prime and all prime-divisor quotients). The latter odd rank is not squarefree and thus cannot divide any constructed squarefree m; it has no plus color in any event. The former has color e=2, odd rank 91=7·13. At the donor-selection stage remove color-2 ranks containing both 7 and 13. By the same fixed-prime order law used above this costs at most

    (1/3)(6/47)(12/167) < 0.00306

in natural relative prime density (ignoring the additional factor C_*≤1 for the squarefree condition only enlarges the loss). Even the smaller normalized-plus donor set from section 2 therefore retains density >0.53045−0.00306=0.52739>0.52683 before requiring ordinary donors. The section-5 donor set has much more slack. In an e=2 donor band, each surviving d misses 7 or 13. Retain the larger of the two classes (at least half), and then the lcm of all retained ranks misses that fixed prime. Run the same random blocking on that bank; it can only remove further donors. Consequently 91∤m on the actual final row. Other colors never contain 1093 in the first place. These extra restrictions do not change any exponent or mass bounds.

Thus both constructions can exclude **every square of an ordinary prime and both explicitly known Wieferich primes**, with the one possible unnormalized plus seed exception in (a). In particular, conditional only on the published computational coverage report, they exclude **all odd prime squares of primes below 2^64** in the normalized plus row and actual signed row of (b). The named coverage input is the [PrimeGrid completion report, message 158973, 29 December 2022](https://www.primegrid.com/forum_thread.php?id=10037&postid=158973), which reports no additional Wieferich primes below 2^64; it is also cited by [Bachmann's arXiv:2612.09531v1](https://arxiv.org/abs/2612.09531v1). The exhaustive search itself has not been independently rerun in this proof. An unknown larger Wieferich prime may still square-divide the actual row; neither this computationally bounded gate nor the unbounded ordinary-square gate proves whole squarefreeness.