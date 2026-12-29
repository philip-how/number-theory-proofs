# Factorial valuation restrictions on near-square cofactors via bounded odd Pell orbits

AI-assisted proof note, 29 December 2026. This is an addendum to the near-square cofactor Pell reduction, not a generic square-owner exclusion. The elementary density-one result excludes actual near-square cofactors for any fixed positive squarefree shift outside $O_{c,\delta}(X/\log X)$ rows; a separate final section gives a pointwise conclusion using the independently replayed EffectiveABC theorem. Let F=n!, F=KV² with K squarefree positive, X=KV. Then log K=O(n) and log X=(1/2+o(1))log F. Suppose the Pell reduction yields, for some fixed odd m=2k+1≥3 and positive rational T,
X=K^{-k}P_m(T;K), where
P_m(T;K)=sum_{j=0}^k binom(m,2j) T^{m−2j}(T²+K)^j.
Equivalently P is the rational part of (T+sqrt(T²+K))^m. We prove: for all sufficiently large n no such representation exists if m≠3; and for density-one n it cannot exist for any m in a fixed finite menu of odd m≥3. No assumption on the companion cofactor or R is needed after this orbit identity is known.

## 1. Valuation and size

The polynomial P is odd; write P=sum_{j=0}^k C_j K^j T^{m−2j} with positive integral C_j, C_0=2^{m−1}, C_k=m. Since X integer, at any odd prime ℓ with vℓ(T)<0 the leading term has unique smallest valuation m vℓ(T) (vℓ(K)≥0), which is incompatible with P=K^k X. At ℓ=2, if v₂(T)<−m, the leading term valuation m−1+m v₂(T) is strictly below every other term (their valuations at least (m−2j)v₂(T)) and below zero, impossible. Thus T has bounded denominator dividing 2^m.

P is increasing on T>0. From log K=o(log X) and fixed m, the equation implies T²/K→∞: if T²≤O(K), then P=O_m(K^{m/2}) and X=O_m(K^{1/2}), contradiction. So log T=(log X + k log K − log(2^{m−1}) + o(1))/m = (1/(2m)+o(1))log F.

For an odd prime ℓ|K with ℓ>m, let a=vℓ(T)≥0. If a=0, leading term is unique of valuation zero, contradicting vℓ(K^k X)>0. For a≥1, the final term m K^k T has unique minimum valuation k+a since adjacent term differences are at least 2a−1>0. Hence vℓ(T)=vℓ(X)=(vℓ(F)+1)/2.

For ℓ∤K with ℓ>m and gcd(m,ℓ−1)=gcd(m,ℓ+1)=1, we also have vℓ(T)=vℓ(X) whenever ℓ|F. To see this, P(T;K)=0 mod ℓ. In Fℓ² let d²=T²+K and η=−(T+d)/(T−d) (denominator nonzero as product −K nonzero). Then η^m=1, since P is the half-sum of (T±d)^m. If d lies in Fℓ then η∈Fℓ*, else η^ℓ=η^{-1}; the same conclusion holds when d=0 since η=−1 would contradict odd m. Thus η=1, forcing T=0 mod ℓ. The final monomial mK^kT now has unique minimum valuation, giving equality as claimed. In all cases when forcing a valuation at ℓ, log T is at least the sum of those vℓ(T)log ℓ minus m log2, thanks to the bounded denominator.

## 2. Pointwise exclusion when m has a prime factor ≥5

First let m=r be a fixed odd prime ≥5. The admissible odd primes ℓ≠0,±1 mod r have relative prime density δ=(r−3)/(r−1)>1/r. In these fixed progressions, prime number theorem and partial summation give sum_{ℓ≤n admissible} logℓ/(ℓ−1)=(δ+o(1))log n. Legendre vℓ(F)=n/(ℓ−1)+O(log n/logℓ). To handle total error, restrict ℓ≤n^θ with fixed θ<1 but θδ>1/r; resulting summed error O(n^θ log n)=o(n log n). The constraint vℓ(T)≥vℓ(F)/2 for admissible ℓ (whether or not in K) gives log T≥(θδ/2+o(1))logF, incompatible with size 1/(2r).

For any fixed m divisible by r≥5, let j=m/r odd, and γ=T+sqrt(T²+K) (formal quadratic expression if needed). β=γ^j/K^{(j−1)/2} has conjugate β'= (T−sqrt(T²+K))^j/K^{(j−1)/2}, norm −K. Rational part Y=(β+β')/2>0 is rational. The identity β=Y+sqrt(Y²+K) (positive root because β>0, β'<0) and associativity give X=K^{−(r−1)/2}P_r(Y;K), contrary to the prime-r case.

## 3. Pointwise exclusion of fixed m≥9 via prime number theorem in short intervals

Use classical Huxley short interval PNT: θ(y+h)−θ(y)=(1+o(1))h uniformly for y→∞ and h≥y^(7/12+ε), h≤y; θ is Chebyshev prime sum. See M. N. Huxley, *On the difference between consecutive primes*, Invent. Math. 15 (1972), 164–170, DOI 10.1007/BF01418933.

Choose γ with 2/9<γ<5/17 (e.g. γ=1/4). For odd integers j≤n^γ (ignore j=1 or treat trivially), interval I_j=(n/(j+1),n/j] has length n/(j(j+1)), and all primes ℓ therein exceed sqrt(n) for large n, so vℓ(F)=j is odd. Since log h/log y ≥(1−2γ)/(1−γ)+o(1)>7/12, uniform short PNT applies. Sum over these disjoint intervals:
sum_{ℓ|K, ℓ>m} vℓ(F)log ℓ ≥(1+o(1)) n sum_{odd j≤n^γ} 1/(j+1) = (γ/2+o(1))n log n.
Then Section 1 implies log T≥(γ/4+o(1))logF, contradictory to 1/(2m) if m≥9. Together with Section 2 this leaves only m=3 pointwise among bounded odd m≥3.

## 4. Density-one exclusion including m=3 (elementary, uniform all fixed bounded m)

For odd p, define a_p(n)=(-1)^{v_p(n!)} for n≥0. The exact relation a_p(pr+s)=(-1)^r a_p(r) for 0≤s<p follows from Legendre. On any consecutive integer interval of length L, remove the two incomplete p-blocks (O(p)); for complete p-blocks the inner sum over r is an alternating sum (-1)^r a_p(r), where a_p(r) is constant inside each p-block of r. Partition these r's into complete or incomplete p-blocks, each alternating sum size≤1. Consequently uniformly |∑ a_p(n)|≪p+L/p.

For p<q, partition [N,2N] into q-blocks on which a_q is constant. Applying single prime interval bound to each gives
N^{-1}|∑_{N≤n≤2N} a_p(n)a_q(n)|≪p/q+1/p+p/N+q/(Np).
For p,q≤N^θ with fixed θ∈(2/3,1), the final two terms are o(1) uniformly.

Put w_p=log p/(p−1), and S_N(n)=sum_{odd p≤N^θ} w_p a_p(n). By PNT/partial summation W=sum w_p=(θ+o(1))logN. We prove E_{n∈[N,2N]}|S_N|²=o((logN)²). Diagonal contributes O(∑ (logp/p)^2)=O(1). Directly sum the pairwise correlation bound: ∑_{p<q} w_p/p ≪1 for each q, and ∑_{p<q} w_p·p/q ≤(2/q)∑_{p<q} log p ≪1 by Chebyshev. Summing each against w_q gives O(log N). The uniform O(N^(θ−1)) remainder contributes o(1) after weighted double sum. Thus E S_N²=O_θ(logN). Chebyshev gives S_N=o(log N) outside o(N) rows (e.g. threshold (log N)^(3/4)). Excluding all small p≤max(m,2) changes S and W by O_m(1).

For n∈[N,2N], Legendre error ∑_{p≤N^θ} O(log n) = O(N^θ logN)=o(NlogN). Therefore on density-one rows,
sum_{p≤N^θ, v_p(F) odd, p>m} v_p(F)log p = (n/2)(W−S_N)+o(nlogn)=(θ/2+o(1))logF.
Section 1 yields log T≥(θ/4+o(1))logF > (1/6+o(1))logF, contradiction for every m≥3 in fixed menu. Uniform finite menu and dyadic summation give ordinary natural density-one. In particular on density-one n the only possible bounded odd orbit of the near-square factorial cofactor reduction is m=1. This remains restricted to the very special near-square cofactor profile and is not arbitrary singleton exclusion.

Scope: Sections 1–4 assume precisely the rational P_m orbit identity; application to actual factorial near-square cofactors is in Section 5. No claim regarding unrestricted cofactors or arbitrary prime-square ownership.

## 5. Application to actual factorial near-square cofactors

Fix 0<δ≤1/2. For sufficiently large n, consider actual equations
F+1=z²(K t²+d), F=n!=K V², K squarefree, z,t positive integers with z>1, t≥F^δ, and d an integer satisfying |d|≤t^{δ/2}. Then on density-one n no such equation is possible. Pointwise for all sufficiently large n, the only potential surviving case has d=R²>0 and positive integers H,R,z,t satisfying
V=H(K H²+3)/2, z R=K H²+1, RH=2t.

Proof. Bertrand gives a prime in (n/2,n], so K>1 and d=0 is impossible: K divides F but not F+1. Set X=K V, u=K t, B=K d, b=|B|, D=u²+B and N=−K; then X²−Dz²=N. We invoke the previously established elementary Pell reduction in [shifted-dyadic-actual-near-square-cofactor-pell.md §§1–3](https://github.com/philip-how/number-theory-proofs/blob/dd2b11ac0e7a1f3a75a842e74f991ab97bc70484/proofs/shifted-dyadic-actual-near-square-cofactor-pell.md), whose actual reduction is valid for arbitrary integral X,u,D,z,N and real positive normalized λ=u+sqrt(D), L=λ/sqrt(b)>1. Its hypotheses b≤u²/2 and u>20b|N|Q² hold here, as follows. Since log K=O(n)=o(log F), log u≥δ log F, and log b≤(δ/2+o(1))log u, the first is immediate; write α=X+z sqrt(D), log α=(1/2+o(1))log F from norm and positivity. The normalization count q=floor(log(α/sqrt(|N|))/log L) is bounded by 1/[2δ(1−δ/4)]+o(1), using log L≥log u−(1/2)log b. Put J=ceil(q/2), Q=b^J, so 2J≤q+1. Then
log(b|N|Q²)/log u ≤ (δ/2)(q+2)+o(1) ≤ 1/[4(1−δ/4)]+δ+o(1) <1
uniformly for fixed δ≤1/2 (right side at δ=1/2 equals 11/14). This proves strict threshold including factor 20 for large n.

The negative norm branch of the Pell reduction gives B>0, q odd, α=s0 λ E^k with E=λ²/b, k=(q−1)/2≥0 bounded, s0²=−N/B=1/d and s0 positive rational. Thus d=R² with R positive integer, T=u/R=Kt/R and
α=K^(−k)(T+sqrt(T²+K))^(2k+1).
Comparing rational parts yields precisely Section 1 with odd m=2k+1. Comparing coefficients of sqrt(D)=R sqrt(T²+K) for m=1 gives z=1/R, incompatible with z>1. By Sections 2–3 only m=3 can survive pointwise; Section 4 also excludes it on density-one n. For m=3 the rational and irrational parts are X=T(4T²+3K)/K and z R=(4T²+K)/K. Hence X/T=zR+2 and V=tz+2t/R. Since V,t,z are integers, H=2t/R is a positive integer. Substituting T=KH/2 establishes all displayed identities.

Huxley citation verified: M. N. Huxley, On the difference between consecutive primes, Invent. Math. 15 (1972), 164–170, DOI 10.1007/BF01418933; primary scanned paper https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0015/PPN356556735_0015.pdf#page=173. The theorem is the classical asymptotic for prime intervals of length at least x^(7/12+epsilon), as used above.

Quantitative exceptional bound: fix θ=3/4 and ε>0 with (θ−ε)/2>1/3. The exact variance O_θ(logN) and Chebyshev give |S_N|≤(ε/2)log N outside O(N/log N) rows, and all Legendre/PNT errors absorb the remaining margin for large N. Consequently the exceptional rows up to X number O_δ(X/log X) by dyadic summation (blocks below sqrt X contribute O(sqrt X)). More generally the odd-depth valuation mass divided by log F converges to 1/2 in natural density: choose θ arbitrarily close to 1, apply Section 4 to the truncated range and bound remaining total valuation mass by (1−θ+o(1))log F. This is not a squarefree density statement for F+1.

## 6. Fixed positive squarefree shifts

The same result extends to any fixed positive squarefree c: replace F+1 by F+c throughout Section 5, with exactly the same t and d size assumptions. For all sufficiently large n, pointwise only the m=3 branch can survive, necessarily with d=cR² and
V=H(K H²/c+3)/2, zR=K H²/c+1, RH=2t, c|K H²,
where H,R are positive integers. Outside O_{c,δ}(X/log X) rows n≤X the actual equation has no solution with z>1.

Indeed the norm substitution now gives N=−Kc. d=0 is impossible for large n since a Bertrand prime dividing K eventually exceeds c and would divide both F and c. The log size/threshold estimates change only by O_c(1), so the Pell reduction again gives d>0, s0²=c/d, m bounded and odd. Since c squarefree and d integer, rational squareness implies d=cR² with R positive integer; s0=1/R. Put M=Kc and T=Kt/R. Then α=M^{−k}(T+sqrt(T²+M))^m, sqrt(D)=R sqrt(T²+M), and X=M^{−k}P_m(T;M), with log M=o(log F) and X=K V unchanged. Sections 1–4 apply verbatim after replacing parameter K in polynomial by M and excluding the finitely many primes dividing c from all valuation-forcing arguments: at every other prime vℓ(M)=vℓ(K)∈{0,1}, and vℓ(X) unchanged; denominator proof only uses M integral positive; discarded finite primes have no effect on weighted PNT logarithmic coefficient, parity-mass statement may omit them since vℓ(F)logℓ=O_c(n). The composite-degree descent also uses only M positive integral, not squarefreeness. Thus m≥3 impossible on the same density-one set, and m≠3 excluded pointwise for m≥3. m=1 again gives z=1/R impossible. For m=3, X/T=zR+2 and zR=4T²/M+1, so V=tz+2t/R, H=2t/R integer, and substitution gives the displayed exact residual identities and c|KH². This extension does not claim generic square-owner exclusion, only the stipulated near-square cofactor profile.

## 7. Separate pointwise corollary using the named EffectiveABC theorem

If one invokes the independently replayed Lean theorem OAI.NumberTheory.ABC.Effective.log_radical_bound as its usual mathematical positive-integer radical statement, the m=3 branch in Sections 5–6 is also excluded at every sufficiently large n, not merely density-one. This is a separate imported-theorem consequence, not an elementary proof or independent reproof of abc. See [pinned challenge statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/EffectiveABC.lean) and [Sutherland's verification record](https://math.mit.edu/~drew/abc/#effectiveabc), all checks pass as of 15 December 2026 and the statement-interpretation caveat is noted there. Its relevant exact conclusion for any fixed 0<η<1/2 is: for positive coprime integers a,b with a+b=C and log C above a fixed height threshold depending only on η, log rad(a b C)>(1−η)log C.

In the m=3 branch put A=K H²/c, a positive integer. Then A and A+3 are n-smooth for all large n: H divides 2V by the displayed identities, K divides F, c is fixed, and A+3 divides 2V. Set g=gcd(A,3)≤3. The coprime positive triple (A/g,3/g,(A+3)/g) has radical composed only of primes ≤n, so log radical≤∑_{p≤n}log p=O(n). On the other hand Section 1 gives log T=(1/6+o(1))log F, T=KH/2, and A=4T²/(Kc), so log((A+3)/g)=(1/3+o(1))log F≫n. For example η=1/4 in the named theorem yields contradiction once n is large. This conditional-on-import interpretation corollary gives full pointwise near-square cofactor exclusion for fixed positive squarefree c under the stipulated growth bounds; arbitrary cofactors remain outside this theorem.
