# Degree-uniform abc produces actual ordinary native sources in large programmed banks

31 December 2026. This is a new consequence of the named, independently kernel-checked Alpöge–Anonymous–Claude relative abc result. It gives near-total ordinary native log mass in growing programmed banks, with no bounded repeated coindex, singleton, or super-Wieferich hypothesis, and forces actual ordinary prime ranks escaping every outgoing normalized coindex up to any fixed δ loglog q with δ<1/2. It does not resolve the covering obstruction by larger arbitrary Wieferich owners.

## 1. Exact external input and interpretation

Use the slope-one component of AbcInequalityRelative.AllDegrees in the published statement at https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/statements/AbcInequalityRelative.lean (file blob a0be418f0c5a4acb539d227a5e9dad3fd84cb7d4). The actual proof wrapper is https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/02-sharp-mordell-faltings-bmy/src/Statements/AbcInequalityRelativeProvedB.lean (file blob 0a9737abed12ecf7bd425c599e2a0526c5ccffab), whose theoremProved derives precisely AllDegrees from the internal explicit slope theorems. Andrew V. Sutherland's independent verification report dated 16 Dec 2026, https://math.mit.edu/~drew/alpoge-anon-claude/, explicitly lists this target as passed, including eight per-target export/comparison/kernel checks, whole-project closure replays, and dependence only on the three standard Lean axioms. We inspected the statement and wrapper, not independently reran the external Lean project.

The slope-one inequality asserts for EVERY number field F and x∈F, x≠0,1, and every fixed natural t,
  h_abs(x) ≤ (1+1/(t+1)) rad_abs(x) + B_t (log |disc F|)/[F:Q] + C_t (1+log[F:Q])^E_t,
where B_t=E_t=2^(2^13(t+2)), C_t=2^(2^(2^16(t+2))). In the formal statement, h_abs is Mathlib Height.logHeight₁ divided by [F:Q], i.e. relative logarithmic height normalized to absolute height. The normalized radical sums log norm of each finite prime ideal at which x or x−1 has nonzero additive valuation (multiplicative valuation different from 1), then divides by [F:Q]. All constants depend on t only, importantly not on field degree or discriminant.

## 2. Programmed native banks

Fix dyadic color C=2P, P=2^s, any fixed odd prime p, and an increasing positive integer K_j. For each j let B_j be the squarefree product of the odd primes ≤sqrt(1+C K_j) together with primes ℓ≡1 mod C up to 1+C K_j, omitting p. This is the optimized blocker from the prior elementary notes. Any integer 1+Ck for 1≤k≤K_j has an odd prime factor in B_j or p: for composite candidates take a least prime factor, for prime candidates take itself. The PNT in the fixed progression gives
  log B_j=(2+o(1))K_j.
For the stated applications take K_j=j² (or any fixed positive polynomial power of j greater than one). More generally K_j may grow as p^(α j) for fixed α<1 subject to a precision condition below.

Set D_j=C B_j p^j, d_j=2 B_j p and Y_j=2^(P p^(j−1)). The bank is the true cyclotomic value
  A_j = Phi_(D_j)(2) = Phi_(d_j)(Y_j).
Every prime q|A_j is genuinely native with ord_q(2)=D_j for all sufficiently large j. In fact, a nonnative q dividing D_j has order exactly D_j with its q-power stripped. If q≠p, then q≤1+C K_j=o(p^j) while the stripped order contains p^j, impossible. If q=p, its stripped order C B_j→∞ eventually exceeds p−1. Prime 2 is absent. Therefore every q|A_j is coprime to d_j, splits completely in Q(zeta_(d_j)), and has actual base-2 depth v_q(2^(q−1)−1)=v_q(A_j) by LTE.

## 3. Transfer normalized radical to the ACTUAL native prime factors

Write F_j=Q(zeta_(d_j)), ζ a primitive d_j-th root, and f_j=[F_j:Q]=φ(d_j). Apply the degree-uniform abc inequality to x_j=Y_j/ζ. This is integral (ζ a unit), different from 0,1, and each complex embedding has absolute value exactly Y_j. Thus h_abs(x_j)=log Y_j.

The finite ideal divisors of x_j are exactly those over 2, and their total log norms divided by f_j are at most log2. The finite ideal divisors of x_j−1 are exactly those of Y_j−ζ. The absolute field norm of Y_j−ζ is A_j. Every rational prime q dividing A_j is unramified and splits completely in F_j by the genuine native argument. Exactly one prime ideal above q divides Y_j−ζ: under the f_j distinct residue embeddings of ζ into F_q, its image equals Y_j modulo q exactly once. (The reduction of ζ has order d_j because q∤d_j.) Each such ideal has norm q and local exponent v_q(A_j). Hence the normalized radical of x_j is bounded above by
  log2 + (log rad A_j)/f_j.
The normalized cyclotomic discriminant satisfies log|disc F_j|/f_j ≤ log d_j, from the standard discriminant formula, and log f_j≤log d_j. Thus, putting A_t=1+1/(t+1),
  log rad A_j ≥ f_j [(log Y_j − B_t log d_j − C_t(1+log d_j)^E_t)/A_t − log2].
Also unit-circle roots give log A_j=f_j log Y_j+O(f_j/Y_j).

For polynomial K_j=j², log d_j=O(j²), whereas log Y_j=P p^(j−1)log2 is exponential in j. For each fixed t the additive terms are o(log Y_j), yielding
  log A_j − log rad A_j ≤ (1/(t+2)+o_t(1)) log A_j.
For any factorization with exponents e_q≥2 on its repeated primes, e_q≤2(e_q−1). Consequently the total log mass of repeated factors, with their actual full multiplicity, is at most twice this deficit. The actual ordinary log mass satisfies
  sum_(q|A_j, e_q=1) log q ≥ (1−2/(t+2)−o_t(1)) log A_j.
Taking t arbitrarily large but fixed proves an asymptotic of near-total ordinary log mass:
  sum_(q|A_j, e_q=1) log q = (1−o(1)) log A_j.
No fixed-degree, bounded number of prime factors or moving-parameter uniformity beyond the named AllDegrees inequality is being assumed. In particular each sufficiently late bank has at least one exact depth-one native ordinary prime q. If K_j=p^(αj) and fixed α E_t<1 for some t≥1, the same argument gives positive ordinary log mass (the displayed lower bound for that t), and hence ordinary sources in exponentially growing menus as well. A fixed polynomial K_j of any degree likewise gives near-total ordinary mass.

## 4. Actual outgoing escape and recursive linkage necessity

For every ordinary q supplied above, q≡1 modulo B_j p^j. Every outgoing coindex candidate 1+Cqk with 1≤k≤K_j is divisible by its assigned blocker and strictly larger for sufficiently large j, hence composite. Also q≤A_j≤2^(D_j), since A_j divides 2^(D_j)−1, so
  loglog q ≤ log D_j+O(1) = (2+o(1)) K_j
when K_j/j→∞, such as K_j=j². Thus for EVERY fixed δ<1/2, all such actual ordinary sources escape EVERY outgoing native owner coindex k≤δ loglog q, with no repeated-source assumptions whatsoever. Distinct j give distinct q because their actual native orders have distinct p-components. Their exact source order moreover contains every odd prime ≤sqrt(1+C K_j) (including p via its p-power), and all primes ≡1 mod C up to 1+C K_j. This support includes any prescribed finite collection of old anchors eventually.

If F_s is squarefree and on these infinitely many actual ordinary prime ranks q every possible repeated native owner in 2^(P q)+1 has coindex ≤δ loglog q, their complete rows are squarefree: nonnative prime factors belong to the fixed seed and have unchanged valuation one by LTE for large q, while all native candidates in the menu are composite.

More generally, if every sufficiently large PRIME rank q in the squarefree color is nonsquarefree, each ordinary q in these true banks forces an outgoing actual base-2 Wieferich Q with order Cq. Such Q necessarily satisfies (Q−1)/(Cq)>δ loglog q. In particular the obstruction requires infinitely many true W primes at odd-prime rank q which itself is ordinary, has very rich explicit smooth order support, and avoids the entire coindex corridor. Distinct q force distinct Q. This is an actual recursive structural condition and not an unrestricted W-owner contradiction. The external abc inequality alone does not bound those outgoing coindices, and the factorization may contain a singleton very large repeated owner without violating the near-total ordinary mass bound.


## 5. Optimize outgoing blockers using the mandatory quadratic character

The outgoing color need not equal the color of the programmed source bank. Denote outgoing C=2P, and choose source color C'=2P' to be any power of two at least eight when needed. All the bank, height and ordinary-mass proofs above apply with C' in the index D_j=C' B_j p^j, P' in Y_j, and d_j=2 B_j p unchanged. The source q then satisfies q≡1 mod8. (Only the blocker definition uses the outgoing C.)

An actual native outgoing prime Q=1+Cqk must have ord_Q(2)=Cq, so its Euler criterion is
  (2/Q)=2^((Q−1)/2) mod Q = (2^(Cq/2))^k = (−1)^k.
By the supplementary quadratic law (2/Q)=1 for Q≡±1 mod8 and −1 for Q≡±3 mod8. Thus:
* If C≥8, Q≡1 mod8 and k must be even.
* If C=2 and q≡1 mod8 as programmed, Q≡1+2k mod8 and k must be 0 or 1 modulo 4.
* If C=4, this quadratic restriction permits all k, so keep the original blocker scheme.

We only have to block these permissible k. Keep the small-prime blockers ℓ≤sqrt(1+C K_j) as before and use the following prime blockers up to 1+C K_j: for C≥8, primes 1 mod 2C; for C=2, primes 1 or 3 mod8; for C=4, primes 1 mod4. Omit p as always. Every candidate 1+Cqk for a permissible k≤K_j is then composite, by the same divisibility proof, while impermissible k cannot supply any actual native prime by Euler's criterion. In either C≥8 or C=2 the PNT in these fixed progressions shows
  log B_j=(1+o(1))K_j,
because respectively C/φ(2C)=1, or C·2/φ(8)=1. The small-prime set contributes o(K_j). For C=4 the previous (2+o(1))K_j remains.

Taking K_j=j², the degree-uniform ordinary-mass theorem is unaffected by these smaller blockers or the independent source color. Thus for outgoing colors C≥8 and C=2, the outgoing escape holds for EVERY fixed δ<1 rather than δ<1/2: loglog q≤log D_j+O(1)=(1+o(1))K_j. The same recursive linkage and conditional squarefree conclusions hold with this improved threshold. For C=4 use δ<1/2. No higher-power-residue restriction is inferred from a fixed congruence of Q: beyond the Euler criterion, the relevant Kummer splitting conditions generally are not determined by residue classes modulo a fixed rational integer.
