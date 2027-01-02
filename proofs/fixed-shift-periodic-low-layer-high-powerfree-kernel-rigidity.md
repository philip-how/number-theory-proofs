# Periodic low-layer stripping and high powerfree kernels on actual shifted-power rows

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. The stated partial result is not a solution of either fixed-shift case of Erdős #1102.

Fix integers b>=2 and c!=0, with no multiplicative-independence requirement. For n sufficiently large write N_n=b^n+c>0. At q not dividing b let d(q,j)=ord_(q^j)b and k_q(H)=max({j>=1:d(q,j)<=H} union {0}) for H>=1. This is finite; only finitely many q have nonzero k_q. Define

    B_H(n)=prod_{q|b} q^{v_q(c)}
            prod_{q not dividing b} q^{min(k_q(H),v_q(N_n))},
    D_H(n)=N_n/B_H(n).

The first product uses the eventual exact base-prime valuations (valid for large n). The upper quotient D_H consists of high-period layers, but may have primes with small first order. For integer e>=2 let K_e(m)=prod_q q^{v_q(m) mod e}, the exact e-th-powerfree parity kernel (so K_2 is the squarefree parity kernel, not the radical). Every result below concerns actual physical rows, not model residues.

**Theorem A, all fixed e.** Let L(H)=lcm(1,...,floor H). For each fixed e>=2 and any Y>=1,

    #{R<n<=2R: K_e(D_H(n))<=Y} <<_{b,c} e L(H) Y.             (1)

No assumption on other factors or actual square owners.

**Theorem B, simultaneous all depths.** Fix 0<=a<1, 0<=gamma<1-a. Let H>=1 with H<=a log R+o(log R) (for a=0 take any H=o(log R)). Then

    #{R<n<=2R: some integer e>=2 has K_e(D_H(n))<=R^gamma}
       <= R^((2+a+gamma)/3+o(1)).                           (2)

This uses the standard effective theorem on linear forms in logarithms (Matveev), no effective ABC or Subspace input. Thus on density-one integer rows, and relative-density-one prime rows, *simultaneously every depth* has high-period powerfree kernel >R^gamma. The conclusion is a necessary arithmetic constraint on actual rows, not squarefree infinitude.

## 1. Exact periodic low part

For every q^j of period d<=H, the hit b^n=-c mod q^j is either absent or one residue class modulo d. Consequently B_H(n) for n sufficiently large is an integer-valued periodic function with period L(H), since every individual layer indicator is periodic modulo a divisor of L(H), and the q|b part is eventually constant. It may have enormous values; the number of possible values is at most L(H). The identity

    K_e(N_n)=K_e(B_H(n) K_e(D_H(n)))

holds exactly at every prime by reducing valuations modulo e. Thus when high kernel <=Y, at most L(H) floor(Y) possible integer values of full kernel K_e(N_n) occur (for fixed e), regardless how large the low product is.

## 2. Uniform fixed-kernel row multiplicity

For fixed positive integer K and fixed e>=2, consider actual n in (R,2R] with N_n=K A_n^e for positive integer A_n. Split into two subintervals (R,3R/2] and (3R/2,2R], and residues n mod e. If n<m in one subinterval and same residue, write k=(m−n)/e. Then

    A_m^e-(b^k A_n)^e = (c/K)(1-b^(m−n)) !=0.

The difference between positive integer roots A_m and b^k A_n is nonzero, but dividing by their geometric sum of e terms (at least A_m^(e−1)) bounds its absolute value by

    2 |c| K^(-1/e) b^(m/e−n)

for all sufficiently large R, uniformly in e,K (use A_m^e>=b^m/(2K)). Since e>=2 and m,n lie in the same strict-ratio subinterval, m/e−n<=−R/4. This bound is <1, impossible. Hence at most 2e physical rows per fixed e,K, including A=1 and independent of the size of K. Combining with §1 proves (1). For fixed e, log L(H)=psi(floor H)=H+o(H) by the prime number theorem when H grows, and bounded H is harmless; thus H<=a log R+o(log R) gives L(H)<=R^(a+o(1)).

## 3. Uniform low logarithmic mass

The exact prime-power period identity from the already audited fixed-shift note is

    sum_{q,j: d(q,j)=d} log q = log Phi_d(b) <= d log b.

Over n∼R each layer of period d hits at most R/d+1 times. Therefore for any 1<=H<=R,

    sum_{R<n<=2R} log B_H(n) <<_{b,c} R H.

For independent b,|c| the stronger rank-two joint subgroup inventory improves this to O(R sqrt H), but the elementary bound suffices here. Set δ=(1-a-gamma)/3>0. Discard at most R^(1-δ+o(1)) rows with log B_H(n)>R^δ, by Markov and H<=O(log R) (or bounded).

## 4. Matveev depth cap on the retained rows

Suppose a remaining row has some e with K_e(D_H(n))<=R^gamma. Put K=K_e(N_n), so K<=B_H(n) K_e(D_H(n)), giving log K<=R^δ+gamma log R. Write N_n=K A^e. If A=1 then log N_n=log K=o(R), impossible. Thus A>=2, and e<=O_b(R) from e log A<=log N_n=n log b+O(1). The nonzero real linear form

    Lambda=n log b-e log A-log K = -log(1+c b^(-n))

has |Lambda|<<_c b^(-n) (and is nonzero since c!=0). Apply the standard Matveev lower bound to the two or three positive rational logarithms (omit log K when K=1), with coefficients bounded by O_b(R), fixed field degree one, fixed log b, and other heights log A,max(1,log K). It gives

    log |Lambda| >= -C_b log A (1+log K) log(2R).

The usual product-form version for exp(Lambda)-1 gives the same inequality up to an absolute additive constant on log values because Lambda is exponentially small; either standard version suffices. Comparing bounds gives n<<_{b,c} log A (1+log K) log(2R). Multiplying by e/log scale, using e log A<=O_b(n), gives

    e <<_{b,c} (1+log K) log(2R) <= R^(δ+o(1)).

This cap is uniform over every possible e with small high kernel on a retained row. Thus sum (1) over 2<=e<=R^(δ+o(1)), obtaining at most

    L(H) R^gamma * O(R^(2δ+o(1)))
       <= R^(a+gamma+2δ+o(1))

rows. Adding the discarded R^(1-δ+o(1)) rows gives (2) by the chosen δ. There is no summation over unbounded e left.

## 5. Actual square-owner consequence

For actual independent b,|c| and any exterior prime p>R with p²|N_n, its first order d_p≫(log p)^2 by the known rank-two collision marker, hence d_p>H when H=O(log R). Thus removing p² from N_n to form C does not change B_H and preserves the squarefree parity kernel of the high part (only a full square in high layers is removed). In particular every such actual owner on the good rows of (2) has high-period squarefree cofactor kernel >R^gamma. The same holds for an actual A^e owner if every prime divisor of A has first order>H, so the removed e-th powers all lie in the high part. No such first-order condition is needed for the unconditional entire-row theorem.

The private upper-layer theorem in [the exact period-layer proof](fixed-shift-prime-power-period-layer-private-cofactor-diagonal.md) additionally says these high factors are pairwise coprime across short H-bins. The present argument concerns their powerfree (parity/general-depth) kernel without assuming any retained neighbor profile. It does not exclude a private singleton square owner with a large high-period cofactor.

## 6. Strip all periods dividing an arbitrary moving modulus, rather than only small periods

For a positive integer M, define B_[M](n) as fixed eventual base-prime part times every actual layer q^j, q not dividing b, for which d(q,j) DIVIDES M. Define D_[M](n)=N_n/B_[M](n). The period divisibility selects an initial segment of q-power layers, since the successive orders divide one another. Exact periodicity in n modulo M remains true. The fixed-e bound (1) now becomes O(e M Y) for K_e(D_[M])<=Y, since possible low products are determined by those M classes. This removal can capture periods much larger than log R (e.g. any divisor of a chosen smooth polynomial-height M).

For any M<=R^a with fixed 0<=a<1, exact-layer weights and d|M<=R give

    sum_{R<n<=2R} log B_[M](n)
       << R + R sum_{d|M} log Phi_d(b)/d
       <<_b R tau(M) = R^{1+o(1)}

uniformly in M, using the standard uniform divisor bound. Thus for any one predefined moving M<=R^a the Matveev depth cap proof of Theorem B applies with unchanged exponent: for gamma<1-a, at most R^((2+a+gamma)/3+o(1)) rows have K_e(D_[M])<=R^gamma for some e>=2. This holds for all b,c as stated regardless of independence, and the chosen M may be arbitrary at each scale, not necessarily a fixed sequence of moduli.

More strongly, the following simultaneous versions allow M to depend on the actual row and owner:

* For fixed e>=2, sum O(e M R^gamma) over M<=R^a. The number of rows n∼R with any M in this range satisfying K_e(D_[M])<=R^gamma is O(e R^{2a+gamma}); hence power-saving density zero whenever 2a+gamma<1. If M belongs to a predetermined thin catalogue with at most R^(a theta+o(1)) elements up to R^a, the exponent improves to a(1+theta)+gamma, with no other change.
* For simultaneous all e>=2 and all M<=R^a, assume b,|c| multiplicatively independent. Every B_[M](n) divides B_H(n) of §3 with H=floor(R^a). The independent average bound O(R sqrt H) therefore allows discard of O(R^{1-delta}) rows to ensure log B_[M](n)<=R^(a/2+delta) simultaneously in every M. On retained rows with K_e(D_[M])<=R^gamma, the Matveev argument gives e<=R^(a/2+delta+o(1)). Sum O(e M R^gamma) over all these e and M<=R^a: this is R^{3a+gamma+2delta+o(1)}. Choosing delta=(1-3a-gamma)/3 when 3a+gamma<1 yields total exceptional

      R^((2+3a+gamma)/3+o(1)).

  For arbitrary b,c use the elementary O(RH) low mass bound instead, giving e<=R^(a+delta+o(1)) and exceptional exponent (2+4a+gamma)/3 whenever 4a+gamma<1. These are uniform all-depth/all-modulus statements, not merely fixed-modulus sieves. Thin catalogues improve the summation exponent by replacing 2a from sum M with a(1+theta); the supremum low-bound step is unchanged.

As an actual owner application, suppose p²|N_n, C=N_n/p² is squarefree (literal singleton square-root owner), and p not dividing b, with d_p not dividing a given M<=R^a. Then stripping periods dividing M removes none of the p² layers (all have periods multiple of d_p). The high parity kernel of N_n equals the part of C supported on primes q with ord_q b not dividing M. The simultaneous fixed-depth bound thus implies this high cofactor part exceeds R^gamma on density-one rows for 2a+gamma<1, for **every** such M, even if M depends on the owner. In particular if ord_C b<=R^a (defined when gcd(C,b)=1; fixed base-prime factors may be removed) and d_p does not divide ord_C b, this owner is excluded on all but O(R^{2a+gamma}) rows. The condition on d_p is essential: if p's first layer is stripped but its second remains high, high parity can instead be furnished by p itself. This is a genuine actual singleton-sector obstruction in common-period-rich cofactors, not generic squarefree infinitude.


## 7. Actual single-prime owners: remove the first-order caveat using average phase inventory

The caveat d_p not dividing M in §6 is unnecessary if one counts actual prime-power owner removals directly, rather than attempting to identify the high kernel of the whole row with that of its cofactor. Fix e>=2, and for any actual prime-power divisor p^e|N_n let C=N_n/p^e. Define B_[M](C) by retaining all q|b layers of C and every other actual layer whose order divides M; D_[M](C)=C/B_[M](C). Then for all positive M<=R^a with fixed a<1 and all Y>=1,

    #{R<n<=2R: some prime p with p^e|N_n,
                         K_e(D_[M](C))<=Y}
       <<_{b,c} e² M tau(M) Y.                               (3)

Here M is fixed for this count but may move at each scale; no exterior, ordinary, native, sole-owner, or first-order assumption on p. In particular the bound is uniform p>=2 and catches arbitrary actual cofactor parity/general-depth kernels.

Proof: for the residue r=n mod M let B_r be the fixed value of B_[M](n), using any sufficiently large representative. The removed p^e can reduce its low part by p^t with integer 0<=t<=e, since truncating a prime valuation at k_p is nondecreasing with slope at most one. The same holds at q|b where we count full valuations. Thus B_[M](C)=B_r/p^t, and if t>0 then p|B_r. This exact relation is valid when the removed prime has some but not all layers of period dividing M. The number of possible pairs (p,t>0) for fixed r is <=e omega(B_r)<=e log B_r/log 2. More sharply for an exterior p>R it is <=e log B_r/log R, but no exterior restriction is needed. Crucially the phase inventory over a **full** residue cycle satisfies

    sum_{r mod M} log B_r
       <= O_c(M)+ sum_{d|M}(M/d) log Phi_d(b)
       <<_{b,c} M tau(M),

since each eligible layer hits exactly M/d residues in that cycle and all d|M (otherwise zero hits). Hence the number of low quotient possibilities indexed by r, including t=0 regardless of p, is <=M+e sum_r omega(B_r)<< e M tau(M).

Since N_n=p^e C, K_e(N_n)=K_e(C). For each indexed low quotient and each integer high kernel V=K_e(D_[M](C))<=Y, the full kernel is exactly K_e((B_r/p^t)V). The uniform fixed-e,K gap bound of §2 gives at most 2e rows; multiplying proves (3).

Summing M<=R^a with tau(M)=R^o gives, for fixed e and Y=R^gamma,

    #{actual rows admitting ANY such prime-power owner and ANY M<=R^a
      with K_e(D_[M](C))<=R^gamma} <= R^{2a+gamma+o(1)}.        (4)

Therefore on density-one integer and relative-density-one prime rows when 2a+gamma<1, every actual p^e owner has cofactor high kernel >R^gamma for **all** proposed common-period moduli M<=R^a, without the first-order caveat. In the literal singleton square-owner case e=2, C squarefree, let C' be C with primes dividing b omitted; if ord_(C')b<=R^a, choosing this as M captures the entire cofactor (its base-prime part is always retained) and high kernel=1. Hence (4) excludes these actual owners for density-one rows for every a<1/2 (in fact at most R^{2a+o(1)} exceptional rows). This is an actual cofactor-order lower bound even when the square-owning prime has small tame order and some layers lie in the low part. C'=1 is covered by M=1. No claim that generic singleton cofactors have low order.

If the removed root is an arbitrary integer A^e with at most k fixed distinct prime factors (k>=1 fixed) instead of a single p^e, the ratio B_r/B_[M](C) is a divisor supported on at most k primes of B_r; for K_e(C) only each removed valuation modulo e matters. Thus at most O_{e,k}((1+omega(B_r))^k) possible low congruence factors. Since log B_r<=log(b^M−1)+O_c(1)=O(M) and sum_r log B_r=O(M tau(M)), summing this power over r is O_{e,k}(M^k tau(M)) (use x^k<=max(1,max x)^(k−1)x for x=1+omega(B_r)). Fixed-e,K multiplicity yields uniform fixed-M count O_{b,c,e,k}(M^k tau(M)Y), and all M<=R^a count R^{(k+1)a+gamma+o(1)}. This bounded-prime-support root extension allows repeated prime powers in A of arbitrary depth; cardinality of its support, not exponent of each prime, is the restriction.


## 8. Phase inventory improvement for a logarithmically large low cofactor

Assume independent b,|c|>1. Fix 0<a<1, beta>0, gamma>=0, and fixed e>=2. Consider actual prime-power owners N_n=p^e C with first period d_p not dividing the proposed M<=R^a (in particular d_p>R^a suffices), such that

    log B_[M](C) >= R^beta,       K_e(D_[M](C)) <= R^gamma.

Since no layer of p has period dividing M, B_[M](C)=B_[M](n), and the full kernel K_e(N_n)=K_e(C) is determined by (M,r=n mod M,high kernel V). For any 0<h<=a, put H=R^h. If all active low layers have period <=H, then log B_H(n)>=R^beta; the independent average bound O(R sqrt H) discards at most O(R^(1+h/2-beta)) rows. Otherwise at least one actual eligible layer of period d>H divides M and hits the residue r modulo M.

Let E_d be the sum of log q over all eligible layers q^j of exact period d (some hit possible), as in the audited rank-two inventory. Its cumulative sum E(T)<<T^(3/2). Each individual layer has one hitting residue modulo d, hence M/d residues modulo M when d|M. The number of possible (M,r) with M<=R^a and at least one active layer of period d>H is bounded by

    sum_{H<d<=R^a} (E_d/log 2) sum_{M<=R^a,d|M} M/d
      << R^(2a) sum_{d>H} E_d/d²
      << R^(2a) H^(-1/2),

using dyadic summation of E(T) (the final sum converges and we deliberately extend to all d>H). Over these tuples there are at most R^gamma high kernel values and at most 2e rows per determined full kernel. Therefore the total actual owner row count is

    O(R^(1+h/2-beta)) + O_e(R^(2a+gamma-h/2)).                 (5)

This is an improved simultaneous all-modulus bound in the large-low-mass sector. If beta>a/2 the first Markov step with H=R^a alone suffices. In the nontrivial range beta<=a/2 and a>1/2, (5) yields power-saving density zero when beta>2a+gamma-1 and a<2(1-gamma)/3, by taking h=2a+gamma+beta−1 (or any 4a+2gamma−2<h<min(2beta,a)). The displayed balanced h is positive and <=a under these conditions; if endpoints are used, strict slack can be chosen. Fixed e cost is harmless.

**Actual near-root cofactor order consequence.** Suppose p²|N_n, C=N_n/p², and R^beta<=log C<=2R^beta for fixed 0<beta<1. Then log p is asymptotic to n log b/2 uniformly. Its first order d_p>>(log p)^2>>R² by the individual rank-two marker. Remove from C the fixed base-prime factors to get C' coprime to b, and let M=ord_(C')b (M=1 if C'=1). If M<=R^a for fixed a<1, all actual cofactor prime-power periods divide M and no owner layer does. Thus B_[M](C)=C exactly, D_[M](C)=1, gamma=0 in (5), and no squarefree assumption on C is needed. For 0<beta<1/3, every fixed a<(1+beta)/2 is excluded on density-one rows: if a<=1/2 use (4) or its slack; if a>1/2 and beta>a/2 use Markov alone; otherwise beta>2a−1 and a<2/3 give (5). For a=1/2 itself with positive beta, (5) has h=beta>0 and both exponent 1-beta/2<1 when beta<=a/2. More generally the same balanced proof extends to any a satisfying these inequalities. Independently, at every actual row the rank-two collision modulo the entire composite C' gives M>> (log C')², since b and -c are both units in the cyclic subgroup <b> modulo C' (q dividing c but not b cannot divide C'), each nonzero relation marker divisible by C'. Thus pointwise M>>R^(2beta). Combining, for fixed beta∈(0,1) and any epsilon>0, density-one rows with such actual near-root cofactor satisfy

    ord_(C')b >= R^(max(2beta-epsilon, (1+beta)/2-epsilon)),

where the second term uses (5) only for beta<1/3 and is otherwise weaker than the pointwise bound. Actual row exceptions power-saving for any fixed strict parameter choices below threshold. This is a concrete order constraint on the entire actual cofactor even when it has arbitrary repetitions, and a strict improvement over the individual composite-modulus rank-two bound when beta<1/3. Still no contradiction to an isolated generic high owner.


## 9. Stronger weighted tail over full phase cycles, using pointwise same-period mass

This supersedes the exponents in §8. Assume independent b,|c|>1. For any single actual phase r and period d, its log mass of all active layers of exact period d is O_{b,c}(sqrt d), not merely O(d). Indeed for each q with such a layer take the largest active j of period d at that prime and make Q_d the product of these q^j (use Q_d=1 if none). It divides N_r (choose a positive representative of the phase), has ord_(Q_d)b=d when nontrivial, and its log size is at least the total log weights of the chosen layers (counting each q at most j times). Both b and -c lie in the cyclic subgroup <b> mod Q_d of size d; the elementary rank-two collision produces a nonzero integer numerator divisible by Q_d of log height O(sqrt d). Therefore the stated pointwise same-period mass bound holds, even though the unconditioned inventory E_d of layers from all different phases may be much larger.

For each proposed M<=D=R^a and residue r mod M, take r to be any sufficiently large representative. The log low portion B_r coming from d|M,d<=H, plus eventual fixed base-prime mass, is thus at most

    O_{b,c}(1 + sqrt H tau(M)).

Fix beta>0, low mass threshold Z=R^beta, and small fixed epsilon in (0,2beta). Set H=R^(2beta-epsilon). Uniform divisor bound for M<=D shows this small-period contribution is o(Z) pointwise in every tuple (M,r). If actual cofactor has log B_[M](C)>=Z, then log B_r>=Z, hence its tail weight L_tail(M,r) of active layers with d|M,d>H is at least Z/2. Sum the tail weight over full phase cycles, not physical rows. With E_d counting eligible weighted log layers,

    sum_{M<=D} sum_{r mod M} L_tail(M,r)
      = sum_{H<d<=D} E_d sum_{M<=D,d|M} M/d
      << D² sum_{d>H} E_d/d² << D² / sqrt H,

where the last bound uses the independent E(T)<<T^(3/2) inventory and geometric dyadic summation. 