# Consecutive dyadic bad blocks from consecutive primitive ranks

*AI-assisted proof note, independently audited internally, 23 December 2026.* A fixed effective integer power shift, not a moving shift or a result of squarefree infinitude. For effective shifts c=±1 and ±2 this proves nontrivial recurring long blocks of repeated odd prime factors. For c=±2^j, j≥2, the terms already have a factor 4 at sufficiently large exponents; the new statements still give separately prescribed odd owners. The same construction works before multiplying by any fixed power of two.

## Theorems

Fix epsilon>0 and an integer depth bound E≥2. There is c_{epsilon,E}>0 such that, for every sufficiently large X, put H=floor(c_{epsilon,E} sqrt(log X)). One can designate any subset of the 2H signed labels (i,sign), 1≤i≤H, sign∈{+,-}, and prescribe a lower depth e_{i,sign}∈{2,…,E} at each designated label. There is a single progression of start exponents n, of period at most X^(epsilon/2), with the following properties:

* Every prescribed label has an actual odd prime p_{i,sign} with p_{i,sign}^{e_{i,sign}} | 2^(n+i)+sign·1.
* All selected primes are distinct. Within the entire two-sign block 1≤i≤H, no selected prime divides a different label even at depth one.
* Therefore arbitrarily long consecutive nonsquarefree runs occur in both fixed shifts +1 and −1 simultaneously, and the selected witnesses are separate and private. In any interval of X consecutive sufficiently positive possible start exponents there are ≫X^(1−epsilon) members of the progression. In fact ≫X^(1−epsilon/2) is obtained with the stated period bound.

This is unconditional, using only classical primitive-divisor and lifting facts. It may leave other, undesignated square owners in any rows; the selected-bank privacy is not a statement that an undesignated label is squarefree.

There is an exact-valuation strengthening: under the all-order simple primitive-prime theorem in [integer cyclotomic simple-prime theorem](integer-cyclotomic-simple-primitive-primes.md) (its specified December 2026 Erdős–Mollin–Walsh spectral input), one can prescribe each selected valuation **exactly** e_{i,sign}∈{1,…,E}, with the same period and privacy conclusions. The input asserts for base 2 that every sufficiently large d admits a prime p with ord_p(2)=d, v_p(2^d−1)=1 and p≫phi(d)². We use this assertion only, not an independent verification or an unrestricted claim of full squarefreeness.

For a fixed j≥0, shifting the starting exponent by j transfers either assertion to 2^(n+i)±2^j=2^j(2^(n+i−j)±1), with the same odd-prime valuations. Take the starting intervals sufficiently positive that n+i−j≥1. More generally for a fixed finite menu of powers j, using a single slightly longer normalized-exponent block makes every member of the menu nonsquarefree on a common consecutive block, with odd owners; distinct normalized labels retain the selected-prime privacy. Identical normalized labels have identical odd-prime parts and cannot be assigned conflicting exact valuations.

## Primitive ranks that share a start without sharing selected wild primes

Use B=2H as an integer baseline. For each i=1,…,H set

d_i^−=B+i,       d_i^+=2(B+i).

These are 2H distinct integers, with all minus ranks in (2H,3H] and plus ranks in (4H,6H]. For H large they avoid all base-two Bang–Zsigmondy exceptional ranks (in particular d=6). A primitive prime p for a rank d is by definition an odd prime with ord_p(2)=d, hence p≡1 mod d. The [Bang–Zsigmondy theorem](https://zenodo.org/records/2131326) guarantees such a prime at every used rank. Write κ=v_p(2^d−1)≥1.

For plus ranks choose any primitive p. It exceeds d≥4H, so it divides no minus rank. It divides no plus rank either: every plus rank is even, so an odd prime >4H dividing one would force it to be ≥2p>8H, whereas the largest plus rank is 6H. For minus rank d∈(2H,3H], prefer a primitive p>3H, if one exists. Such a prime divides no minus ranks, and no plus ranks since they are twice integers ≤3H.

If no such larger primitive exists, then the only possible primitive prime at this minus rank is p=d+1≤3H. Indeed a prime p≡1 mod d with p≤3H<2d has p−1=d. We show that this one prime automatically has κ≥E for all sufficiently large H, uniformly in such ranks. This permits its tame modulus to be used without adding its own prime as a wild factor, even if p equals another label's rank.

For d>2 the cyclotomic value Phi_d(2) is odd. Its logarithm is phi(d) log 2 + O(1), uniformly in d, by the Möbius formula and absolute convergence of sum_{m≥1}|log(1−2^(−m))|. Any imprimitive prime q dividing Phi_d(2) has exponent exactly one and is the largest prime divisor of d. Here is the elementary LTE argument. Put r=ord_q(2), and t=d/r>1; if r∤d it cannot divide the layer. LTE gives v_q(2^(r s)−1)=v_q(2^r−1)+v_q(s) for q odd. Möbius inversion over divisors of d, restricted to those divisible by r, yields

v_q(Phi_d(2))
 = sum_{s|t} μ(t/s)[v_q(2^r−1)+v_q(s)]
 = sum_{s|t} μ(t/s)v_q(s).

The constant cancels for t>1. The last sum is 1 if t is a positive power of q and 0 otherwise: expand v_q(s) as a sum of indicators of divisibility by q^k, or separate the coprime part of t. In the nonzero case d=r q^k and r|q−1, so all prime divisors of r are smaller than q; thus q is the largest prime dividing d and there is at most one such imprimitive prime. Its total log mass is at most log d. At a primitive prime ord=d the exponent in Phi_d(2) equals κ, since no smaller divisor layer can contain p.

Therefore if the only primitive prime is p=d+1, its valuation satisfies

κ log p >= phi(d) log 2 − log d − O(1).

Since phi(d)≫d/loglog d, the right side divided by log p is ≫H/(log H loglog H), uniformly for d∈(2H,3H]. In particular κ≥E for fixed E and sufficiently large H. This also shows that the lower-depth minus construction extends uniformly to E up to a sufficiently small absolute multiple of H/(log H loglog H), if desired.

Different ranks have different primitive primes, so all selected primes are distinct. The only selected primes that might divide other tame ranks are the small minus primes just discussed, with κ≥E; no wild p-power is required for them in the lower-depth construction.

## Actual lower-depth CRT

For an odd primitive prime p of tame order d and κ as above, the order of 2 modulo p^e is

D_{p,e}=d p^max(0,e−κ).

The minus square/power condition at exponent m is m≡0 mod D_{p,e}. At even tame order d the plus condition is m≡D_{p,e}/2 mod D_{p,e}, since the unit group modulo p^e is cyclic and its unique order-two element is −1. These are the usual LTE/order identities.

For the chosen start n and label (i,sign) let m=n+i. The demanded minus tame congruence m≡0 mod d_i^− reduces to n≡−i≡B mod d_i^−. The demanded plus tame congruence m≡D_{p,e}/2 mod d_i^+ reduces to m≡d_i^+/2=B+i mod d_i^+, because the p-power factor is odd. It again reduces to n≡B mod d_i^+.

Thus all tame constraints share the same integer baseline B, not just pairwise compatibility. Each nontrivial wild p-power factor of a period adds one congruence for n modulo that p-power. Those primes are distinct, and, by the candidate choices, none divides any of the other tame ranks (nor its own order since d_i|p−1). The small minus primes might divide a rank but have no wild factor. Generalized CRT therefore combines the constraints for all designated labels in one progression of starts.

Let L denote a possible period. It satisfies

log L <= log lcm(1,…,6H) + E sum_{designated labels} log p
       <= O(H)+ E log 2 sum_{all 2H labels} d_i
       = O_E(H²),

since p divides 2^d−1 and the Chebyshev bound gives log lcm(1,…,6H)=O(H). Choose c_{epsilon,E} so small that H=floor(c_{epsilon,E} sqrt(log X)) makes L≤X^(epsilon/2). For any interval of X consecutive start values, the CRT class has X/L+O(1) elements, which is ≫X^(1−epsilon/2) once X large (if epsilon≥1 harmlessly replace it by a fixed smaller value). Positive start exponents can always be ensured, and any large interval gives the stated bound.

## Privacy of the selected primes across the entire signed block

For a selected minus rank d_i=B+i, a tame minus contact is m≡0 mod d_i. The block exponents have residues corresponding to B+k, with B+1≤B+k≤B+H=3H, because the progression n≡B mod d_i holds. This interval has length H<d_i, and the only positive multiple of d_i there is exactly B+i=d_i (the next multiple exceeds 4H). Thus it gives just the specified minus label. If d_i is odd it cannot hit any plus label at all. If d_i is even, a plus contact means m≡d_i/2 mod d_i. The first positive such integer is d_i/2≤1.5H, and the next is 3d_i/2>3H, so neither lies in the block interval. Thus a minus-owner p never hits any plus label.

For a selected plus rank d_i=2(B+i)∈(4H,6H], the unique half-order exponent in the block interval is B+i exactly, and every nonzero multiple of d_i exceeds 4H. Since the interval length H is smaller than the order, this gives just the specified plus label and no minus label. These checks hold at ordinary prime depth one, so the selected squares or deeper powers cannot leak to other labels. Privacy concerns the selected primes, not unselected unknown prime factors.

## Exact prescribed depths under the stated simple-primitive input

By [the all-order simple primitive-prime theorem](integer-cyclotomic-simple-primitive-primes.md), every sufficiently large d has a base-2 prime of exact order d, κ=1, exceeding c phi(d)² log 2 for an absolute c>0. The proof note uses the specified Erdős–Mollin–Walsh spectral theorem, together with cyclotomic layer estimates. Since d∈(2H,6H] and phi(d)≫d/loglog d, this prime exceeds 6H uniformly for large H. Thus choose all selected primitive primes beyond every tame rank, distinct by their orders. There is no exceptional small-minus case.

For a prescribed exact depth e (including e=1), the phase at modulus d p^(e−1) has p lifts to the phase modulus d p^e. Exactly one also satisfies the depth-(e+1) divisibility, by LTE and κ=1. Select any of the other lifts; it now ensures v_p(2^m±1)=e. Its tame part remains n≡B mod d, and the entire wild modulus p^e is independent across chosen primes and of all tame factors. The same CRT works. Its period bound is again exp(O_E(H²)), and the tame privacy proof is unchanged.

## Prior results and scope

The earlier [earlier prescribed-depth construction](dyadic-power-shifts-prescribed-prime-depths.md) constructs compatible primitive ranks to give **many prescribed prime factors on one row**, and prime exponent variants. The earlier [maximal powerfree-run note](dyadic-maximal-powerfree-runs.md) proves upper bounds and truncated attainability for **squarefree** runs of other fixed shifts. The present construction instead uses consecutive rank sets d_i=B+i or 2(B+i) with a common start congruence to force distinct private owners at every chosen offset (and both signs), giving a consecutive **nonsquarefree** run of length on the square-root logarithmic scale. We have not proved that scale sharp or that any undesignated row is squarefree. The construction is compatible with infinitely many squarefree rows, if such rows exist, and neither proves nor disproves that property for this or any other fixed shift. Lower-depth witnesses are unconditional; the exact-depth strengthening explicitly uses the prior all-order spectral theorem.


## Prime starts, including a prescribed reduced progression

For the effective shifts ±1, the same simultaneous consecutive bad blocks can be located immediately after prime start exponents. Fix any modulus m and reduced residue b mod m. Replace the baseline B=2H by a prime B in (2H,3H] with B≡b mod m, which exists for sufficiently large H by the prime number theorem in the fixed progression. Keep d_i^−=B+i and d_i^+=2(B+i).

The previous arguments work with the following bounds: minus ranks are in (B,B+H], plus ranks in (2B,2(B+H)] and are disjoint. Every primitive plus prime exceeds 2B and hence cannot divide any minus rank; being odd it can divide another even plus rank only if the latter is >=2p>4B>2(B+H). For a minus rank, prefer primitive prime p>B+H; otherwise it is uniquely p=d+1 since B+H<2d, and the same cyclotomic mass proof gives κ>=E for large H. Any larger minus prime cannot divide another minus rank or an even plus rank (divide the latter by 2). As before the only potential cross-prime factors are the small minus primes with no additional wild period. All ranks remain Θ(H), period log O_E(H²), and privacy holds: the block interval is [B+1,B+H]; the plus-contact exponents for a minus rank would be d/2≤(B+H)/2 < B+1 or 3d/2≥3(B+1)/2>B+H as B>2H. The other privacy checks follow identically. Under the exact simple-primitive theorem choose primes >2(B+H).

Every tame congruence n≡B mod d_i is reduced since B is an odd prime >H and gcd(B,B+i)=1. Every nontrivial wild congruence for lower depths or exact depths e>=2 satisfies n≡−i mod p, and p>i, so it is reduced. For an exact depth-one mark, choose a lift mod dp that avoids both the unique square lift and the possible zero class modulo p, which is possible for the large primitive p. The extra condition n≡b mod m is compatible with every tame congruence because B≡b, and wild primes exceed m for large H; it is itself reduced. Thus the final CRT class is reduced.

Dirichlet gives infinitely many prime starts n≡b mod m for each prescribed finite block. In addition Linnik's least-prime theorem (absolute exponent; see e.g. Li et al., *A lower bound for the least prime in an arithmetic progression*, https://jligit.github.io/paper/PrimesAps.pdf, introductory Linnik bound) gives a positive prime n in that class with

n ≪ L^K = exp(O_{m,E}(H²))

for an absolute K, where L now includes the fixed modulus m. When at least one label is prescribed, any positive solution n is >=B, since B<d_i and n≡B mod d_i, so these prime starts tend to infinity as H grows in the full-block application. Consequently there are starts at arbitrarily large prime exponents with H≫_{m,E}sqrt(log n) consecutive nonsquarefree rows on both signs (more precisely choose H and find a prime n≤exp(C H²), which makes H≥sqrt(log n/C)). Under Dirichlet GRH, choose H=floor(c sqrt(log X)) small enough that L≤X^min(epsilon/2,1/4). The prime number theorem in a reduced progression on [X,2X], with error O(sqrt X log²(X L)), then yields ≫_{m,E,epsilon}X^(1−epsilon)/log X prime starts carrying this block.

For a fixed power shift ±2^j, the start is instead at the fixed offset n+j from a prime n, preserving the normalized block n+1,…,n+H. No general assertion that a block *including* a prime normalized exponent is nonsquarefree is made. This distinction avoids the special obstruction for ordinary odd primes at prime exponents of 2^n+1.
