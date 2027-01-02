# Actual private cofactor mass via exact prime-power period layers

Fix integers b>=2 and nonzero signed c. For sufficiently large n let N_n=b^n+c>0. Unlike native prime **orders**, exact prime-power periods allow automatic private logarithmic cofactor mass across almost all physical rows even when b and |c| are multiplicatively independent. This proves the short-bin cofactor determinant theorem in the independent shifted-power sector. No claim of high square-owner rarity without the retained-neighbor hypothesis.

## 1. Elementary period-layer identity

For q prime not dividing b and j>=1 let d(q,j)=ord_(q^j)b. Define L(d)=sum_{q,j:d(q,j)=d} log q, a finite sum since q^j|b^d-1. The exact identity

    sum_{d|m} L(d)=log(b^m-1)

holds including q=2: the RHS counts every prime-power layer of b^m-1 once and these are exactly those whose period divides m. Möbius inversion gives

    L(d)=log Phi_d(b).

In particular 0<=L(d)<=d log b, since all layers divide b^d-1. For any prime q not dividing b, the periods d(q,j) are nondecreasing with j under divisibility and tend to infinity (a bounded period would make b^d-1 divisible by arbitrarily large q powers). Thus for H>=1 there is a finite k_q=k_q(H)=max({j>=1:d(q,j)<=H} union {0}), with only finitely many nonzero k_q.

For actual n in (R,2R] put

    low_H(n)=sum_{q not dividing b} min(k_q,v_q(N_n)) log q
             + sum_{q|b} v_q(N_n) log q.

For a prime q|b the latter valuation is exactly v_q(c) for all large n, a fixed bounded mass. For every q^j with d(q,j)<=H, if any hit b^n=-c mod q^j exists then all hit exponents form **one** residue class modulo d(q,j), because b is a unit. On a length-R interval count <=R/d+1. Therefore, uniformly 1<=H<=R,

    sum_{R<n<=2R} low_H(n)
       <= O_{b,c}(R)+sum_{d<=H}(R/d+1)L(d)
       = O_{b,c}(R H).                                      (1)

This is unconditional and requires no restriction on Wieferich primes, native depths, sign, coprimality of b,c, or prime n. In any exponent subinterval of length at most H, each actual **upper** period layer is private: for C_n|N_n define

    C_hi(n)=prod_{q not dividing b} q^{max(0,v_q(C_n)-k_q)}.

Then log C_hi >= log C_n-low_H(n). If a prime q divides C_hi(n) and C_hi(m) on distinct n,m within a bin of width H, then q^{k_q+1}|N_n,N_m, hence d(q,k_q+1)|n-m. But d(q,k_q+1)>H, impossible. Thus all C_hi(n) in one H-bin are pairwise coprime, although a high prime q itself can have small first-layer order. The same construction works for any actual divisor P_n|N_n, not just cofactors.

## 2. Automatic high-order mass on density-one rows

Let Z=R^beta, 0<beta<1 fixed, and H=floor(Z R^{-epsilon}), with fixed 0<epsilon<beta. By (1) there are O_{b,c}(R^{1-epsilon}) rows with low_H(n)>Z/2. All other rows with log C_n in [Z,2Z] have log C_hi(n)>=Z/2. This is a genuine unconditional prime-power high-period mass statement for *arbitrary* actual divisors of each good row. For arbitrary fixed t>0 the probability version low_H(n)>tZ has O(RH/(tZ)) exceptions. Independent b,|c| gives an optional logarithmic-free o(RH) improvement in (1): any actual layer of period d must divide both b^d-1 and (-c)^d-1, because b^n=-c modulo the same layer. Their total possible log mass is at most log gcd(b^d-1,c^{2d}-1); for multiplicatively independent positive b,|c|>1 this is o(d) by Bugeaud-Corvaja-Zannier. Weighted summation in (1) gives o(RH) as H,R->infinity, H<=R, fixed q|b contribution O(R)=o(RH). Only the elementary O(RH) estimate is used below.

## 3. Actual retained-neighbor determinant without rank hypotheses

Let N_n=P_n C_n, where P_n=p^2 for a prime p, or more generally P_n=A^e for an integer A>=2 and arbitrary integer e>=2. In the arbitrary-depth variant only root-neighbor offsets d=+1,-1 are allowed; split even/odd e so d^e is fixed. In the square-root variant arbitrary fixed nonzero signed root-neighbor offsets d are allowed. Cofactor neighbors C_n-a have arbitrary fixed nonzero integer offsets a. Choose actual retained divisors of nonzero neighbors, assign every retained prime to a single neighbor (if several choose the one with maximal exponent) and let U be their radical <=R^gamma. M is the sum of their retained log masses, counting base-prime q|b root-neighbor valuations only up to n v_q(b), omitting such valuations when d is not a q-unit. Suppose

    log C_n in [Z,2Z],    M >= (1+eta) log C_n

with fixed eta>0. Then, for epsilon as above,

    #{n in (R,2R] with at least one such actual witness}
      <= O(R^{1-epsilon})+R^{gamma+2-2beta+epsilon+o(1)}.      (2)

Proof: remove the O(R^{1-epsilon}) exceptional rows of §2 (independent of the witness). Split into integer exponent bins of width min(H,floor(delta Z)), with fixed delta sufficiently small. Since H=o(Z), there are O(R/H)=R^{1-beta+epsilon+o(1)} exponent bins. Subdivide log C range into O_eta(1) boxes of width <=delta Z. For each witness trim retained divisors one prime factor at a time so M lies between (1+eta)log C and that number +log U (or take integral valuation caps as defined above). The retained support remains <=R^gamma. For each U and assignment, round log masses down on a mesh delta Z/(1+omega(U)); the stars-bars bound costs O_eta,menu(1)^omega(U)=R^{o(1)}, and total loss is <=delta Z. Uniformly, the exact actual vector (1,P C,C)=(1,X+c,C), X=b^n, has infinite log coordinate sum n log b+log C+O(1). At every q|b replace second coordinate by X, a determinant-one integral change, giving n v_q(b). At q not dividing b assigned to root neighbor use (1,C,PC-d^e C), determinant +/-1, adding retained valuation since P-d^e=A^e-d^e is divisible by A-d. At q not dividing b assigned to a cofactor neighbor use (1,PC,C-a). At q|b assigned to cofactor neighbor use (1,X,C-a). At q|b assigned to root neighbor with q-unit d use (1,X,C-c/d^e) with q-integral determinant-one coefficients; d^e(C-c/d^e)=X-(P-d^e)C, so its last coordinate has valuation at least min(n v_q(b),v_q(A-d)). For the square variant set A=p,e=2. The base-prime offsets are fixed across a bin; arbitrary depths use parity classes only.

Within each grid/box use common minima of the available local valuations and common maxima of arch logs. Uniform losses O(delta Z)+O(1) leave gap M-log C>=eta Z, hence any determinant of three physical vectors must be zero by the integer product formula (expansion at infinity costs at most 3!, local integral determinant changes have unit determinant). Each nonempty bin thus spans a rational subspace of rank<=2. Rank one fixes the entire row because first coordinate 1; rank two choose a nonzero cross-product relation of two actual vectors, with integer coefficients of logarithmic size O_{b,c}(R). Writing it as

    u X+v C+w=0

gives the **exact actual divisor lock**

    C(u P+v)=c u-w=:D.

If D !=0 then every private C_hi of every good row in this bin divides D. The C_hi of distinct physical rows are pairwise coprime by §1 and each has log size >=Z/2, so at most O(R/Z) distinct rows. If D=0 then u!=0 in any nonempty bin (otherwise v=w=0), hence P fixed. Its log size is n log b-log C+O(1) asymptotic to n log b uniformly since beta<1. Its upper-period portion has log size at least log P-low_H(n)>>R and therefore is nontrivial; since P fixed, that very prime-power upper layer prevents a second row in the same H-bin. This handles arbitrary roots without native rank, ordinary uniqueness, or primality assumptions. All counts are over distinct physical rows, so even many possible witnesses per row do not cause a problem.

There are R^{gamma+o(1)} support/grid/parity groups per exponent bin. Multiplying by R/H bins and O(R/Z) rows and adding discarded rows proves (2).

In particular whenever beta>(1+gamma)/2, take epsilon=(2beta-1-gamma)/2, which is positive and strictly below beta. Both terms are

    R^{(3+gamma)/2-beta+o(1)} = o(R/log R).

Thus the theorem has power saving on all integer rows and on prime rows for arbitrary fixed independent signed shift c (in particular 2^n+3), actual prime-square owners, and the same arbitrary depth +/-1-neighbor variant. The homogeneous case can omit the Markov loss by the stronger pointwise native-order identity, but is not needed to establish the independent case here.

Scope: a rigorous extension of the diagonal determinant's retained-neighbor hypothesis, not a proof that generic isolated owners have sufficient retained smooth mass.

## 4. Independent shift: joint subgroup inventory removes the bin-width loss

Assume now b and |c|>1 multiplicatively independent. For any q not dividing bc and any layer q^j for which d(q,j)<=T and a hit N_n=0 mod q^j is possible, both units b and -c belong to <b> of size d(q,j)<=T. Put K=ceil(sqrt(T)). The (K+1)^2 products b^u(-c)^v modulo q^j with 0<=u,v<=K cannot all be distinct. Subtract two exponent pairs to obtain a nonzero signed integer pair (r,s) with |r|,|s|<=K and b^r(-c)^s=1 modulo q^j. Its integer numerator after clearing denominators is nonzero by multiplicative independence (absolute values already suffice); denominator is a q-unit. Its logarithmic absolute height is O_{b,c}(K+1). There are O(K²) possible pairs. Assign each eligible prime-power layer to one such nonzero marker. For a fixed marker integer M, the sum of log q over all distinct layers q^j dividing M is exactly log|M|, hence any assigned subcollection has sum at most this much. The cumulative log-layer mass satisfies

    E(T)=sum log q over d(q,j)<=T with some possible hit
         <<_{b,c} T^(3/2).                                     (3)

The omitted q|bc cause only bounded fixed q|b mass, since q|c but q not dividing b cannot hit. This is a genuine weighted *prime-power* inventory, not merely a count of distinct primes, and does not use BCZ or any deep estimate.

Dyadic summation gives sum(log q/d(q,j)) over eligible layers of period <=H bounded by O(sqrt(H)): in each dyad d∈(2^{i-1},2^i] use E(2^i)/2^{i-1}=O(2^{i/2}), and sum geometrically. The layer hit count R/d+1 as in §1 therefore improves (1) to

    sum_{R<n<=2R} low_H(n) << R sqrt(H)+H^(3/2)+R
                            << R sqrt(H)           (1<=H<=R).   (4)

In §3 we may now use **full** determinant exponent bins H=floor(delta Z), with sufficiently small fixed delta for the arch loss, and discard O(R/sqrt(Z)) rows with low_H(n)>Z/2. All other steps in the divisor lock proof are unchanged: private high layers, log C_hi>=Z/2, O(R/Z) capacity per group, R^{gamma+o(1)} groups per exponent bin, O(R/Z) bins. Thus the sharper actual independent-shift bound is

    #{physical witness rows} << R^{1-beta/2} + R^{gamma+2-2beta+o(1)}.    (5)

It gives power-saving density zero for beta>(1+gamma)/2, with no bin-width exponent penalty. The proof of (4) holds for all integer rows, even without retaining any neighbor mass, and its layer decomposition yields density-one actual private upper-period divisor mass for any actual divisor of log size >=Z. The determinant conclusion still needs retained mass as in §3.

More generally for k fixed multiplicatively independent rational units a_1,...,a_k (with the signs permitted), prime-power layers on which their joint generated subgroup has size <=T have weighted log-layer inventory O(T^{1+1/k}) by exactly the same collision using K=ceil(T^{1/k}) and (K+1)^k tuples, O(K^k) nonzero markers of log height O(K), omitting fixed denominator/numerator primes. If one of the generators is the fixed base and the given rows impose actual membership of all auxiliaries in its cyclic subgroup, this rank-k bound improves (4) to O(R H^{1/k}); that auxiliary membership hypothesis is necessary and not automatic for a singly shifted power with just b,|c| independent. No claim of rank >2 for generic +3 owners.


## 5. Larger retained mass: automatic privacy throughout wider determinant bins

Continue independent b,|c| and all actual divisor/root-offset conventions in §3. Suppose log C in [R^beta,2R^beta], but actual retained mass M>=K R^kappa with fixed K>0, beta<kappa<=1. Choose any fixed exponent h with 0<h<=kappa and h<2beta. Use H=floor(delta R^h), with delta>0 fixed sufficiently small; as h<=1, H<=R. By (4), discard O(R^{1+h/2-beta}) rows with low_H(n)>R^beta/2. Across each H-bin all other C_hi have log>=R^beta/2 and pairwise disjoint support. The same holds for P_hi, with log P_hi asymptotic to n log b (since beta<1). Trim retained mass to [K R^kappa,K R^kappa+log U] and use mesh delta R^kappa/(1+omega(U)). All of the determinant proof in §3 is unchanged except the arch variation is <=O(delta R^h)+O(R^beta)=O(delta R^kappa)+o(R^kappa), and the actual gap M-log C >=(K-o(1))R^kappa. The entire cofactor band lies within the latter o(R^kappa) loss; no further log C boxes are needed. Common base-prime caps can be lowered to the bin minimum n at O(delta R^h) total log loss. Group entropy remains R^{gamma+o(1)}. The exact cross-product divisor lock height O(R), private upper parts and fixed-P branch give O(R^{1-beta}) row capacity per group. There are O(R/H)=R^{1-h+o(1)} bins. Thus the total number of physical witness rows is at most

    R^{gamma+2-h-beta+o(1)} + O(R^{1+h/2-beta}).                 (6)

This is density zero with power saving when h>1+gamma-beta, h<2beta, and h<=kappa. Such h exists precisely if beta>(1+gamma)/3 and kappa+beta>1+gamma (within the stated beta<kappa<=1). When kappa>=2(1+gamma)/3 and beta>(1+gamma)/3, the optimal h=2(1+gamma)/3 balances both terms at exponent 1+(1+gamma)/3-beta. When kappa is smaller and conditions hold, use h=kappa. This removes the prior prime-rank/private-cofactor assumption in the wider bins for independent fixed shifts, including arbitrary integer roots and ±1 root-neighbor menus. It does not force the larger retained mass in a generic isolated owner.

For fixed rank-k subgroup membership as in §4 the first term stays unchanged and the bad-row term is O(R^{1+h/k-beta}); the admissible conditions become h>1+gamma-beta, h<k beta, h<=kappa. This conditional additional-auxiliary version requires actual membership in the base subgroup at all counted layers, not merely rational multiplicative independence.


## 6. Direct actual high-owner period lower bounds without retained-neighbor hypotheses

The first bound in (4) did not require H<=R prior to its final simplification. For arbitrary H>=1 it is

    sum_{R<n<=2R} low_H(n) << R sqrt H + H^(3/2) + R.          (7)

Fix 0<beta<=1 and h>0. Markov's inequality gives at most O(R^{1+h/2-beta}+R^{3h/2-beta}+R^{1-beta}) rows with low_(R^h)(n)>=R^beta. Whenever h<min(2 beta,2(1+beta)/3) this is power-saving density zero (also relative to prime exponents). This applies to the entire actual divisor of low-period layers independent of any cofactor/retained profile assumptions. In particular for every fixed eta>0 there is a fixed small epsilon>0 such that density-one rows have low_(R^(4/3-eta))(n)<R^(1-epsilon) (for eta>=4/3 the claim is trivial with bounded H). Their entire log N asymptotic to n log b consequently lies up to o(n) mass above this polynomial period threshold. For H>=R the upper-period factors across all rows of the entire dyad are pairwise coprime, not just private inside determinant bins.

For comparison, the same individual collision from §4 gives the elementary known pointwise lower bound ord_(p^e)b >> (e log p)^2 for any actual layer p^e|N_n with p not dividing b: its nonzero marker has log height O(sqrt(d)) but is divisible by p^e. Thus a single prime of log size >>sqrt(R) already has order>R and is private at the PRIME level pointwise across the whole dyad. The novelty in (7) is the aggregate mass of arbitrarily many low-period prime-power layers (individual pointwise marker bounds alone do not control their total). Neither statement implies squarefreeness of the private primes.

The radical and squarefree kernel of N_n also have total log mass at first-layer periods <=R bounded by low_R(n), hence outside O(R^(1-epsilon)) rows that mass is at most R^(1/2+epsilon) for any fixed 0<epsilon<1/2. No bound of this order is asserted for the full high-depth mass attached to those same primes, because their upper layers may have periods >R. This distinction is essential for the squarefree problem.