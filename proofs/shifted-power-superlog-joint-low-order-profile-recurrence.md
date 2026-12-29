# Simultaneous fixed-shift low-order profile recurrence beyond logarithmic order

AI-assisted partial theorem, 29 December 2026. Independently checked by a separate proof-checking agent. No claim to settle Erdős #1102.

Let `(a_i,b_i)`, 1 ≤ i ≤ k, be a fixed finite list with a_i≥2 integers, b_i nonzero integers, and a_i, |b_i| multiplicatively independent (no nontrivial relation a_i^u |b_i|^v=1 for u,v integers). Fix m0≥0 with every a_i^{m0}−b_i≠0, and an optional fixed progression modulus M≥1. For q∤a_i b_i, write d_i(q)=ord_q(a_i). Then there are constants c,C,R0>0 depending only on these fixed data such that for X sufficiently large, R0≤R≤c(log X)^{4/3}, at least X exp(−C R^{3/4}) integers 1≤m≤X, m≡m0 mod M, simultaneously satisfy

v_q(a_i^m−b_i)=v_q(a_i^{m0}−b_i) for every i and every prime q∤a_i b_i with d_i(q)≤R,

except that if a_i^m−b_i=0, discard that m (there are at most k and independence actually prevents equality). This screens every ordinary or Wieferich repeated contact in the stated order range, with no assumptions about W primes. In particular, for a=4,b=−3, reference m0=0 has 4^0+3=4, and every odd prime of order≤R is absent from at least this many actual rows. For m0=1,2,3,4,5, reference values 7,19,67,259=7·37,1027=13·79 are squarefree; thus in every fixed residue modulo 6 we get that many actual rows with no repeated odd prime of order≤R. Since ord_q(4)≤q−1, it includes the direct small-prime range q≤R+1; much larger primes of low order are also screened. No assertion for any larger-order singleton.

## 1. Joint contact bank has O(R^{3/2}) logarithmic mass

For each i, consider primes q∤a_i b_i satisfying d_i(q)≤R and b_i∈⟨a_i mod q⟩. These are exactly possible ordinary contacts (allowing m≥0). Put H=ceil(√R). There are (H+1)^2>R elements a_i^u b_i^v mod q for 0≤u,v≤H, all lying in a group of order d_i(q)≤R. Two coincide, giving a nonzero (u,v) with |u|,|v|≤H and a_i^u b_i^v≡1 mod q. As a_i,|b_i| are independent, the rational number a_i^u b_i^v is not 1; on writing a_i^u b_i^v=A/B in lowest terms (B positive, A signed), the nonzero integer A−B has log |A−B|≤C_i H. Every q in the bank divides one such A−B. Therefore the logarithm of the product of distinct bank primes is at most the sum of log |A−B| over O(H²) nonzero vectors, O_i(R^{3/2}). Across the finite list this gives the same bound with a fixed C. Count incidence by pairs (i,q), if needed; the fixed number of pairs per q does not change the order.

## 2. Pin small prime powers and exceptionally congested directions

Take B=R^{3/4}, rounding down immaterial for R large; B²>R. For each prime r≤B, pin m≡m0 mod r^{floor(log R/log r)}. Incorporate M; for every reference prime q∤a_i b_i dividing a_i^{m0}−b_i with finite depth e≥1, also pin m≡m0 mod ord_{q^{e+1}}(a_i). These extra moduli are fixed, and for R sufficiently large already divide the product of small prime powers except for a fixed factor M. Their exact-deep equality follows since a_i^{m}≡a_i^{m0} mod q^{e+1}, for all m in the progression. Any q in the contact bank with d_i(q) all-small has its tame phase determined, so either no contact or exactly the reference depth by this pinning. Note the log of the product of small-prime powers is O(B): first powers contribute θ(B)≪B, higher powers contribute ≤π(√R)log R≪√R log R=o(B).

Otherwise d_i(q)=r e with a unique prime B<r≤R, exponent one and e B-smooth (indeed e≤R/r<B). If the pinned tame phase modulo e allows any contact, q divides a_i^m−b_i exactly when m modulo r is a single prescribed residue (because m modulo d_i(q) is unique). For each such r, gather the union U_r of all these forbidden residues across all (i,q). Write u_r=|U_r|. Each incidence counted for such r has q−1≥d_i(q)≥r>B, so log q≥log B. Section 1 gives K:=Σ_r u_r ≤ C R^{3/2}/log B = O(R^{3/2}/log R). We call r bad if u_r>r/2 and otherwise good. Pin m≡m0 mod every bad r. Then d=r e for all bank contacts under a bad r is entirely fixed at m0, so all such q have exactly the reference profile (in fact none for R large enough, since reference primes have fixed d). Bad pinning costs log ∏ r ≤ (#bad)log R ≤ (2K/B)log R=O(R^{3/4}). The fixed M and reference-depth moduli do not introduce good r once R large; all prime factors of these fixed moduli are ≤B. Let N be lcm of all pinned moduli; log N ≤C_1 R^{3/4}. Thus m=m0+Nt and all pinned profiles are exactly the reference. For an unpinned good r, r∤N and avoiding U_r in m is equivalent to avoiding u_r residue classes modulo r for t. It suffices to do so, including for all W contacts (we are excluding ordinary contacts, not just their lifts). The total density parameter μ=Σ_good u_r/r ≤ K/B = O(R^{3/4}/log R), every δ_r=u_r/r≤1/2.

## 3. Truncated inclusion-exclusion counts actual rows without full lcm

Restrict m to [1,X], so t runs through an interval of Y integers, Y≥X/N−1. For each good r let E_r(t) be its forbidden event. For any r-set S, CRT gives |∩_{r∈S}E_r| = Y∏_{r∈S}δ_r + O(∏_{r∈S}u_r), with absolute rounding error at most the latter. Set V=∏(1−δ_r)≥exp(−2μ), elementary symmetric sums e_j in the δ_r. For an odd integer J≥10μ+10 chosen as the first such odd integer, pointwise Bonferroni gives a lower bound for survivors by Σ_{j=0}^J (−1)^j Σ_{|S|=j}|∩E_r|. The corresponding main term divided by Y differs from V by at most e_{J+1} (even/odd Bonferroni bounds for independent hypothetical Bernoulli events), and e_{J+1}≤μ^{J+1}/(J+1)!≤(eμ/(J+1))^{J+1}≤V/2. This also holds if J exceeds the number of nonzero events, in which case the expansion is exact. Total absolute error is at most Σ_{j≤J} Σ_{|S|=j}∏u_r ≤(1+K)^{J+1} ≤exp(C_2 R^{3/4}), since J=O(1+R^{3/4}/log R). (If K=0, no sieve is needed.) Thus survivor count ≥Y exp(−2μ)/2−exp(C_2 R^{3/4}). Choose c small enough that R≤c(log X)^{4/3} implies max(C_1+2C_3,C_2) R^{3/4}≤(1/4)log X for a fixed C_3 bounding μ. For X large, Y≥X/(2N), main term ≥X exp(−C_4 R^{3/4})/4, and error ≤X^{1/4} is negligible regardless of R in range. Absorb constants and finite discarded rows by increasing C.

Every surviving row has no contact under a good r, and precisely the reference valuations under all other d_i(q)≤R. Primes outside the joint bank cannot contact. This completes proof. For a shift whose reference is not squarefree, merely preserves its low-order profile; the theorem never asserts fixed-shift squarefree infinitude. Finite exceptional primes dividing a_i b_i can be handled separately by fixed congruences when relevant; they are excluded from the statement.

The key new step versus full lcm pinning is the O(R^{3/2}) logarithmic joint bank from two-dimensional pigeonholing, adaptive bad-prime pinning, and short Bonferroni at density mass μ=O(R^{3/4}/log R), permitting the superlogarithmic order limit. This is distinct from the previous plus3 cubic graph proof that forces noncube companions at ordinary-low-rank-screened rows and uses a full lcm. It is a genuine actual-row result for all low-order contact depths, not a complete squarefree claim.
## 4. Sharper reference-ratio sieve: a logarithmic improvement

In fact the theorem holds with the stronger uniform bounds

    R ≤ c (log X)^{4/3}(log log X)^{2/3},
    number of retained rows ≥ X exp(−C R^{3/4}/(log R)^{3/2}).

Keep the joint-bank bound in §1, but take B=√R instead of R^{3/4}. Since a large prime factor r is strictly greater than B, a d≤R still has at most one such prime, to depth one. Pin all small prime-power coordinates to m0, including the fixed M and reference-depth moduli as before. Now log N ≪ √R by the Chebyshev prime-count bound π(B) log R ≪ B. No congested large prime need be pinned, as follows.

For every compatible q whose d_i(q)=rk has large parent r, if it contacts any m in the small-coordinate pinned domain then m−m0 is divisible by k. The equation a_i^m=b_i modulo q implies

    (b_i/a_i^{m0})^r = a_i^{r(m−m0)} = 1 modulo q,

because rk divides r(m−m0). The fixed rational number b_i/a_i^{m0} is not ±1, by multiplicative independence. Thus q divides the nonzero numerator of its r-th power minus 1, with logarithmic height O_i(r). Also q≥r+1. The number of such compatible q with this parent, summed over the fixed list, is O(r/log r). Consequently its union of forbidden residues satisfies u_r/r≪1/log r<1/2 uniformly for r>B and sufficiently large R. All these primes can be treated as good in §3 without any bad pinning. Reference primes themselves have bounded fixed d and hence no large parent for large R.

The old overall count K=Σu_r≪R^{3/2}/log R remains valid from §1. Split the mass μ=Σu_r/r at T=R^{3/4}√log R. For B<r≤T, the per-parent bound and Chebyshev prime counting give Σu_r/r ≪ π(T)/log B ≪ T/(log R)^2. For r>T use Σu_r/r≤K/T. Hence

    μ ≪ R^{3/4}/(log R)^{3/2}.

Take the same odd Bonferroni cutoff J=O(1+μ) as in §3; its rounding error is bounded by exp(O((1+μ)log R))=exp(O(R^{3/4}/√log R)). The progression cost √R and the sieve-density loss 2μ are both O(R^{3/4}/(log R)^{3/2}), so the main term is at least X exp(−C R^{3/4}/(log R)^{3/2}). Choosing c sufficiently small in the strengthened range makes the error negligible compared with the retained main term, exactly as in §3, since the monotone function R^{3/4}/√log R is O(c^{3/4} log X) at the upper endpoint. This establishes the claimed improvement. In particular one obtains X^{1−o(1)} simultaneous exact-profile rows uniformly throughout the strengthened range (even at its upper endpoint, the main-term density loss is exp(−O(log X/log log X))), with contact-prime heights unrestricted. The cutoff is on multiplicative order, not on p; the high-order square owners remain uncontrolled.


## 5. Simultaneous ordinary-square height and reference-order screening

For every fixed 0<ε<1, the conclusion of §4 can be strengthened, with c allowed to depend on ε, to require the following in the same retained m. For every i and every ordinary prime q∤a_i b_i (meaning ord_{q²}(a_i)=q ord_q(a_i)), outside the finite primes q dividing the reference a_i^{m0}−b_i,

    q² ∤ a_i^m−b_i whenever q≤X^{1−ε}
    or ord_q(b_i/a_i^{m0})≤X^{(1−ε)/2}.

Thus the full low-order smoothness screen covers even Wieferich primes, while this additional ordinary screen includes arbitrary orders for q below X^{1−ε}, and reference-ratio orders up to X^{(1−ε)/2} at unrestricted prime height. It remains possible for a much larger ordinary singleton, or a high-order Wieferich singleton, to own a row. Neither fixed-shift squarefree infinitude nor a density-one statement is claimed.

Use the small-pinned modulus N and good-prime cylinder domain of §4. As before B=√R, all fixed reference and progression moduli have only small prime factors. We may take R→∞; for fixed R below a sufficiently large threshold, use a pin cutoff B'≥B fixed sufficiently large instead, by applying the theorem at a fixed larger R' and thereby obtaining a subset with the requested smaller low-order screen. We will choose that threshold below.

For q≤B the small-coordinate profile already preserves exact valuations (d_i(q)≤q−1≤R). Outside the reference primes none contact at all. For q>B, q∤N. Suppose a square hit is possible on the parameter t of m=m0+Nt. Write d=ord_q(a_i), e=ord_q(b_i/a_i^{m0}), s=d/gcd(d,N). At an ordinary q full period of a_i is qd; the parameter square-contact class is a single residue modulo v=qd/gcd(qd,N)=q s. Tame compatibility implies b_i/a_i^{m0} lies in ⟨a_i^N⟩ modulo q and hence e|s. In particular q e≤v≤q². If there is no such square class, ignore q. If q is a reference prime, already fixed exactly by N; for R large these q all ≤B.

Write P=∏_r(1−δ_r), δ_r=u_r/r, for the §4 large-prime avoidances. Let C(v)=∏_{r|v}(1−δ_r)^{-1}, product only over the good sieve primes r. Since each r>B, δ_r≪1/log r and ≤1/2, we have

    log C(v) ≤ (C_0/log B)·(log v/log B),
    C(v) ≤ v^η, η=C_0/(log B)^2.

For the square-hit AP t=t0+v j, ignore every sieve restriction at primes r|v for an upper bound. At each other r the AP substitution is a bijection on residues modulo r, so exactly the same forbidden density and count of residues applies. Use even-order Bonferroni for this AP with the same cutoff O(μ+1) (make the constant large enough that main tail ≤P/10), main product P_v=P C(v), and interval length Y/v+O(1), where Y is the full t interval length. The uniform upper bound for hits surviving all good restrictions is therefore

    ≤ (11/10)(Y/v) P C(v) + O(E),
    E=exp(O(R^{3/4}/√log R)),

and works also when v>Y. For the full interval odd-order gives ≥(9/10)Y P−O(E); take cutoff for both with the stated tail. This is ordinary finite CRT inclusion-exclusion as in §3, not an assumption of independence of the actual row events.

The weighted symbolic coverage, summed over every potential ordinary q>B, all i, is bounded by

    Σ C(v)/v ≤ Σ_i Σ_{q>B} q^{2η}/(q ord_q(b_i/a_i^{m0})) = o(1) as R→∞.

Here is an elementary uniform tail estimate. Put b'=b_i/a_i^{m0}, fixed rational nonzero, |b'|≠1. On a height dyad Z<q≤2Z, the primes with e=ord_q(b')≤Z^{1/3} divide the product of nonzero numerators (b'^j−1), 1≤j≤Z^{1/3}, whose logarithmic height is O(Z^{2/3}). There are at most O(Z^{2/3}/log Z) such prime q. Their contribution is O(Z^{−1/3+2η}/log Z), even ignoring e. For all others e>Z^{1/3}, the Chebyshev prime-count bound gives the same estimate. For η≤1/12 this is summable over dyads uniformly, and tends to zero with B. This includes primes of unrestricted height without a first-hit assumption; the actual row count still needs rounding control. For sufficiently large fixed threshold R the bound is <1/4, say.

We only explicitly remove eligible primes q≤X^{1−ε} or e≤S=X^{(1−ε)/2}. The former have count ≤X^{1−ε}, and the latter divide the product of nonzero numerators b'^j−1 for 1≤j≤S; logarithmic height O(S²), giving count O(S²)=O(X^{1−ε}) even without height restriction. There are finitely many i, and none of the excluded primes divides the denominator. Thus the total rounding for all ordinary hit APs is O(X^{1−ε} E). For the strengthened §4 order range choose c sufficiently small in terms of ε that log E≤(ε/4)log X, and note Y P≥X exp(−O(R^{3/4}/(log R)^{3/2}))=X^{1−o(1)} uniformly. The rounding is o(Y P), and weighted main upper <(11/40)Y P. A positive fixed fraction of the full good-sieve main term survives every eligible ordinary square. Absorb that fraction into the constant of §4. This proves the additional screen. If R stays bounded below the fixed threshold, apply at that threshold (constant density loss and error) and absorb into C.

For a_i=4,b_i=−3 and m0=0, q∤6 always in actual m≥1, and the reference profile has no odd prime factors. In the rows thus retained every actual prime has ord_q4>R, and every repeated ordinary prime must satisfy both q>X^{1−ε} and ord_q(−3)>X^{(1−ε)/2}. For other reference classes the finite low-order exact depths are fixed as before; the target ratio is now −3/4^{m0}.