# Full-direction prime projection and forced progression-rank screens

AI-assisted partial results, 28 December 2026. Actual fixed rational targets throughout. These strengthen earlier tame-semismooth projection but leave unrestricted large rough direction owners, so do not prove squarefree infinitude.

## 1. Forced low target-order exclusion at improved progression cost

Fix g,b∈Q× with g>1, b≠±1, and let W_m be the nonzero numerator of b^m−1 (using fixed coprime integer numerator/denominator before reducing gives same bound). Choose C_b such that |W_m|≤exp(C_b m) for all m≥1. Consider a genuine squarefree anchor for shifted powers, so at every tested q with ord_q(b)=1 the actual anchor is not divisible by q². Freeze these finitely many q by a fixed multiplier U_0 divisible by ord_{q²}(g).

For K≥2 choose
 U=U_0 ∏_{p≤K} p^{ceil((C_b K+1)/log p)}.
Then log U=O_b(K π(K)+Σ_{p≤K}log p)=O_b(K²/log K) (plus fixed U_0). For G=g^U, no actual tame contact G^u=b mod q is possible with 2≤m=ord_q b≤K. Indeed m|ord_q(G)=ord_q(g)/gcd(ord_q(g),U). Pick p|m; then v_p(ord_q g)≥v_p(U)+v_p(m). Consequently q−1 is divisible by p^{v_p(U)+v_p(m)}>exp(C_b K), while q|W_m and |W_m|≤exp(C_b K), contradiction. The m=1 primes are absent as square owners by U_0. This screens all low directions, rough or smooth, ordinary or native, reduced or not. It is independent of q height, actual phase and u.

The earlier freeze used lcm of actual full base periods for all low-direction primes and log U≪K². This forced-valuation construction improves to K²/log K and also keeps prime support of U confined to p≤K plus a fixed set. If absolute exponent horizon requires U=X^{o(1)}, can take K=o(sqrt(log X loglog X)). If only an infinite sequence of actual sampled exponents is required, the sampling horizon X can be independent of U; even enormous U causes no logical problem.

## 2. Ordinary-square screen via forced quotient (including reduced phase)

Let G=g^U for arbitrary positive integer U (may grow), fixed b≠±1. For actual odd square contact G^u=b mod q², let H=gcd(U,q−1), k=(q−1)/H, m=ord_q b. Since U k is a multiple of q−1, b^k=1 modq, so m|k and q|W_m. This holds regardless of gcd(ord_q G,u), in particular reduced phase gcd=1.

Restrict q≥Q0≥3 and k≤K. For ordinary G at q, full square-contact class period q ord_q(G)≥q m, so hits ≤X/(q m)+1 among u≤X. For each k≤K,m|k, #candidate q≥Q0 dividing W_m≪_b m/log Q0. Sum weighted by 1/m and use Στ(k)≪K log(2K), Σσ(k)≪K², giving
  E_ord ≤ C_b[X K log(2K)/(Q0 log Q0)+K²/log Q0].
This counts actual exponent-prime pairs (overcounting acceptable). It is uniform over g,U, no smoothness assumption on m,k, and works for reduced phases too. For example Q0=X^(1/2+ε), K=X^(1/2−ε) gives o(X/log X) pairs, hence density-one prime u∈[X/2,X] also avoid all such square owners. If U is divisible by many small prime powers, this controls primes for which a sufficiently large part of q−1 has already been forced into U. For q>K_0 and U supported on primes≤K_0 plus fixed exceptions, original base ordinary status persists in G; otherwise state as ordinary G. Native G period is only ord_q(G), so no comparable main-term saving is asserted.

## 3. Prime multiplier projection: use the full normalized target order in BT

Setup: fixed squarefree anchor A=a^{n0}+c with n0≥2, g=a^L, b=−c/a^{n0}≠±1; choose U by §1. Let X→∞ be sampling horizon for u (not absolute t=Uu). Put Λ=log X. Fix positive f=f(X)→∞ with f=o(Λ), and K=floor(Λ/f). Let S be any nonempty fixed auxiliary prime set, or moving S with s=|S|=o(log f) and Σ_{p∈S}log p=o(Λ). Write each tame direction m=ord_q b=m_S k, k coprime to S. We show that on a selected prime multiplier family, the rough cutoff K can be of order log X/f, rather than the prior sqrt(log X)/f.

Choose B=Λ/(s f^(1/(2s))) and V_p=ceil(B/log p) (≥1). Pick valuation tuple v_p uniformly from integers [V_p,2V_p]. A_v=∏p^{v_p}, so log A_v≤2sB+2Σlog p=o(Λ). Put u=A_v r, r prime in [R/2,R], R=floor(X/A_v)=X^{1−o(1)}. Then r exceeds all auxiliary primes and K for large X, and exact v_p(u)=v_p holds.

For any compatible tame contact q, d′=ord_q(G), phase u≡u_q mod d′, m=d′/gcd(d′,u_q). If support W⊂S of m_S is nonempty, j_p=v_p(m_S)>0 fixes required v_p(u)=v_p(d′)−j_p. Thus q matches exactly one subtuple of valuations in W. On a matched tuple, the congruence in r fixes one class modulo d′/gcd(d′,A_v). This modulus is divisible by the FULL m=m_S k: for p∈W its exponent equals j_p, for p∉S dividing k no A_v cancellation occurs. Hence any surviving contact requires r in a single class modulo full m, not merely m_S. For m_S≤R^(1−2ε), fixed ε∈(0,1/4), we have m≤R^(1−ε) (K polylog), and any actual prime r in the range is coprime to m. Brun–Titchmarsh bounds the relative prime row loss by O(1/(ε φ(m))) per matched q.

Define β(v)=sum 1/φ(m) over compatible q with 2≤m_S≤X, k≤K, and all assigned valuations on W matched. Finite inventory avoids convergence issues. For fixed m_S,j_p,k, q divides W_{m_S k}, so log inventory O_b(m_S k); any q with an assigned subtuple in the boxes has log q≥Σ_{p∈W}(V_p+j_p)log p≥|W| B+Σ j_p log p. Thus averaging β over valuation tuples multiplies by at most ∏_{p∈W}1/V_p≤∏log p/B. The factor m_S/φ(m_S)≤2^|W|, and
  Σ_{k≤K} k/φ(k) ≪ K,
since k/φ(k)=Σ_{d|k} μ²(d)/φ(d) and Σ μ²(d)/(d φ(d)) converges. **This is the new linear rough-cost factor**, replacing the earlier K² incurred by discarding k from the projected prime modulus.

For |W|=1, the harmonic sum gives contribution O_b(K/B·log(1+Λ/B)) per support, because Σ_{j≥1,j log p≤Λ} 1/(B+j log p)≤log(1+Λ/B)/log p. Total O_b(K s/B·log(1+Λ/B)) = O_b(s² f^(−1+1/(2s)) log(1+s f^(1/(2s))))=o(1) under s=o(log f), or fixed s.

For support size w≥2, the weighted simplex estimate (integrating disjoint boxes [j_p−1,j_p]) gives
 Σ_{j_p≥1, Σ j_p log p≤Λ} 1/(Σ j_p log p)
 ≤ Λ^(w−1)/[(w−1)!(w−1)∏log p].
The averaging product cancels these prime logs, so the support total is bounded by
  C_b K/Λ · Σ_{w=2}^s binom(s,w)(2Λ/B)^w/(w−1)!.
Let x=2Λ/B=2s f^(1/(2s)). The highest-degree summand x^s/(s−1)! is at most s(2e)^s sqrt f. The ratio of summand at w=s−j to the highest is ≤(s²/x)^j/j!, using binom(s,j)≤s^j/j! and factorial ratio ≤s^j. Total is at most the highest times exp(s²/x)=exp(o(s)) when s=o(log f), and bounded factor for fixed s. Multiplication by K/Λ≤1/f gives o(1). Hence some valuation tuple has β=o(1).

The m_S=1 case has m=k≤K removed by §1 (m=1 square owners frozen; ordinary m=1 contacts may persist but are not square owners). For every fixed ε, union of all low-component m_S≤R^(1−2ε), k≤K actual tested square contacts costs relative O(β/ε)=o(1) among the prime multipliers. This is an **all-height** result: both q and full square period can be arbitrary, using the necessary tame full-direction projection only. For slowly decreasing ε→0 with β/ε→0 and K<R^ε, the cutoff is R^(1−o(1)).

## 4. High S-component height closure remains

If m_S>D=R^(1−2ε) and q≤R^h0, then m_S|q−1 and the number of possible S-smooth m_S≤R^h0 is ≤(1+log(R^h0)/log2)^s=R^{o(1)}. For each m_S, #q≤R^h0 in residue 1 mod m_S is ≤R^h0/D+1. Any actual square-contact class in r has period at least D/A_v, giving ≤R^(2ε+o(1)) hits. Thus full bank covers ≤(R^(h0−1+4ε)+R^(2ε))R^{o(1)} rows, negligible for h0<2−4ε. If G ordinary at q, full period ≥q D≥D², hence private for ε<1/4 and large R; then h0<2−2ε suffices. This uses actual G ordinary status; since U support≤K plus fixed U_0 factors and A_v prime support S (all smaller than R), large q outside these supports inherit ordinary g. No magnitude constraint U=X^{o(1)} is necessary for this order fact.

Thus diagonalizing ε→0 slowly, a density-one subset of actual prime multipliers rejects every tame-semismooth square owner with rough component k≤K~log X/f through q≤R^(2−o(1)) and every such low-S-component owner at ALL heights. This is stronger than the prior K~sqrt(log X)/f result. The absolute exponent n=n0+L U A_v r can be much larger than X if U huge; we make no absolute height density claim in that regime. If an absolute exponent window is important, choose K=o(sqrt(log X loglog X)) to ensure U=X^{o(1)} by §1, still improving the previous rough cutoff. The older matched-status classification's q=r exception may not be negligible when U is huge (because its fixed-divisor height grows), so that extra classification is NOT claimed here.

## 5. Scope

For a even (especially base2), genuine squarefree anchor at n0≥2 excludes square factors supported on a,c and 2 as usual. For a odd and tested odd q, choose U_0 also divisible by the base order mod4 when the base is a unit there, preserving the squarefree anchor at 2. Thus one can explicitly freeze the prime2 without relying on auxiliary S. The residual actual eventual-bad square owner can have arbitrary rough component k>K, or high/high S-smooth component and q beyond the polynomial-height screen. Reduced phases in that residual are not excluded. This result does not imply squarefree infinitude, and no claim about absolute density with huge U is made.

## 6. Main absolute-window corollary (emphasize over huge-U variant)

For a meaningful comparison to the earlier absolute exponent-horizon theorem, choose a slowly growing F(X)→∞ and K=floor(sqrt(Λ logΛ)/F(X)), Λ=log X, with e.g. F=o((logΛ)^2), and set f=Λ/K in §3. Then f≈sqrt(Λ/logΛ)F, log f∼(1/2)logΛ (for the stated slow F). Hence the support condition s=o(log f) admits **all s=o(loglog X)**, as long as Σlog p=o(log X). At the same time §1 gives log U≪K²/log K=O(Λ/F²)=o(Λ), so U=X^{o(1)}. Also A_v=X^{o(1)}. The actual exponent bound is n≤n0+L U X=X^{1+o(1)}; writing T=U X, one has log T∼log X, R=T^{1−o(1)}, prime row count T^{1−o(1)}/log T and K of order sqrt(log T loglog T)/F. The old near-half-log rough cutoff K≈sqrt(log T)/f_old required s=o(log f_old), whereas this new larger cutoff still supports s=o(loglog T). In particular broad S consisting of all primes≤Y with π(Y)=o(loglog T) remains admissible. This is the substantive rough-cutoff improvement, not merely increasing the absolute progression size. The huge-U variant is mathematically valid but much less informative relative to absolute n, since one could otherwise trivially freeze primes through any prescribed polynomial in the sampling horizon X by a huge progression multiplier.

## 7. Additional ordinary owner restrictions on the same prime sample

After freezing m≤K→∞ and choosing A_v, set G′=g^{U A_v}, so prime r is now the exponent on G′. The following elementary ordinary-tail observation is uniform over G′ (possible overlap with prior ordinary phase sieves). For fixed ε>0, all ordinary G′ square owners q≤R^(1−ε) are negligible among prime r∈[R/2,R], irrespective of roughness or gcd phase. Fix δ∈(0,ε). For full period D=q d′≤R^(1−δ), any actual prime r in this range is reduced modulo D, so Brun–Titchmarsh costs relative O(1/(δφ(D)))≤O(1/[δ(q−1)φ(m)]), since m|d′ and φ is monotone under divisibility. Here m≥c_b log q and φ(m)≫sqrt m, so summing over q>K yields the convergent prime tail Σ 1/(q sqrt(log q))=o(1). For periods D>R^(1−δ), at most R^δ+1 hits per q, and at most R^(1−ε) candidate q in the height range, hence o(R/log R) hits. This proves the restriction.

For the remaining ordinary primes q>Q0=R^(1−ε) with ε<1/2, apply §2 to original base g with progression multiplier U A_v (so G′=g^{U A_v}), sampling r as u≤R. Choose K′=sqrt R/F′(R), F′→∞ (or K′=R^(1/2−ε) with fixed ε). Then both terms in the bound are o(R/log R): main term O(R K′ log(2K′)/(Q0 log Q0)) and error O(K′²/log Q0). Consequently, on a common density-one subset of selected prime rows, every surviving ordinary square owner must have q>R^(1−ε) and (q−1)/gcd(U A_v,q−1)>sqrt R/F′(R), as well as escaping the full-direction semismooth sieve. This supplies an additional necessary reduced-phase restriction independent of m smoothness. Native/common-Wieferich primes are not screened by this ordinary period argument, and no contradiction to eventual nonsquarefreeness follows.
