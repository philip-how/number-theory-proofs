# Simultaneous two-sign ordinary-square-safe exact-once banks with fixed seed stripping

AI-assisted proof note, 29 December 2026. Companion to [global ordinary-square-safe exact-once banks](dyadic-global-ordinary-safe-exact-once-banks.md) and [the earlier simultaneous lcm construction](dyadic-simultaneous-exact-one-smooth-rank-banks.md). Uses the named base-2 non-Wieferich density result (weighted lower density >0.47458 in [Ogarko, arXiv:2612.36233v2](https://arxiv.org/abs/2612.36233v2)), together with the unconditional finite order-law, sieve and support arguments below. Only ordinary primes (non-Wieferich to base 2) are controlled; no intrinsic Wieferich-square exclusion or whole-row squarefree infinitude is asserted.

**Theorem.** There exist fixed v∈{0,1,2,3}, fixed positive integers A_+,A_- supported on {3,5,17,257}, a fixed δ>0 and infinitely many odd positive integers m, with n=2^v m, for which BOTH actual integers

    (2^n+1)/A_+,     (2^n−1)/A_-

are positive integers having no ordinary prime square divisor, and each has ≫(log n)^(1+δ) distinct ordinary prime divisors of valuation exactly one. Each A_σ is at most a product of powers of the indicated primes with exponents ≤7, and its factors remove precisely the seed-prime valuations in their corresponding signed integer. Thus the unnormalized signed rows have no ordinary square except among a fixed finite seed list with bounded depth; the stripped rows have none anywhere. This is not a statement about Wieferich prime squares.

## 1. A common safe odd-rank set of density >.825

Write ord_p(2)=2^{e(p)}d(p), d(p) odd. Use the independently established unconditional order law from [the squarefree-order note](dyadic-squarefree-order-prime-density.md): odd coordinates V_l=v_l(d(p)) for distinct odd primes l are independent, with tails P(V_l≥j)=l^{2−j}/(l²−1); they are independent of the dyadic color e(p), which has masses t_0=t_1=7/24, t_2=1/3, t_j=2^(−j)/3 for j≥3. The total color mass for e=0..4 is 47/48, and its largest individual mass is 1/3.

Define the common odd-rank safety set by requiring q d(q)∤d for every odd q with e(q)≤4 and d(q)>1 (whether ordinary or Wieferich), and v_l(d)≤6 for each seed l=3,5,17,257. Unlike the previous proof we do not require d squarefree. The forbidden probability for q d(q) is exactly the product of coordinate tails. It is at most (π²/8)/(q d(q)), since the product over odd primes of (1−1/l²)^−1 is π²/8. Every nonseed q≥7, and d(q)≥3. Hence each forbidden probability is <.059.

The following exact certificate sums the forbidden probabilities over q≤L=300000, e(q)≤4, d(q)>1, rounding every term upwards:

~~~python
from math import isqrt
L, scale = 300000, 10**12
spf=list(range(L+1))
for p in range(2,isqrt(L)+1):
    if spf[p]==p:
        for j in range(p*p,L+1,p):
            if spf[j]==j: spf[j]=p
def fac(n):
    a=[]
    while n>1:
        q,k=spf[n],0
        while n%q==0: n//=q; k+=1
        a.append((q,k))
    return a
total=count=0
for p in range(3,L+1,2):
    if spf[p]!=p: continue
    d=p-1
    for q,_ in fac(d):
        while d%q==0 and pow(2,d//q,p)==1: d//=q
    e=0
    while d%2==0: d//=2; e+=1
    if d==1 or e>4: continue
    a,b=p,p*p-1
    for q,k in fac(d):
        b*=q*q-1
        if k==1: a*=q
        elif k>2: b*=q**(k-2)
    total+=(a*scale+b-1)//b; count+=1
assert count==25453 and total==164772632568
~~~

For q>L, use the dyadic estimate from the same order-law note (for e=0, the proof uses ∏_{j≤T}(2^j−1) instead of plus values):

    Σ_{R<q≤2R, e(q)=e} 1/(q d(q))
      ≤ 4 sqrt(2^{max(e−1,0)})/(sqrt R log R).

Consequently the tail of the forbidden-probability sum over all colors e=0..4 is at most

    (π²/8)·4(1+1+sqrt2+2+sqrt8)/[(1−1/sqrt2)sqrt L log L] <.020105.

The total sum is <.185. All avoidance events are decreasing in independent odd coordinates. The positive-association inequality gives their intersection probability at least the product of their probabilities. For 0≤z≤.059, log(1−z)≥−z−z²/[2(1−z)], from the logarithmic series. The product is thus at least exp(−.185−(.059·.185)/(2·.941)) >.826. The four seed caps cost at most Σ_{l=3,5,17,257} l^{−5}/(l²−1)<.000528. We obtain a common safety probability S>.825.

These infinite-statistics densities are actual natural prime densities. Indeed for the forbidden q with q≤X^(1/3), apply Brun–Titchmarsh to p≡1 mod q d(q), while for q>X^(1/3) the integer count ≤X/(q d(q)) and the displayed dyadic estimates give o(X/log X); the resulting small-q bound tends to zero as the finite cutoff grows, since Σ 1/φ(q d(q)) converges (q d(q)/φ(q d(q))≪loglog q). Seed caps involve only fixed powers. Exact finite-coordinate color independence extends to the limit. In particular the actual safe prime set in color e has density S t_e.

## 2. Two ordinary colors in bands, and why one must control mixed lcms

The density input gives infinitely many dyadic intervals [X,2X) with ordinary prime log(p)/p mass ≥.4745 log 2; otherwise summing late bands contradicts its lower weighted density >.47458. On each such band, count measures may equivalently use the weights log(p)/p divided by log 2; the total is 1+o(1), and for every fixed set with natural relative density t its mass is t+o(1), by partial summation. The same holds for every fixed finite intersection of such sets. Thus the mass of ordinary safe donors among colors 0..4 is at least

    .4745−(1−47 S/48)−o(1).

This exceeds S/3+δ_0 for a fixed δ_0>0, since (31/48)·.825>.5255. No one color can contain S/3+δ_0 eligible mass. Moreover we can delete donors with P+(p−1)>X^θ for some fixed θ<1 sufficiently close to 1, and with Ω(p−1)>C loglog X, for large fixed C, with arbitrarily small fixed weighted mass loss. The smooth deletion is exactly [section 4 of the companion](dyadic-global-ordinary-safe-exact-once-banks.md). For Ω rather than ω, the first moment has the same O((X/log X)loglog X) bound: use Brun–Titchmarsh for prime powers l^j≤sqrt X, whose sum of reciprocal φ(l^j) is O(loglog X); for l>sqrt X at most two such factors occur, and for j≥2 powers >sqrt X count all integers, with bound O(X·Σ_{j≥2,l^j>sqrt X}l^(−j))=O(X^(3/4)log X) by a power-tail integral (only l^j≤2X contribute). Markov then proves the cutoff. Choose both losses sufficiently small to retain the strict surplus δ_0.

Merely taking a common random safe support with many survivors from one color does not ensure many from another. We prove there are ≫X²/log²X **compatible pairs** of ordinary safe donors in different colors in infinitely many bands. Compatible means the lcm of their odd ranks still obeys every common safety condition from section 1.

Fix a large Y, and let Q_Y be the finite collection of forbidden q d(q) with q≤Y. Partition the odd valuation space into finitely many cells by the capped valuations of all primes appearing in these integers and in the seed caps. The cap at each prime is at least the maximum exponent occurring in those conditions (and at least 7 for each seed prime). Therefore membership in each finite condition is determined by the cell, and the coordinatewise maximum of two valuations in the same cell still satisfies the same finite conditions if each does. Let μ_C>0 be the unconditional probability of a cell C, and s_C≤μ_C the probability of that cell intersected with full common safety. We have Σ_C s_C=S. Cells of zero probability are omitted. The measures of actual primes in each cell and color converge to μ_C t_e, and of safe primes to s_C t_e by the natural densities proved above.

For each good band, let a_{C,e} be the normalized weighted mass of its ordinary safe donors (after the two deletions) in cell C and color e=0..4. Then a_{C,e}≤s_C t_e+o(1). Put A_C=Σ_e a_{C,e}, b_C=max_e a_{C,e}, and r_C=A_C−b_C. The surplus just proved gives Σ_C r_C≥δ_0 for all sufficiently late good bands (decrease δ_0 to absorb errors and the fixed deletions). With 5 colors, b_C≥r_C/4. Hence the total weighted mass of ordered donor pairs from different colors in the same cell, giving each pair measure 1/μ_C times the product of its original weights, is at least

    Σ_C (2 b_C r_C)/μ_C ≥ (1/2)Σ_C r_C²/μ_C ≥ δ_0²/2,

using Cauchy–Schwarz and Σ μ_C=1.

To remove the incompatible pairs with q>Y, first consider two independent random order vectors **conditioned to the same cell**, choosing the cell with its unconditional probability μ_C. For each coordinate, the chance their maximum has valuation≥j is at most twice the original unconditional coordinate-tail probability, conditionally averaged over that coordinate's cap. Indeed if the condition is determined by the chosen cap value then its chance is exactly the original tail, and otherwise the union bound is twice the conditional tail, averaged over caps. Since the cell is defined by independent coordinate caps, the pair coordinate-maxima are independent across distinct primes after this mixing. Thus

    Pr(q d(q) divides the lcm of the two ranks) ≤ 2^{ω(qd(q))} Pr(q d(q)|d).

The sum of these bounds over q>Y, e(q)≤4 tends to zero. In fact 2^{ω(qd)}≪_ε q^ε for every ε>0 because qd≤q², and the dyadic reciprocal bound in section 1 implies summability for ε<1/2.

This probability calculation also bounds the limiting actual weighted matching-cell pair mass, with no restriction to ordinary donors. First fix Y and a finite upper cutoff Z on q; the natural densities from the order law give the claimed probability bound for this finite set, because the actual matching-cell weights are exactly the product normalization 1/μ_C. The remaining tail q>Z is uniform: split the prime-power factors of qd(q) between the two ranks according to which attains the required full exponent. At most 2^{ω(qd(q))} assignments are possible; each gives moduli u,v with uv=qd(q) and requires p≡1 mod u, p'≡1 mod v. For q≤X^(1/4), both moduli ≤X^(1/2), so Brun–Titchmarsh bounds the pair count divided by (X/log X)^2 by O(1/(φ(u)φ(v)))=O(1/φ(qd(q))). For q>X^(1/4), use the integer count instead: if either modulus≥2X it gives no p, otherwise the number of integers 1 mod u in (X,2X] is ≤2X/u (similarly v); this gives O(log² X/(qd(q))). Summing with assignment counts and the same dyadic reciprocal bound gives o(1) for the large-q range. For the small-q range the resulting sum over q>Z tends to zero (using φ(m)≳m/loglog m), uniformly in X. The fixed matching-cell weights are bounded by 1/min_C μ_C, so for **fixed Y** the q>Z tail can be sent to zero as Z→∞. The normalized weight log(p)/(p log 2) of p in a band is O(log X/X), so the count bounds also bound weighted pair masses. This justifies the limiting probability estimate without requiring any order distribution uniformly at growing moduli.

Choose Y so large that the probability sum over q>Y is less than δ_0²/4. Finite q≤Y conditions, including the seed caps, already hold for matched-cell pairs of safe donors. Therefore the actual compatible cross-color pairs have positive weighted matching-cell mass on all sufficiently late good bands. There are finitely many cells and colors, hence in infinitely many bands a fixed pair of distinct colors has ≫X²/log²X compatible ordered pairs. (The cell weights are fixed finite constants.) Pass to that color-pair subsequence and call the two colors e_lo<e_hi.

## 3. Joint cap blocking and a safe common exponent

Let U comprise all prime factors of the odd donor ranks in the two banks, and extend the finite universe by all prime factors of d(q) for q∈U with e(q)≤4 and d(q)>1. For each prime l in this universe independently choose a nonnegative integer cap H_l with P(H_l=k)=2^(−k−1). Replace seed caps by min(H_l,6). For every q∈U of color ≤4 with d(q)>1, set its new cap to zero if d(q) divides the full vector of the *original* caps H; otherwise preserve its cap (already clipped for seeds if applicable). These simultaneous decisions only decrease caps. Any odd integer m supported on U with valuations under the new caps is common-safe: if qd(q)|m then the original caps contain d(q) and the q cap would have been zeroed.

For any internally common-safe rank d, the event of surviving these caps has probability ≥2^(−2Ω(d)). Require H_l≥v_l(d) for all l|d; for every q|d of the nonseed colors choose a witness l with v_l(d)<v_l(d(q)) (possible since q∤d(q) and qd(q)∤d), and require H_l=v_l(d) at that witnessing coordinate. All constraints are consistent, including when one witness is selected several times, since it always uses the same v_l(d). The probability is 2^(−Σ_l v_l(d)−number of exact-cap constraints)≥2^(−2Ω(d)). The seed clips preserve d because it is safe.

For a compatible donor pair d_i,d_j, apply this bound to d=lcm(d_i,d_j), which is internally common-safe. Both ranks survive if d survives. Since Ω(d)≤Ω(d_i)+Ω(d_j)≤2C loglog X by the donor cutoff, pair survival has probability ≥(log X)^(−4C log 2). Linearity of expectation therefore gives a single cap vector retaining ≫X²/(log X)^(2+4C log 2) compatible ordered pairs between the two chosen colors. Each color contains at most O(X/log X) possible primes, so each has ≫X/(log X)^(1+4C log 2) retained distinct primes. This uses joint pair compatibility, not the unjustified inference that two separate first-moment bounds must hold in the same configuration.

Set m equal to the lcm of all retained odd ranks in both colors; m is odd and common-safe. Since ranks divide p−1<2X and are X^θ-smooth, log m≤π(X^θ)log(2X)≪X^θ; no selected prime p≥X divides m. Set v=e_hi−1 (e_hi≥1) and n=2^v m. For upper-color p, n is an odd multiple of its half-order, so p occurs in 2^n+1 with valuation exactly one by LTE and ordinary depth. For lower-color p, n is a multiple of its full order and p occurs in 2^n−1 with valuation exactly one. The common safety gate forbids every ordinary squared prime q in either sign with d(q)>1, because an ordinary square requires qd(q)|m and its respective color e(q) is ≤v for minus and exactly v+1 for plus. Seed primes q with d(q)=1 and e(q)≤4 are exactly 3,5,17,257; they are ordinary, and their actual signed valuation, when present, is 1+v_q(m)≤7 by LTE. Pass to a subsequence on which their four valuation coordinates are fixed, and hence the full stripped factors A_+,A_- are fixed. All selected donor primes exceed X and are not stripped.

Choose δ=(1/θ−1)/2, then each sign has ≫(log n)^(1+δ) exact-once ordinary primes, since θ(1+δ)<1. The exponents are unbounded because selected p≥X→∞. This proves the theorem. Intrinsic Wieferich square owners whose odd ranks divide m are not controlled by the condition qd(q)∤m, so no full squarefree claim is made.

## 4. Simultaneously exclude the two known Wieferich primes

The same two-sign theorem can impose 91∤m and 1755∤m. Indeed ord_1093(2)=4·91 and ord_3511(2)=1755, so these restrictions eliminate both actual known Wieferich prime divisibilities in either sign. (Both order calculations can be certified by modular exponentiation at the stated order and all its prime-divisor quotients.)

For this purpose demand 91∤d and 1755∤d in the common safety set of section 1. Although the surplus is now smaller, it remains strictly positive. Here are conservative rational constants sufficient to check this.

The sum of the nonseed forbidden probabilities is strictly less than .164772632568+.020105<.184878 by the exact finite certificate and tail above. The maximum is at most π²/(8·21)<.05875. The tail inequality <.020105 follows already on substituting the elementary rational bounds π<355/113, sqrt2<1.414214, sqrt8<2.828428, sqrt(300000)>547.7225, 1−1/sqrt2>.2928932, log(300000)>12.61153 in its displayed expression. The square-root inequalities follow by squaring; the logarithmic one follows, for example, by summing the positive series log y=2 Σ_{j≥0}((y−1)/(y+1))^(2j+1)/(2j+1) for y=2 and y=300000/2^18, with the first 20 terms of each. Then positive association and the same log inequality give product safety probability at least exp(−x), where

    x=.184878 + (.05875·.184878)/(2·.94125).

The first six terms Σ_{j=0}^5 (−x)^j/j! give a strict lower bound >.82642356>.82642 by exact rational arithmetic. Subtract the four seed-cap loss <.000528 and the two extra rank-gate losses, which by the odd-coordinate law are at most

    (7/48)(13/168) + (1/24)(5/24)(13/168) <.011957.

Here 91=7·13, 1755=3^3·5·13, so all valuations in these gates are explicit. The narrowed common safety probability is therefore S'>.82642−.000528−.011957=.813935. In particular

    .4745−1+(31/48)·.813935 > .0001663 > 0.

The selected dyadic colors still have weights 47/48 and maximum 1/3 independently of these odd-coordinate gates. All finite-density limits hold unchanged, as the extra gates are fixed order divisibilities. Thus the surplus proof in section 2 works with this narrowed safety set: choose θ even closer to 1 and C larger as necessary to absorb the two fixed deletions in the smaller but strictly positive surplus.

Include the two extra gates among the *finite* capped-coordinate conditions when partitioning into matching cells. The matching-cell probability and tail proof is unchanged: the only extra caps are on the finite coordinates 3,5,7,13. When extracting a good color pair from the positive mass of compatible cross pairs, also fix one matching cell with positive pair mass (there are finitely many choices), and discard donors outside that cell. For any collection of ranks within that same matching cell, including an arbitrary number of retained ranks, their lcm has the same capped valuations as those ranks. It consequently obeys both finite Wieferich gates, not merely pairwise compatibility. Apply the geometric-cap selection to these two banks within that cell. It still enforces all ordinary-square conditions globally and gives the same superlogarithmic exact-once factor count for each sign.

Therefore the theorem simultaneously removes both known Wieferich primes in addition to every ordinary square in the fixed-seed-stripped rows. By the named [PrimeGrid completion report, message 158973, 29 December 2022](https://www.primegrid.com/forum_thread.php?id=10037&nowrap=true), which reports no other base-2 Wieferich primes below 2^64, these stripped rows may be taken to have **no squared prime factor below 2^64 in either sign**. The exhaustive coverage is an explicitly named computational input, not independently rerun here. Unknown higher Wieferich owners remain unrestricted, so even this two-sign result does not prove full squarefreeness of either fixed shifted-power family.