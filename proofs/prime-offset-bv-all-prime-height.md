# Weighted Bonferroni and Bombieri–Vinogradov on prime-offset rays

Unconditional extension of the growing-stride prime-offset witness sieve. This replaces its simple union bound by averaged prime distribution over truncated products of witness moduli, at the cost of a lower (not fixed positive) surviving relative density. It includes unknown nonordinary primes at the new all-prime cutoff. The ordinary singleton obstruction outside the cutoffs remains open.

## 1. Two cutoff regimes

Keep a fixed finite affine-exponential menu, its common fully squarefree anchor n0, and fixed exponent progression as in the prime-offset theorem. Use u_i=−B_i/(A_i a_i^{n0}) and assume u_i≠±1 when applying the ordinary-superlinear and primitive-branch conclusions. We may also specify finitely many multiplicative directions u_{ij}=a_i^{b_{ij}}v_i^{c_{ij}}≠±1, v_i=−B_i/A_i, with k_{ij}=b_{ij}+c_{ij}n0≠0. Put D0=max(1,max_{i,j}|k_{ij}|), omitting the extra constraints when no directions are selected.

Write x_1=log X, x_2=loglog X, x_3=logloglog X, and fix 0<ε<1/4. As before let Z=ζ x_1, with ζ>0 small and fixed, and choose

  L=∏_{q≤Z, q prime} q^{floor(log Y/log q)},   N=floor((X−n0)/L).

The frozen powers include any prescribed fixed progression for sufficiently large X. We exhibit prime offsets r∈(N/2,N] giving actual positive n=n0+Lr≤X. In both regimes below, L≤X^ε and N≥(1+o(1))X^(1−ε). The successful rows avoid **all prime squares p² with p≤Y**, have all new tame ranks d_a>Z, and all selected new direction ranks d_{u_{ij}}>T=Z/D0. They retain the global nonordinary-lift reduction (any remaining square owner lies either in the ordinary nonzero-Q_u branch or simultaneous nonordinary branch; no p|L or ordinary with Q_u=0) and, when all u_i≠±1, the primitive residue branch exclusion p≡1 mod r and p≤r^(3/2)/(log r)^A for every fixed A>0 in the sense of separately fixing A before X grows.

- **Regime I (larger all-prime height).** Set Y=κ x_1 x_2² for any fixed κ>0. There are at least N exp(−C x_2/x_3)/log N successful prime offsets for some fixed C. Optionally require ordinary-prime square avoidance up through K=N exp(−C' x_2/x_3), with a sufficiently large fixed C'>C (as proved below), which is N/(log X)^{o(1)}.
- **Regime II (mixed cutoff).** Fix 0<η<1. Set Y=κ x_1 x_2 x_3² with κ>0 sufficiently small depending on η and the fixed data. At least a constant times N/[(log N)x_2^(η/2)] successful prime offsets remain, and ordinary square factors are absent for all p≤K=N x_2^(1−η). Here the unconditionally established thin support bound of the preceding Chebotarev–Selberg note is used. The all-prime height is larger than the earlier fixed-relative-density cutoff κ x_1 x_2 x_3.

The prime count in Regime I loses a subpower of log X, and in Regime II a power of loglog X; we do not assert a positive fixed relative density. The stronger direction rank threshold T is a constant times log X, rather than the earlier (log X)^(1/2+δ). More distant square owners are not controlled.

## 2. Frozen coordinates and independent reduced forbidden classes

The frozen stride has log L≤ϑ(Z)+π(sqrt Y)log Y=O(Z) in either regime, since sqrt Y=o(Z). Choose ζ small enough that L≤X^ε. Moreover Z²>Y for all large X. For each square-contact class n≡b mod ord_{p²}(a_i), p≤Y, choose an anchor mismatch prime-power coordinate q^e as in the integer witness sieve. If q≤Z, the entire q^e is in L (ord_{p²}(a_i)|p(p−1)), giving avoidance automatically. If q>Z then q^e≤Y and Z²>Y force e=1. The contact is avoided by excluding one residue of r modulo q, since L is invertible there. If that residue is 0 mod q, it can be omitted: the prime offsets eventually exceed Y, so cannot belong to it.

Combine the remaining reduced forbidden residues for each q>Z in B_q⊂(Z/qZ)^×, with b_q=|B_q| and weight w_q=b_q/(q−1). Initially

  b_q ≤ M(1+π(Y;q,1)) ≤ M(1+Y/q).

Hence max b_q=O(x_2²) and max w_q≪Y/Z²=o(1) in both regimes. The same frozen L handles all new tame ranks d≤Z anywhere: d|L, so divisibility on a row would imply divisibility at the anchor.

As in the growing-stride theorem, the sum of the height weights satisfies

  λ_H=∑ w_q ≪ ∑_{Z<q≤Y}1/q
                 + Y/[Z log Z log(Y/Z)]
                 + Y/[sqrt(YZ) log sqrt(YZ)].

For the second term split at q=sqrt(YZ) and apply Brun–Titchmarsh π(Y;q,1)≪Y/[q log(Y/Z)] below that point. For the third term use π(Y;q,1)≤Y/q above that point and the reciprocal prime-square tail. The factor 1/(q−1) in place of 1/q costs at most 2. The wild reciprocal sum is o(1), by Mertens and log Y/log Z→1. In Regime I this yields λ_H=O(x_2/x_3)+O(1), and in Regime II it yields λ_H≤C_M (κ/ζ)x_3+O(1), with a uniform constant C_M once κ,ζ are fixed and X sufficiently large. Indeed log Z∼x_2 and log(Y/Z)∼2x_3 or x_3, respectively; the last (trivial-count) term is O(1) in Regime I, o(1) in Regime II.

## 3. Include the stronger target-direction ranks in the independent sieve

For each fixed direction u=u_{ij} let Q_{ij} consist of prime divisors q of ord_p(a_i) for primes p∤A_i a_i B_i with ord_p(u)≤T. As proved in the anchored direction sieve, ∑_{q∈Q_{ij}}log q≪_u T² and |Q_{ij}|≪_u T², using the nonzero numerator product of u^d−1 for d≤T. Here T=Z/D0≈log X.

Fix an integer B_* sufficiently large, say B_*=20. For q∈Q_{ij} with Z<q≤x_1^{B_*}, add to B_q the forbidden residue from

  b_{ij}+c_{ij}(n0+Lr) ≠0 mod q

when c_{ij}≠0 (automatic otherwise). For large X, q>|c_{ij}| and q>|k_{ij}|, L is invertible mod q, so this is one residue modulo q; as before omit a nonreduced forbidden class, since all these q≪N/2. The maximum b_q increases by at most the fixed number J of directions. New moduli are still distinct primes, now possibly as large as x_1^{B_*}.

Their total added weight is O(1): for q≤T³ use Mertens over Z<q≤T³ and log T∼log Z, and for q>T³ use 1/q≤(log q)/(T³ log(T³)) and the logarithmic inventory bound. The finitely many directions only multiply the constant.

For q∈Q_{ij} with q>x_1^{B_*}, apply the same forbidden residue directly at the end: it removes at most N/q+1 ≤N/x_1^{B_*}+1 integers in r≤N. There are O(x_1²) such q across the menu, so these late losses are O(N x_1^(2−B_*)+x_1²). They are negligible compared to either surviving count established below. These very large moduli need not be put into the prime distribution theorem.

Upon imposing all these extra constraints, freeze small-coordinate valuations: since b+c n=k+c Lr, for fixed q≤Z dividing k, L is divisible by q^{v_q(k)+1} when X is large; if q∤k, the expression is a unit at q. For any new p of target order ord_p(u)≤T, every q|d_{p,i} appears in Q_{ij}. Hence gcd(d_{p,i},b+c n)| |k|. The relation v_i≡a_i^n mod p gives d_{p,i}≤|k| ord_p(u)≤D0 T=Z, contradicting the already frozen new-prime base-rank cutoff. This proves the stronger target-direction condition.

## 4. Actual prime-offset count by Bombieri–Vinogradov and truncated inclusion-exclusion

Write w_q=b_q/(q−1) for the now combined reduced residue sets, λ=∑ w_q and D=∏(1−w_q). We have max w_q=o(1), max b_q=O(x_2²+J), all selected q≤max(Y,x_1^{B_*})=x_1^{O(1)}, and λ≤λ_H+O(1). For large X, w_q≤1/4 so D≥exp(−2λ). Thus in Regime I

  D ≥ exp(−C_1 x_2/x_3) = (log X)^(−o(1)),

and in Regime II choose κ sufficiently small that 2C_M κ/ζ<η/4, obtaining D≥x_2^(−η/2) for sufficiently large X (the fixed O(1) from direction weights is absorbed).

For a finite subset I of distinct selected primes, the intersection of its forbidden events is precisely ∏_{q∈I} b_q reduced residue classes modulo m_I=∏_{q∈I}q, by CRT. Put P_N=π(N)−π(N/2). Its actual count on the prime interval (N/2,N] equals

  P_N ∏_{q∈I} w_q + error bounded by
    2(∏_{q∈I} b_q) max_{y≤N} max_{(a,m_I)=1}|π(y;m_I,a)−π(y)/φ(m_I)|.

Take even R=2 ceil(10(λ+x_3+1)). Bonferroni truncations at R and R−1 bracket the desired count. For independent weights w_q the same truncations bracket D, with difference e_R(w)≤λ^R/R!≤exp(−R)≤D exp(−20 x_3)=D x_2^(−20). This gives a negligible relative main-term truncation error, even though D may tend to zero.

The interval-error sum is controlled by the classical [Bombieri–Vinogradov theorem in prime-count form](https://doi.org/10.1017/S144678871800023X), e.g. equation (2.1) there, with π(y)/φ(m) main term: for every fixed A>0 there exists B>0 such that the sum of the displayed maximum over m≤sqrt(N)/(log N)^B is ≪_A N/(log N)^A.

Here R=O(x_2/x_3) in Regime I, and O(x_3) in Regime II. Since q≤x_1^{O(1)},

  log m_I=O(R x_2)=o(log N)   for |I|≤R.

In particular every such modulus is at most N^(1/4) eventually, within the BV range. Crucially different subsets I give different squarefree m_I, so the BV sum is not multiplied by the total number of subsets. Its only extra weight is

  max_{|I|≤R} ∏ b_q ≤ (C x_2²+C')^R,

whose logarithm is O(R x_3)=O(x_2) in both regimes. Thus it is at most a fixed power of log X, also a fixed power of log N because log N is comparable with log X. Apply BV with sufficiently large fixed A to make this weighted error o(D N/log N) in either regime. This remains valid with the direction constraints because their moduli were restricted to a fixed power of log X and added only O(1) to λ.

Consequently the count of prime offsets avoiding all independent forbidden residues is (1+o(1))D P_N. In Regime I this is at least a constant times N exp(−C_1x_2/x_3)/log N, and in Regime II at least a constant times N/[(log N)x_2^(η/2)]. The late huge-q direction losses from §3 are o(D P_N), as are the exclusions p=r from the earlier theorem (O(L/log N), since L≤X^ε and N≥X^{1−ε}(1+o(1))). For each fixed A>0, primitive residue branch exceptions are O(N/(log N)^(2A+1)), also o(D P_N) in both regimes. The exact Fermat-quotient and primitive-branch arguments are unaffected by this change of counting method. We have proved the stated all-prime height, rank and global reduction properties with actual prime offsets.

## 5. Retaining an ordinary high-prime cutoff at the reduced density

When u_i≠±1, the uniform ordinary-contact rank tails and thin support estimates from the preceding Chebotarev–Selberg note apply unchanged: for p>Y, p∤L, the ordinary square period for r is p D_p with D_p=ord_p(a_i^L) a multiple of ord_p(u_i), and the supported prime count up to K is ≪K/(log K loglog X). All p≤N^(1/4) already removed or newly counted by Brun–Titchmarsh cost at most

  ≪ (N/log N) loglog(3Y)/(sqrt Y log Y) = o(D N/log N),

in either regime, since D≥exp(−O(x_2/x_3)) and sqrt Y contains exp(x_2/2). For p>N^(1/4), the first term N/(pD_p) in the integer class count sums to O(N^(7/8)/log N)=o(D N/log N). The +1 charge per possible family contact is bounded by the supported-prime count, summed over the fixed menu.

In Regime I choose K=N exp(−C' x_2/x_3) with fixed C'>C_1; then log K∼log N and the +1 charge is o(D N/log N), even without the support saving. Increasing C in the final lower count if necessary absorbs fixed factors.

In Regime II take K=N x_2^(1−η). The support bound gives charge ≪N/[(log N)x_2^η]=o(D N/log N), since D≥x_2^(−η/2). Thus an actual positive number of prime offsets at the stated reduced density avoid every ordinary square below K, in addition to all earlier constraints. Nonordinary p>Y and ordinary p>K remain uncontrolled.

The estimates are entirely unconditional, using the previously established unconditional small-compositum support sieve and the classical BV theorem. They do not assert infinitely many wholly squarefree fixed shifts, and they do not replace the earlier positive fixed-relative-density theorem when such density is needed.
