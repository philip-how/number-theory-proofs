# All-height semismooth normalized direction screen with a growing rough cofactor
AI-assisted partial theorem, 28 December 2026. This extends the [preceding pure-smooth valuation-projection sieve](shifted-power-smooth-normalized-direction-projection-sieve.md) to direction orders containing a genuinely growing prime-to-support part, without any owner-height or full-period cutoff. It uses no ABC, ERH, reciprocal-order summability or bank sparsity, but does not exclude unrestricted rough/high normalized orders.

## 1. Setup and conclusion
Fix a≥2, c≠0, a genuine nonzero squarefree anchor A=a^{n₀}+c with n₀≥2, and a fixed L≥1. Put g=a^L, b=−c/a^{n₀}, b≠±1. Test odd square owners q∤ac on actual rows n=n₀+Lt, 1≤t≤T. For a compatible q define m_q=ord_{q²}(b), D_q=ord_{q²}(g); then m_q≥2 and contact implies m_q=D_q/gcd(D_q,t). For a finite prime support S, factor the normalized direction order uniquely as m_q=m_{q,S} k_q, where m_{q,S} has all prime factors in S and k_q is coprime to their product (including possible value1). Call k_q the prime-to-S or rough cofactor.

For every fixed S of at least one prime and every fixed 0<κ<1/2, or for growing S={p≤Y} with π(Y)=o(loglog T), there are T^{1−o(1)} actual t≤T with no square owner satisfying BOTH
                k_q ≤ (log T)^κ,      m_{q,S} ≤ T^{1−o(1)}.
The latter cutoff is explicit as T₁/Q below, independent of q. The rough cofactor bound can in fact approach √log T: for any f(T)→∞ with f(T)=o(√log T), choose K=floor(√log T/f(T)); for fixed S or growing S with π(Y)=o(log f(T)), the same conclusion holds for k_q≤K. Thus normalized direction m itself may exceed the cutoff by factor K; the actual integer sieve bounds only its S-part. There is no q-height or D_q-period hypothesis.

## 2. Freeze the completely S-free small directions, preserving all constants
Set Λ=log T and rough cutoff K as above (any K→∞ with K²=o(Λ)). Since every compatible direction order m_q=m has q² dividing nonzero integer B_m=(-c)^m−a^{n₀m}, the log mass of its distinct primes is ≤C m with C depending only on a,c,n₀. Also D_q≤q(q−1)<q². Form the finite integer
                 U=lcm_{q compatible,\,m_q≤K} D_q
(with lcm of empty family1). Its log is bounded by
              log U≤Σ_{m≤K}Σ_{q:m_q=m}2log q=O_{a,c,n₀}(K²)=o(Λ).
Restrict t=U u, 1≤u≤T₁=floor(T/U)=T^{1−o(1)}. All q with m_q≤K are now absent since g^{Uu}≡1 modq² for those q but b≠1 modq². In particular if m_{q,S}=1 and k_q≤K, such a q is excluded automatically.

Rebase g to g*=g^U. The normalized rational target b, its order m_q modulo q², and B_m are unchanged. The true period becomes D*_q=ord_{q²}(g*)≤q². If compatible, t'=u contacts a unique class modulo D*_q and m_q=D*_q/gcd(D*_q,u); all valuation-projection formulas of the preceding sieve apply. No constant in the log-mass bound depends on growing U. Write Λ₁=log T₁~Λ.

## 3. Averaging with the rough-cofactor penalty K²
Fix nonempty support W⊆S of m_{q,S}, size w, and j_p=v_p(m_{q,S})≥1. Each q with m_q=m_S k, k≤K coprime S, whose contact on the new progression is nonempty determines assigned valuations
                 v_p(q)=v_p(D*_q)−j_p,   p∈W.
They are exact necessary valuations of u at every actual contact. On valuation slice \mathbf v, projection of q's contact to those p-primary coordinates occupies conditional fraction 1/φ(m_S), regardless of k. In particular the prime-to-S part of full contact is ignored, only overcounting.

If q assigns its W-tuple in boxes [V_p,2V_p], then log q≥½ Σ_{p∈W}(V_p+j_p)logp, since D*_q≤q². Meanwhile the square-divisor inventory for this FULL m_S k costs aggregate log q≤C m_S k. For fixed chosen m_S, summing over k≤K multiplies the count/projection bound in the preceding pure-smooth sieve by at most Σ_{k≤K} k≤K². Thus, with s=|S|, N=floor(log T₁/log2), a common box V and \(\beta\) the sum of projected conditional fractions 1/φ(m_S) over all compatible square-owner q with nonempty m_S≤T₁, k≤K and matching valuations, we have the same coarse mean with factor K²:
 \[
 \mathbb E\beta\le C K^2 \left(
     {2s\log(1+N/V)\over V}
       +{1\over N}\sum_{w=2}^s \binom{s}{w}(2N/V)^w\right).
 \]
The singleton harmonic term uses the sharper \(\log(1+N/V)\). All sums finite because m≤K T₁ and each direction bank finite.

For K=Λ^κ, 0<κ<1/2, choose any η with 2κ<η<1 and V=ceil(N^{1−(1−η)/s}). If s=1 the last sum is absent, and the singleton term tends to zero as N^{2κ−η}logN. If s≥2 and s=o(logΛ), eventually N/V≥1 and the second term is ≤C K² 3^s N^{−η}=o(1). The singleton term also tends to zero (exponent at most 2κ−η+o(1)). For fixed S the valuation modulus Q=∏p^{v_p+1} has log Q=o(Λ₁) because V=o(Λ₁). For growing S={p≤Y}, this coarse selection already works for Y=(1−η)·0.1 loglog T: PNT or elementary π(Y) bound yields N^{−(1−η)/s}≤(loglog T)^{−4} and hence log Q≪VY=o(Λ₁).

To achieve the larger growing support π(Y)=o(loglog T), replace the coarse sum by its weighted simplex form. Let S be all primes≤Y→∞, α_p=p/((p−1)logp), x=Λ₁/V. For w≥2 integrate \(1/\sum j_p\log p\) over unit boxes as before, producing the bound
 \[
 \mathbb E\beta\ \ll_{a,c,n₀}\ K^2\left[
     {s\log(1+\Lambda_1/V)\over V}
      + {1\over\Lambda_1}\sum_{w=2}^s {x^w e_w(\alpha)\over(w-1)!}\right].
 \]
Here e_w is the elementary symmetric polynomial in the α_p. Using ∏α_p≤(C₄/\log Y)^s and 1/α_p≤logY, the sum is bounded by its top term \(x^s\prod\alpha_p/(s-1)!\) times \(\exp(s^2\log Y/x)\). Choose
             V=ceil(C_0 Λ₁^{1−(1−η)/s}/(s logY)).
Then top term divided by Λ₁ is ≤s(C₄e/C₀)^s Λ₁^{−η}; exponential correction is \(e^{O(C_0s Λ_1^{-(1-\eta)/s})}=e^{o(s)}\). Multiply by K²≤Λ₁^{2κ+o(1)}, still o(1). The singleton term tends to zero since V=Λ₁^{1-o(1)} when s→∞. Also log Q≪VY≪Λ₁·Λ₁^{−(1−η)/s}=o(Λ₁) using Y/(s logY)→1. For fixed S one can use the earlier coarse bound instead. Thus all the power-log cutoff claims hold.

## 4. Near-half-log rough cutoff with growing but smaller support
Now set K=floor(√Λ/f), f=f(T)→∞, with f=o(√Λ), and take fixed S or growing S all primes≤Y with s=π(Y)=o(log f). Freeze U as before, Λ₁~Λ. For fixed S take common V=ceil(Λ₁/f^{1/s}); then the coarse bound in §3 is o(1): N/V=Θ(f^{1/s}), top term times K² is O(f⁻¹), singleton at most O(f^{-2+1/s} log f)=o(1). Also log Q=O(V)=o(Λ₁).

For growing S use weighted tuple bound and take
                   V=ceil(C_0 Λ₁/(s logY f^{1/s})).
Since f^{1/s}→∞ and f=o(√Λ), V→∞. The top term divided by Λ₁ is at most \(s(C₄e/C₀)^s f/\Lambda_1\), and exponential correction \(e^{O(C_0s/f^{1/s})}=e^{o(s)}\). Multiplying by K²=O(Λ₁/f²) gives o(1). The singleton contribution is
       O(K²s/V·log(1+Λ₁/V))
       = O(f^{-2+1/s} s² logY · log(1+s logY f^{1/s}))=o(1),
because s=o(log f), logY=O(log(s+2)), and all remaining logarithmic factors are polynomial in log f while the negative f-power saves at least f^{-1}. Also log Q=O(VY)≪Λ₁/f^{1/s}=o(Λ₁). This proves the near-half-log rough bound. Fixed S allows f to tend to infinity arbitrarily slowly (subject K→∞); growing S requires f^{1/s}→∞ as stated.

A fixed-support constant endpoint tradeoff is also possible. Given fixed S and δ>0, choose C*>0 sufficiently small and K=floor(C*√Λ). Then log U≤C₁ C*²Λ, arbitrarily small fraction of Λ. Choose common V=ceil(v₀Λ₁) with small fixed v₀>0 making log Q<δΛ₁/2. The ratio N/V is bounded in terms of v₀, so the coarse mean in §3 is O_{S,v₀,a,c,n₀}(C*²); decrease C* further to make ≤.01 and log U<δΛ/2. This retains ≥const T^{1−δ} rows and screens the S-part through T^{1−δ}, for rough cofactor ≤C*√logT, with fixed S and constants depending on δ.

## 5. Transfer and property-P implication
Choose an assigned valuation tuple with β≤.01, guaranteed for large T by the preceding means. The actual u slice has μT₁+O(∏(p−1)) rows, where Q=∏p^{v_p+1}, μ=∏(p−1)/Q. For each compatible q whose S-part m_S≤T₁/Q and rough part k≤K, its necessary projection modulo Q∏_{p∈W} p^{j_p−1} has unconditional density μ/φ(m_S) and modulus ≤Q m_S≤T₁. Thus actual count is ≤2μ T₁/φ(m_S) even if q or its true period D*_q are arbitrarily larger than T₁. The sum loss is ≤.02μT₁. Those with m_S=1 were frozen; hence ≥.97 μT₁ actual u, translating to distinct t=Uu≤T, avoid the whole tested semismooth direction family. Since μ≥1/Q, T₁=T^{1−o(1)}, Q=T^{o(1)}, this is the claimed near-linear row count.

If a fixed shift is eventually nonsquarefree and we have a even, or L even, or 2∈S, or a odd with c even (so no untested prime2 square in selected rows), then every sufficiently large selected row needs an actual odd square owner with either rough cofactor k_q>K or S-smooth component m_{q,S}>T₁/Q. This is stronger than saying either m itself is rough or large: e.g. a target order can have several primes outside S but still be screened when their entire part is ≤K, and its S-part can already be near the row horizon. The unrestricted remaining rough/high component branch is not controlled, so this is not a proof of squarefree infinitude. Explicit anchors a=2,c=1 or3,n₀=2 apply.

## 6. Adaptive support menus of moving large primes
The growing support need not be an initial interval of small primes. This matters if one tries to choose S adaptively from the actual observed owner rank spectrum. Let S=S(T) be any nonempty finite set of distinct primes with
             s=|S|=o(logΛ),     W=Σ_{p∈S}log p=o(Λ).
Individual primes may grow almost as large as T^{o(1)}, provided the total log product W has this budget. We prove the same semismooth theorem with rough cutoff K=Λ^κ (0<κ<1/2), and a variant near √Λ.

Freeze the finite m≤K family as before, so Λ₁~Λ. In the weighted-simplex projection average use unequal boxes v_p∈[V_p,2V_p] with integer
       V_p=ceil(A_0/log p)−1,   A_0=K₀ Λ₁^{1−(1−η)/s}/s,
where 2κ<η<1 and K₀>0 is a fixed constant. These box lengths are nonnegative; V_p=0 is permitted and simply forces that p-coordinate of exponent to be a unit. Each compatible q assigns one tuple on its support W_q⊆S; the exact averaging denominator is \(\prod_{p∈W_q}(V_p+1)\). The height lower bound \(\log q\ge\frac12\sum_{p∈W_q}(v_p+j_p)\log p\ge\frac12\sum j_p\log p\) and weighted simplex estimate remain valid, even at V_p=0. With α_p=p/((p−1)logp), put \(z_p=\alpha_p/(V_p+1)\le2/A_0\). The u≥2 part of the average is bounded by
 \[
   {C K^2\over\Lambda_1}
     \sum_{u=2}^s{\Lambda_1^u e_u(z)\over(u-1)!}
   \le {C K^2\over\Lambda_1}
     \sum_{u=2}^s {\binom{s}{u} x^u\over(u-1)!},
      \qquad x=2\Lambda_1/A_0 .
 \]
For s≥2 the sum is at most \(x^s/(s-1)!\exp(s^2/x)\), by comparing the u=s−j term to the top term using \(\binom{s}{j}\le s^j/j!\) and \((s-1)!/(s-j-1)!\le s^j\). Thus after division by Λ₁ its top term is at most \(s(2e/K₀)^s\Lambda_1^{-\eta}\). Here \(s^2/x=(K₀ s/2)\Lambda_1^{-(1-\eta)/s}=o(s)\). With K²=Λ^{2κ+o(1)} and s=o(logΛ) the u≥2 mean tends to zero. For u=1, summing the harmonic bound over S costs at most \(C K^2 (2s/A_0)\log(\Lambda_1+1)\), also o(1) since exponent \(2κ-1+(1-\eta)/s\le2κ-\eta<0\) and s sublogarithmic. One can keep the sharper individual \(\log(1+\Lambda_1/( (V_p+1)\log p))\) with harmless additive constant; this is useful for the next case. For the endpoint variant below, if \(V_p=0\) the harmonic sum over j≥1 is \(O(1+\log(1+\Lambda_1/\log p))\), which the same bound includes.

The full modulus cost is
          log Q ≤ Σ_p(2V_p+1)logp ≤2s A_0+W=o(Λ),
by s=o(logΛ). Thus a low-average tuple gives the same finite projection count at arbitrary prime height/full true period for m_S≤T₁/Q, k≤K, with Q=T^{o(1)}. The support S can be chosen depending on T and on the actual candidate ranks, since the proof holds for every such menu with those budgets. There is no requirement that it consists of all primes up to any bound.

Near-half-log rough endpoint: take K=floor(√Λ/f) with f→∞, f=o(√Λ), and require s=o(log f), still W=oΛ. Put \(A_0=K₀\Lambda_1/(s f^{1/s})\) in the same unequal boxes. The top term divided by Λ₁ is at most \(s(2e/K₀)^s f/\Lambda_1\), correction exp(O(s/f^{1/s}))=e^{o(s)}, and K²=O(Λ₁/f²) gives o(1). The singleton harmonic bound costs
 \[
  O\left(K^2 {s\over A_0}\left[1+\log(1+\Lambda_1/A_0)\right]\right)
   =O\left(f^{-2+1/s}s^2[1+\log(1+s f^{1/s})]\right)=o(1).
 \]
The harmless +1 covers V_p=0 as above. The modulus cost \(2s A_0+W=oΛ\), proving the endpoint too.

**Adaptive-transversal eventual-bad consequence.** Under eventual nonsquarefreeness and the stated prime-2 scope, no moving support menu satisfying these cardinality and log-weight budgets can capture the obstruction on all of the resulting near-linear selected rows, even if the menu is chosen from arbitrarily large factors of actual target ranks. Each selected row must have an actual square owner whose prime-to-S component exceeds K, or whose S-component exceeds T₁/Q. In particular a prospective cover with all actual normalized direction orders smooth over such an adaptive menu (or with its small rough cofactor allowance) and bounded S-part by the applicable near-linear cutoff is impossible. This is a rank-diversity / roughness alternative on the actual cover, not a claim that a small menu capturing all its ranks is known to exist.

## 7. Prime-multiplier version: eliminate all ORDINARY semismooth owners, including arbitrarily high smooth component
There is a complementary actual prime-row improvement for the full range of semismooth choices above: power-log rough cutoff K=Λ^κ with κ<1/2, near endpoint K=√Λ/f, and the appropriate fixed/growing/adaptive S budgets. The selected rows can be chosen n=n₀+LU A_v r, with r a varying prime of size T^{1−o(1)}, so that **every ordinary base-a square owner with rough part k_q≤K is absent, regardless of how large its S-part m_{q,S} is**. Simultaneously every native (base-a Wieferich) semismooth direction with m_{q,S}≤T^{1−ε−o(1)} is absent for any fixed ε>0. All prime heights allowed. This removes the high-smooth-component ordinary branch, leaving high common-Wieferich directions or larger rough cofactors. No extra period-prime closure cost is necessary.

### 7.1 Use the same finite freezing bank and chosen low-mass tuple
Use exactly U from §2, freezing m≤K; log U=o(Λ). Rebase g*=a^{LU}, T₁=floor(T/U)=T^{1−o(1)}. The normalized b and m_q remain fixed; actual contact period D*_q=ord_{q²}(g*)≤q². The projection inventory and averages of §§3–6 are unchanged, with Λ₁~Λ. Choose valuation boxes and tuple \mathbf v with projected mass β=o(1) for m_S≤T₁, k≤K and m_S nonempty. The estimates above give such o(1) both in the power-log and near-half-log regimes (for fixed or growing/adaptive support). Let A_v=∏_{p∈S}p^{v_p}; A_v≤Q=T^{o(1)}. The total log weight W=Σ_{p∈S}logp=o(Λ) for all these choices, so every auxiliary prime in S is at most T^{o(1)}.

### 7.2 Restrict to prime multipliers and retain the projection screen
Take u=A_v r with r prime in \([R/2,R]\), \(R=\lfloor T_1/A_v\rfloor=T^{1-o(1)}\). All such r exceed the largest S prime, so exact valuations hold. Fix ε∈(0,1). An owner q with k_q≤K and nonempty m_S≤R^{1−ε} has either no matched assigned valuations or fixes a single reduced residue for r modulo m_S: divide the p-primary contact u-class by p^{v_p} and the remaining unit factor of A_v at each p; CRT on p^{j_p} gives one reduced class. This projection ignores all non-S parts of full D*_q. Brun–Titchmarsh bounds the number of primes r≤R in that reduced class by
                 2R/[φ(m_S) log(R/m_S)]
              ≤ 2R/[ε φ(m_S) log R].
If no residue is possible there are zero hits. By PNT the number of prime multipliers in [R/2,R] is (1/2+o(1))R/logR. Thus tested q collectively remove at most O_ε(β)=o(1) relative fraction, summing their 1/φ(m_S) from the chosen tuple. The m_S=1 cases with k≤K were frozen. This proves the native-and-ordinary semismooth projection through R^{1−ε}=T^{1−ε−o(1)} on a density-one proportion of these prime multipliers, without a q-height restriction or a full D* bound.

### 7.3 The unrestricted ordinary semismooth branch disappears
Now let q be ANY ordinary base-a odd square owner on one of the remaining prime-multiplier rows, with k_q≤K but **no bound on m_S**. If q divides LU, or belongs to S, or satisfies q≤K, then q≤max(LU,exp W,K)=T^{o(1)}. Consequently m_q≤q²=T^{o(1)}, so it was ALREADY removed by §7.2 when m_S nonempty, and by the freeze otherwise. This observation avoids the need to freeze primes introduced into the multiplier U itself, and in particular avoids any Pratt-tree closure cost.

Thus q>K, q∉S, q∤LU and q∤ac. Ordinarity gives ord_{q²}(a)=q ord_q(a), so q∤LU implies q divides D*_q=ord_{q²}(a^{LU}). But q cannot divide m_q=m_S k_q: it is outside S and larger than k_q. The exact order formula m_q=D*_q/gcd(D*_q,u) therefore forces q|u=A_v r. Since q∉S, it must equal r. Reducing the actual row modulo r and using Fermat gives
                  0≡a^{n₀+LU A_v r}+c ≡a^{n₀+LU A_v}+c (mod r)
(the base is coprime to r). Thus these possible exceptional prime multipliers r are prime divisors of the one fixed-in-this-block nonzero integer a^{n₀+LU A_v}+c. It cannot be zero: c=−a^{n₀+LU A_v} would imply \(A=a^{n₀}+c=a^{n₀}(1-a^{LU A_v})\), which, since n₀≥2, contradicts squarefreeness of the nonzero anchor. Its logarithmic absolute size is O(U A_v)=T^{o(1)}. Consequently at most O(U A_v/log R)=T^{o(1)}/logR prime divisors lie in [R/2,R], which is o(R/logR) since R=T^{1-o(1)}. Discard them.

All remaining prime-multiplier rows, numbering (1/2−o(1))R/logR genuine actual exponents with R=T^{1-o(1)}, have no ordinary semismooth square owner at any smooth-component order and no native semismooth owner through the stated target cutoff. If a shift is eventually nonsquarefree (with untested prime2 excluded as in §5; when 2∈S the selected v_2≥1 for sufficiently large T in the specified boxes), each such row now must possess either a rough cofactor k_q>K (ordinary or native), or a NATIVE owner with k_q≤K and m_{q,S}>R^{1−ε}. For native q the order modq² of a is prime to q, hence m_q also prime to q and b^{q−1}≡1 modq²; in other words it is common Wieferich for the base and the normalized rational target. These are actual sharp branch restrictions, not an exclusion of that high common-Wieferich branch or unrestricted rough cofactor. No prime-bank sparsity hypothesis.

## Part II. Tame normalized semismooth directions: remove mandatory wild factor from square-owner sieve
AI-assisted partial result, 28 December 2026. The previous all-height projection sieve used order modulo q² of the normalized rational target. For an ordinary square owner with ordinary normalized target, this order typically contains q itself, so a small rough-cofactor restriction can miss the whole ordinary branch. Here project instead to ORDER MODULO q. The same inventory argument then screens the normalized TAME directions even when the full lifted order has an arbitrarily large compulsory q-factor. On genuine prime-offset rows this gives a near-quadratic owner-height cutoff for the entire tame semismooth family, and an all-height cutoff for its low S-component. No GRH, ABC, bank sparsity or rank summability assumptions; unrestricted rough/high owners remain.

### 1. Setup, tame order, and finite freezing
Fix a≥2,c≠0, a genuine nonzero squarefree anchor A=a^{n₀}+c with n₀≥2, L≥1. Put g=a^L and b=−c/a^{n₀}, so b≠±1. Test odd q∤ac on actual n=n₀+Lt. Define the normalized TAME target order \(\tau_q=\operatorname{ord}_q(b)\) and tame base order \(d'_q=\operatorname{ord}_q(g)\). Any ordinary prime contact (hence also any square contact) implies g^t≡b modq, which is empty or a single class t≡t_q mod d'_q, and
                        τ_q=d'_q/gcd(d'_q,t_q).
At actual contact this equals d'_q/gcd(d'_q,t). The case τ_q=1 consists precisely of primes dividing A (apart from excluded q|ac). They may recur as simple factors but can be frozen against higher depth because the anchor is squarefree.

Choose rough cutoff K, either K=floor((logT)^κ), 0<κ<1/2, or K=floor(√logT/f(T)) with f→∞ and f=o(√logT), as in the preceding semismooth note. A finite bank covering all τ_q≤K is obtained from the nonzero B_m=(-c)^m−a^{n₀m}, m≤K, since every q with τ_q=m divides B_m. Thus Σ_{q:τ_q=m}log q≤log|B_m|=O_{a,c,n₀}(m). Freeze
                 U=lcm_{q∤ac,\ q\ odd,\ τ_q≤K} ord_{q²}(g).
Then logU≤Σ2log q=O(K²)=o(logT). For t=Uu, 1≤u≤T₁=floor(T/U), rebase g*=g^U. Every prime in the finite bank is absent as a square owner, since all rows at those primes are congruent to A modulo q²; those with 2≤τ_q≤K are even absent as ordinary prime contacts (b≠1 modq). Thus all possible square owners have τ_q>K, and every actual non-anchor prime contact outside the frozen bank has τ_q>K. The tame direction order τ_q remains independent of U. For any compatible q outside the bank, define d*_q=ord_q(g*)≤q−1. Tame contact class u mod d*_q satisfies τ_q=d*_q/gcd(d*_q,u).

### 2. Apply the all-height semismooth projection to the tame order
For support S, write τ_q=τ_{q,S}k_q, with k_q coprime to S. The projection proof in the preceding semismooth note applies verbatim, now to tame contact classes, using the following exact replacements:
- For m_S=τ_{q,S} supported on W⊆S, j_p=v_p(m_S)>0, contact forces assigned valuation v_p(u)=v_p(d*_q)−j_p for every p∈W.
- At matched valuation the conditional p-primary contact density is 1/φ(p^{j_p}), hence projected relative fraction 1/φ(m_S). This uses only tame order d*_q, ignores full square period, and screens all prime contacts q of the tested direction family, not just squares.
- The log inventory is Σ_{q:τ_q=m_S k}log q≤C m_S k, as above, and d*_q≤q−1 gives log q≥Σ_{p∈W}(v_p+j_p)log p when the assigned tuple is in the chosen valuation box. The earlier weaker lower bound with factor1/2 also suffices unchanged.
- Summing over k≤K costs ≤K², exactly as before.
- Freezing m₁≤K has cost O(K²) and removes the m_S=1 cases from square owners (and m₁>1 ordinary contacts).

Consequently every common-box, weighted-simplex, and unequal-box adaptive-support estimate of the preceding semismooth proof holds with identical or better constants. In particular, for the following regimes one can choose a valuation tuple with projected average β=o(1), and Q=∏p^{v_p+1}=T^{o(1)}:
(i) K=(logT)^κ, fixed 0<κ<1/2, and any moving support S with |S|=o(loglogT), Σ_{p∈S}logp=o(logT);
(ii) K=√logT/f, f→∞, f=o(√logT), and fixed S or moving S with |S|=o(log f), the same log-weight budget.
The proof uses the same choices \(V_p=\lceil A_0/\log p\rceil-1\), with \(A_0=K_0\Lambda_1^{1-(1-\eta)/s}/s\) for regime (i), η∈(2κ,1), and \(A_0=K_0\Lambda_1/(s f^{1/s})\) for (ii), \(\Lambda_1=\log T_1\). The elementary symmetric weighted-simplex sum is unchanged. Hence on the integer valuation slice of u≤T₁, at least (1−o(1))μT₁ actual rows avoid EVERY NEW prime contact satisfying k_q≤K and τ_{q,S}≤T₁/Q, at all q heights and full lifted periods. Here μ=∏(p−1)/Q. Frozen anchor primes cannot be square owners, so this is an actual square sieve with no q-height cutoff for this direction sector.

This strictly broadens the preceding full-order semismooth screen: for an ordinary square owner whose normalized target is also ordinary, \(\operatorname{ord}_{q^2}(b)=q\tau_q\). When q is large and outside S, its full-order rough part is automatically ≥q, so that previous screen would usually miss it; the present tame screen removes that mandatory wild q-factor before imposing semismooth conditions.

### 3. Prime multiplier and polynomial-height closure of the high smooth component
With the same low-β tuple let A_v=∏_{p∈S}p^{v_p}=T^{o(1)}, take u=A_v r, prime \(r\in[R/2,R]\), \(R=\lfloor T_1/A_v\rfloor=T^{1-o(1)}\). All r exceed the auxiliary primes (since their total log product=o(logT)). Thus exact valuations hold. For any ε∈(0,1/2), the same Brun–Titchmarsh projection as before fixes a reduced residue class in r modulo τ_{q,S}. On τ_{q,S}≤R^{1−ε}, count ≤2R/(εφ(τ_{q,S})logR). The total loss in relative prime multiplier rows is O(β/ε), so for fixed ε these low-component contacts are absent on density-one prime rows, **at arbitrary q height**.

Now consider the remaining semismooth direction owners with k_q≤K but high τ_{q,S}>D=R^{1−ε}, and bound their actual prime heights by H=R^h, h>0 fixed. The divisor d=τ_{q,S} is S-smooth, D<d≤q−1≤H and d|q−1. The number of possible S-smooth divisors ≤H is at most
                    (1+log H/log2)^s = R^{o(1)}
because s=o(loglog T) (also in regime (ii), since f<√logT). For each d>D, the number of q≤H in residue class 1 mod d is at most H/d+1≤R^{h−1+ε}+1, even counting all integers rather than primes. Consequently the entire candidate q bank has cardinality
                         (R^{h−1+ε}+1)R^{o(1)}.
Each such q square-contact class in prime multiplier r, if nonempty, has period \(D^*_q/\gcd(D^*_q,A_v)\), where \(D^*_q=\operatorname{ord}_{q^2}(g*)\ge d^*_q\ge d\). This period is ≥D/A_v. Thus q can hit at most \(R/(D/A_v)+1\le R^{\epsilon+o(1)}\) actual rows in the block. Summing,
          #rows with any high-component semismooth square owner q≤H
               ≤ (R^{h−1+2ε}+R^ε)R^{o(1)}.
If h<2−2ε this is o(R/logR), the number of available prime rows.

The ordinary owner count is sharper: any such q>D=R^{1−ε} is larger than LU=T^{o(1)}, hence q∤LU. If q is ordinary for base a, then D*_q=q d*_q≥D². The reduced period on prime multipliers is ≥D²/A_v>R for ε<1/2 and large T. Such a q is therefore globally private in the block, hitting at most ONE row. The count for ordinary high-component owners through q≤R^h is then at most \((R^{h−1+ε}+1)R^{o(1)}\), negligible whenever h<2−ε.

Combining these estimates: a density-one subset of genuine prime-multiplier rows screens all tame semismooth square owners through q≤R^{2−δ} for any fixed δ>0 by taking ε<δ/2, and screens the low S-component subfamily at all heights. One may let δ=o(1) tend to zero sufficiently slowly, and ε=o(1) with β/ε→0, \(\log A_v/\log R=o(\epsilon)\), \(s\log(1+\log R)/\log R=o(\epsilon)\), and \(\epsilon\log R/\log\log R\to\infty\). For example diagonalize the fixed-δ statements or choose δ=4ε with ε dominating those error rates. Thus an equivalent statement is a height cutoff \(R^{2-o(1)}=T^{2-o(1)}\) for the entire tame semismooth family on \(T^{1-o(1)}/\log T\) actual prime rows. This does NOT exclude all owners below that height, only those with k_q≤K.

### 4. Exact wild-status split for the remaining high semismooth owners
For completeness distinguish ord_{q²}(b) from τ_q. On a surviving row with high τ_{q,S}>R^{1−ε}, q≥d>R^{1−ε}, hence q is outside S, q∤LU, and q>K. If q is ordinary base a, then D*_q=q d*_q. If q were Wieferich for the normalized rational target b, its full target order would be prime to q. The full square-contact order formula would force q dividing u=A_v r, so q=r. As before the finitely many such r divide a^{n₀+LU A_v}+c≠0 (nonzero by the squarefree anchor), of logarithmic size T^{o(1)}, and cost negligible prime rows. Thus any remaining semismooth ordinary owner is ordinary to BOTH the base and normalized rational target, with full direction order q τ_q (the wild q factor which the tame projection intentionally ignores). A remaining native base-a Wieferich owner is necessarily also Wieferich to b, because its full order D*_q is prime to q and the normalized target belongs to that group.

Consequently under eventual nonsquarefreeness, on the selected prime multipliers (with 2 excluded by anchor/base parity as in the preceding note), every sufficiently large row needs either:
- a rough TAME cofactor k_q>K; or
- a semismooth tame order with τ_{q,S}>R^{1−o(1)}, owner height q>R^{2−o(1)}, and matched wild statuses (both ordinary or both Wieferich).
This replaces the earlier full-order semismooth residual branch, which could regard the mandatory q-factor of every generic ordinary owner as a large rough cofactor and hence say little about them. It is still a partial exclusion; the rough tame branch and the high/high branch remain unrestricted. Explicit c=1,3 anchors n₀=2 apply.

