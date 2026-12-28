# Higher-power divisors in fixed rational radix classes: optimized inverse-truncation slope

28 December 2026. AI-assisted research proof; no priority claim. Elementary effective slope and unconditional additive improvement, with a further explicitly conditional linear improvement. This is a result on genuine fixed-residue higher-power divisors, not arbitrary-residue squarefree infinitude.

## Theorems

Fix integers b≥2, a≥1, s≥1, r≠0, e≥2, and ε∈{−1,+1}, without any coprimality assumption. Suppose positive integers D,k,m,n satisfy
 sD=k b^m+r,  D^e | (b^n+εa)>0.
Write
 s_e=min_{j∈Z_{≥1}}(j+e/j),  S_e=e+s_e.
Then the following statements hold, uniformly in k and in the cofactor:
1. **Effective elementary bound:** n≥S_e m−O_{a,b,r,s,e}(1) for sufficiently large m, with effective constants and threshold.
2. **Unconditional additive gain:** if e≥3, n−S_e m→+∞ along all such hits with m→∞. This uses classical fixed-target S-adic approximation; no effective threshold claimed.
3. **Conditional numerical linear gain:** if e≥3, ordinary rational abc implies liminf_{m→∞} n/m≥S_e+1/6. This is a numerical conditional slope, not an effective endpoint threshold.
4. **Alternative conditional positive gain:** if e≥3, the separately named external effective single-point Subspace theorem via its moving inhomogeneous consequence in [the preceding conditional approximation proof](fermat-conditional-positive-gap-thirteen-halves.md) also implies n≥(S_e+δ_{a,b,r,s,e})m eventually for some δ>0. It is not an additional assumption for statement 3 and no numeric δ or independent verification of this theorem is claimed.

For e=3,4,5,6, the values S_e are 6.5,8,9.5,11 respectively; e+2√e+O(e^{-1/2}) in general. The e=2 bound here is weaker than prior sharp square-depth slopes in integral residue ±1. In statement 2 and 3, all minimizing j are at least2 because j=2 gives strictly smaller objective than j=1 for e>2. This proof treats arbitrary fixed signed rational residue r/s modulo b^m in the exact equation sD=k b^m+r; no primality of D and no ordinary-prime restriction.

## Exact inverse carry and exceptional truncation

Put X=b^m, Y=kX/r (signed rational), Q=(b^n+εa)/D^e positive integer, Q0=ε r^e Q/(a s^e). The normalized identity is
 (1+Y)^e Q0 = 1+ε b^n/a.
For each positive j use the fixed polynomial
 R_j(Y)=Σ_{i=0}^{j−1} (−1)^i binom(e+i−1,i)Y^i.
The exact integer polynomial P_j(T)=((1+T)^e R_j(T)−1)/T^j has degree e−1≥1 and nonzero constant term (−1)^{j+1} binom(e+j−1,j).

Fix J>s_e, e.g. J=e+2. All j≤J+1 will use the same denominator C=a s^e |r|^{J+e}. Both Q0 and R_j have denominators dividing C. If n≥jm, then for each prime ℓ|b and large m, v_ℓ(Y)>0 and 1+Y is an ℓ-adic unit. Exact subtraction gives
 Q0−R_j(Y) = [ε b^n/a−Y^j P_j(Y)]/(1+Y)^e,
 v_ℓ(Q0−R_j(Y))≥j v_ℓ(X)−max(v_ℓ(a),(j+e−1)v_ℓ(r)).
Here all polynomial coefficients are integers; the largest possible denominator loss comes from degree j+e−1 in Y. Multiplying by C clears the rational denominator and compensates for this loss, hence
 Q0−R_j(Y) ∈ (X^j/C) Z.                                  (1)
This direct localization argument is why no gcd assumption on a,r,s,b is required. It remains valid for j≤J+1 since j+e−1≤J+e.

The exceptional equality Q0=R_j(Y) is impossible for sufficiently large m, uniformly k and n. Define S_j(T)=r^{e−1}P_j(T/r), a fixed integer polynomial of degree e−1 and nonzero constant term. Exact equality would give
 r^{j+e−1} b^n = ε a (kX)^j S_j(kX).
Thus S_j(kX) is a nonzero integer with all prime factors in the finite support of br. For ℓ|b, v_ℓ(kX)→∞ uniformly k, so for large m exact v_ℓ(S_j(kX))=v_ℓ(S_j(0)), independent of k. For ℓ|r but ℓ∤b, the displayed integer equality gives v_ℓ(S_j(kX))≤(j+e−1)v_ℓ(r). Therefore |S_j(kX)| is uniformly bounded, contrary to polynomial growth at kX≥X→∞. The contradiction is effective for a finite list j≤J+1.

## Uniform optimized elementary slope

Choose fixed λ>0 sufficiently small that λ Σ_{i=0}^{J} binom(e+i−1,i)≤1/(4C). Because |Y|≤kX and kX≥1, for j≥2 with k^{j−1}≤λX,
 |R_j(Y)|≤Σ_{i<j} binom(e+i−1,i)(kX)^{j−1}≤X^j/(4C).
Also R_1=1≤X/(4C) for large X. We may admit n≥jm inductively for all such eligible j, and prove
 |Q0|≥3X^j/(4C).                                        (2)
Indeed for j=1, D=(kX+r)/s≥kX/(2s) for large X and D^e≤b^n+εa force n≥m since e≥2. Then (1), exceptional exclusion and |R_1| small prove (2). If eligible j+1, all earlier j are eligible since k≥1; using (2) at j gives with fixed positive constant C0
 b^n+εa=D^e Q≥ C0 k^e X^{e+j}.
This forces n≥(j+1)m for large X (the margin e−1≥1). Apply (1) and exceptional exclusion at j+1. This proves induction.

Choose largest j≤J with j=1 or k^{j−1}≤λX. If j=J, then N=b^n+εa≥C0 X^{e+J}, already stronger than X^{S_e} since J>s_e. If j<J, then k^j>λX, so N≥C0 λ^{e/j} X^{e+j+e/j}≥C1 X^{S_e} with fixed C1>0 (finite j). Taking logarithms yields statement 1. All constants explicit in fixed polynomials and finite valuations; no ineffective analytic input.

## Unbounded additive gap at S_e, e≥3

Suppose n≤S_e m+K along an unbounded sequence, fixed K. The previous partition cannot choose j=J. Pass to fixed j<J. The lower exponent e+j+e/j must equal S_e, else the fixed excess contradicts growth. Thus j≥2, and the proof bounds k between positive constant multiples of X^{1/j}. It gives |Q0|≥C2 X^j and |Q0|≤C3 X^j (the latter from N≪X^{S_e}, D≥kX/(2s)). Also n≥(j+1)m from the same induction-size inequality, since N≥C0 X^{e+j} and e≥2.

Use one additional inverse term by (1):
 Q0=R_j(Y)+c_j k^j X^j+A X^{j+1}, c_j=(−1)^j binom(e+j−1,j)/r^j≠0, A∈(1/C)Z.
Here |R_j(Y)|/X^j=O(k^{j−1}/X)=O(X^{-1/j}), and
 c_j k^j+A X = Q0/X^j−R_j(Y)/X^j=O(1).
Since k^j≈X, A is bounded and nonzero for large X. Both A and c_j k^j+A X lie in a fixed-denominator rational lattice, hence pass to fixed values. We obtain
 k^j=λ0 X+μ
with fixed rationals λ0>0 and μ (nonzero, since otherwise Q0=R_j(Y) exactly).

Let T=b^{floor(m/j)} and fix m mod j =r0 by subsequence. The fixed algebraic number α=(λ0 b^{r0})^{1/j}>0 satisfies
 |k−αT|=O(T^{-(j−1)}).
Since T is supported on the fixed prime set of b and j≥2, the classical fixed-target S-adic Subspace theorem gives k=αT on an infinite subsequence. For completeness, apply it directly to the primitive integer vector (T,k,1), Arch forms k−αT,T,1 and coordinate forms at primes dividing b; their unnormalized S-product is O(T^{-(j−1)}) and height ≍T. A fixed rational relation AT+Bk+C'=0 holds on an infinite subsequence; B≠0, and the approximation forces α=−A/B, C'=0 and exact equality. Therefore μ=0, contradiction to exceptional exclusion Q0=R_j(Y). Statement 2 follows. This argument does not handle e=2, for which j=1 may minimize, and does not assert a finite number of hits when m stays bounded.

## Conditional strict linear gain, e≥3

Precisely assume the following named moving inhomogeneous consequence of the external effective single-point Subspace theorem (linked above): for T→∞ a positive integer supported on a fixed finite set of primes, integer x, real algebraic α≠0,β with bounded degrees and heights h(α)+h(β)=o(log T), if |x−αT−β|≤T^{-ε0} for some fixed ε0>0 then eventually α,β are rational and x=αT+β exactly. This is conditional, not a claim about the classical ineffective theorem for varying fields. The input proof uses dimension-three selected frames, field normal closure and discriminant bound, normalized height estimates and a small-height linear relation from the externally described effective theorem. In our use β=0 throughout.

If no strict linear gain held, by statement 1 there would be a sequence of hits with m→∞ and n/m→S_e. Use the same finite j partition; only minimizing j≥2 can occur on any infinite subsequence. Then k=X^{1/j+o(1)} with k≥const X^{1/j}, and |Q0|=X^{j+o(1)}. Again n≥(j+1)m eventually. The one-extra-term identity above now gives A and c_j k^j+A X in fixed-denominator lattices of magnitude X^{o(1)} (since Q0/X^j=X^{o(1)}, R_j(Y)/X^j=X^{-1/j+o(1)}). Therefore
 k^j=λ0 X+μ
with moving rational λ0,μ of logarithmic heights o(log X), λ0 bounded below by a positive constant since k^j≥const X and μ subpower. With T=b^{floor(m/j)} and m mod j=r0 fixed, define α=(λ0 b^{r0})^{1/j}>0, degree≤j and h(α)=o(log T). By factorization of the difference of positive jth powers, k,αT≥const T imply
 |k−αT|≤T^{-(j−1)+o(1)}.
This is a fixed negative power of T, because j≥2. Apply the named moving lemma with β=0. It gives exact equality k=αT, hence μ=0 and Q0=R_j(Y), impossible. No sequence approaching S_e can exist conditional on the named input; thus some δ>0 exists as asserted.

## Scope

The optimizing slope and additive gain are unconditional. The extra positive linear gain is conditional on the specifically named external effective result and has no explicit numerical value. The main statements initially fix the rational residue r/s and e,a,b; the extensions below state moving-depth and moving-residue conditions explicitly. no arbitrary-residue ordinary square-owner exclusion or fixed-shift squarefree-infinitude theorem is implied. The argument is independent of previously studied deep-square carry polynomials and uses only elementary inverse truncation plus, for improvements, one-dimensional algebraic approximation expressed in the fixed three-coordinate Subspace theorem.

## Alternative numerical conditional gain via ordinary rational abc

A simpler conditional argument gives an explicit universal additional slope of 1/10 for every fixed e≥3, using only the conventional rational abc conjecture at exponent 1+1/4. It is independent of the named effective Subspace input above. Suppose, to the contrary, n≤(S_e+δ)m on an unbounded sequence, with δ=1/10. Choose j by the same finite partition. For large X, j≠J (our choice J=e+2 gives J−s_e≥1). Necessarily j+e/j≤s_e+δ. In particular 2≤j≤e−1: if j=1 or j≥e, the objective is at least e+1; but s_e≤2+e/2, with gap e/2−1≥1/2.

The prior size estimates now imply
 k≤C0 X^{1/j+δ/e}, |Q0|≤C1 X^{j+δ}, k≥C2 X^{1/j}.
One additional inverse term again yields k^j=λ0 X+μ with fixed-denominator rationals λ0,μ, λ0≥C3>0. More precisely, λ0=−A/c_j, μ=(Q0/X^j−R_j(Y)/X^j)/c_j, so
 |λ0|≪X^{jδ/e}, 0<|μ|≪X^δ.
Indeed |R_j(Y)|/X^j≪X^{-1/j+(j−1)δ/e}≤X^δ using j≤e−1; μ nonzero by exceptional exclusion. The bound on λ0 follows from k^j/X and μ/X. Clear fixed denominators to obtain A0 k^j=B0 X+C0' with a fixed nonzero integer A0 and moving integers B0,C0', each nonzero and bounded respectively by O(X^{jδ/e}), O(X^δ).

Divide the signed triple (A0 k^j,B0 X,C0') by its common gcd, which is at most |C0'|≪X^δ. The primitive triple has maximum absolute value ≫X^{1−δ} since |B0|≥1. Its radical is at most rad(A0 b) k |B0 C0'|, hence ≪X^{1/j+δ(1+(j+1)/e)}≤X^{1/2+2δ}. Ordinary abc with exponent 5/4 then bounds the primitive maximum by O(X^{5/8+(5/2)δ}). At δ=1/10 this is exponent 7/8=.875, smaller than lower exponent 9/10=.9, contradiction.

Thus **conditional on conventional rational abc, n>(S_e+1/10)m for all sufficiently large m** in every fixed rational residue class and fixed signed shift above, for each e≥3. The coefficient gain is numerical but the threshold depends on the conjectural constant. No need for full effective abc, a uniform moving-field theorem, or a separate prime-power base restriction. This result is conditional only.

**Sharper conditional coefficient (supersedes the numerical 1/10):** the same abc argument proves liminf n/m≥S_e+1/6 uniformly in all fixed e≥3. Indeed take any fixed 0<δ<1/6. The partition still gives 2≤j≤e−1 because its gap from j=1 or j≥e is ≥1/2. The primitive maximum exponent 1−δ is strictly greater than 1/2+2δ since δ<1/6. Choose the ordinary abc exponent 1+ε with ε>0 small enough that (1+ε)(1/2+2δ)<1−δ. Then the same contradiction applies. Thus, conditional on conventional abc for every positive ε, there are no such sequences with n≤(S_e+δ)m for any δ<1/6, giving the stated liminf (not an endpoint-effective bound). More precisely, for a fixed eligible j the admissible δ satisfies 1−δ>1/j+δ(1+(j+1)/e); optimize over all j with j+e/j≤s_e+δ to strengthen individual e. The moving-M inference remains a separate alternative named hypothesis, not an additional assumption required by the abc result.
## Uniform moving-depth corollary (elementary)

Keep a,b,r,s fixed, but permit integer depth e=e(m)→∞ with e=o(m). Along genuine hits as above,
 n ≥ e m + (2−o(1))√e m.
More quantitatively, n≥e m+2√e m−O_{a,b,r,s}(e^{3/2}), once e/m is sufficiently small and m sufficiently large. This is unconditional and effective, with no analytic input. It concerns growing depths in a fixed rational residue class, not arbitrary residues.

Choose J=ceil(3√e) and C=a s^e |r|^{J+e}. Uniformly for j≤J+1, C=exp(O(e)), and coefficients of R_j(T), P_j(T), S_j(T) as defined earlier are bounded by exp(O(e)). To see this, binomial coefficients with tops e+O(√e) are ≤2^{e+O(√e)}; summing/convolving ≤O(e+J) terms and multiplying by powers of fixed |r| up to e−1 preserves exp(O(e)). The nonzero integer constant term S_j(0) satisfies log|S_j(0)|=O(e). For ℓ|b, v_ℓ(X)≫m≫e, so exact valuation of S_j(kX) equals that of S_j(0), O(e), uniformly k. For primes dividing r but not b, the exceptional equality likewise limits their valuations to O(e+J)=O(e). Since support br fixed, an exceptional truncation would give |S_j(kX)|≤exp(O(e)). However S_j has degree e−1 and nonzero integer leading coefficient; at T=kX≥X=exp(Θ(m)), the sum of all lower terms relative to the leading term is bounded by exp(O(e))/(X−1)=o(1). Thus |S_j(kX)|≥X^{e−1}/2, contradiction. This verifies uniform exclusion for all j≤J+1.

Choose λ>0 by earlier finite sum formula, now with log(1/λ)=O(e) and λX→∞. The carry congruence (1) remains valid since v_ℓ(X)>v_ℓ(r) uniformly. The inductive bound (2) gives
 N=b^n+εa ≥ exp(−O(e)) k^e X^{e+j}.
Admission n≥(j+1)m remains true because e≥2 and the loss O(e) is smaller than (e−1)log X. Base admission n≥m follows as before. The constants in O(e) depend only on fixed a,b,r,s, not changing j,e,k.

Choose largest eligible j≤J. If j=J, the last lower bound directly gives n≥(e+J)m−O(e), stronger than the claimed correction. Otherwise k^j>λX. Writing L=log X=m log b, we obtain
 log N ≥ eL+jL+(e/j)(L−O(e))−O(e)
       ≥ eL+2√[eL(L−O(e))]−O(e).
The second inequality is arithmetic-geometric mean, valid for e/m sufficiently small. Because e=o(m), the square root equals √e L−O(e^{3/2}). Taking base-b logs and absorbing the fixed ±a contribution proves the assertion. No unproved distribution result or fixed-degree approximation theorem was used in this moving-depth result.

### Wider growing-depth range for unit residues

When r=±1 and s=1, the same unconditional correction holds under the weaker condition √e log(e+2)=o(m), i.e. allowing e=o(m²/log² m) as e→∞. In this case the quantitative bound is
 n≥e m+2√e m−O_{a,b}(e log(e+2)).
No coprimality of a,b needed.

Now C=a is fixed, and the coefficient sum in R_j for j≤J+1=ceil(3√e)+1 has logarithm O(√e log(e+2)), as each binomial coefficient with lower index at most J is ≤(e+J)^J. Thus choose λ with log(1/λ)=O(√e log(e+2))=o(m). The exceptional polynomial P_j has constant-term logarithm O(√e log(e+2)), so for ℓ|b the same exact valuations hold uniformly since v_ℓ(X)≫m. Any exceptional value is therefore bounded by exp(O(√e log(e+2))). To bound P_j at large signed T=kX/r without needing coefficient bounds exponential in e, note the binomial coefficients in R_j are nondecreasing with i for e≥2. The top term dominates:
 |R_j(T)|≥|T|^{j−1}(1−Σ_{h≥1}|T|^{-h})≥|T|^{j−1}/2
for |T|≥3. Consequently
 |P_j(T)|≥(1−1/|T|)^e |T|^{e−1}/2−|T|^{-j}≥X^{e−1}/4
for large m, since e/X→0 under the stated range. This contradicts the bounded b-smooth exceptional value uniformly.

Also D^e=(kX±1)^e≥(kX)^e exp(−2e/X)≥(kX)^e/2 for large m. The carry and induction therefore give N≥const_a k^e X^{e+j} without a loss exponential in e. Partition with J=ceil(3√e), and if j<J optimize
 log N≥eL+jL+(e/j)(L−O(√e log(e+2)))−O(1)
      ≥eL+2√[eL(L−O(√e log(e+2)))]−O(1).
This is eL+2√e L−O(e log(e+2)), proving the stated wider-range bound. The j=J branch is stronger as before.

## Moving subheight rational residues, fixed depth

Fix e≥2, a,b, but let signed r≠0 and s≥1 vary with m subject to log(|r|s)=o(m). Suppose sD=kX+r and D^e|b^n+εa>0 as above. Then unconditionally liminf n/m≥S_e. If e≥3, the ordinary abc conditional liminf≥S_e+1/6 remains valid; the named moving-M conditional strict gain also remains valid (in the sense that no sequence with these subheight assumptions can approach S_e). The unconditional additive gap is not asserted for varying residues.

Indeed use the same fixed integer J>s_e. The denominator C=a s^e |r|^{J+e}=X^{o(1)}, and λ chosen as before is X^{-o(1)}, so λX→∞. The valuation bounds in (1) are unchanged; for ℓ|b the constant-term valuation of S_j is O(log|r|+1)=o(log X), ensuring exact valuation at kX. Primes dividing r but not b contribute total logarithmic size at most (j+e−1)log|r|=o(log X) to the exceptional S_j(kX). Thus an exceptional value would have |S_j(kX)|≤X^{o(1)}. Its coefficients are X^{o(1)}, its degree e−1 is fixed, and its leading coefficient is a nonzero integer, so at kX≥X it has magnitude ≥X^{e−1}/2 for large X. This excludes exact truncation.

The carry induction and size estimate now give N≥k^e X^{e+j-o(1)} (D≥kX/(2s) since |r|=X^{o(1)}). Admission n≥(j+1)m works as e−1≥1; base n≥m holds as D^e≥X^{e-o(1)}. The finite partition therefore yields n/m≥S_e-o(1).

For the abc argument with δ<1/6, choose j as above, so j+e/j≤s_e+δ, 2≤j≤e−1. The estimates become k≤X^{1/j+δ/e+o(1)}, |Q0|≤X^{j+δ+o(1)}, and k^j≥X^{1-o(1)}. The one-extra-term identity gives k^j=λ0 X+μ with denominators X^{o(1)}, λ0>0, λ0≤X^{jδ/e+o(1)}, and 0<|μ|≤X^{δ+o(1)}; the coefficient c_j includes r^{-j}=X^{-o(1)} and hence causes only a subpower loss. Clearing denominators yields an integer triple A0 k^j=B0 X+C0' with A0 of size X^{o(1)}, B0,C0' of sizes ≤X^{jδ/e+o(1)}, X^{δ+o(1)} respectively. Divide by common gcd≤|C0'|; primitive maximum ≥X^{1−δ−o(1)}, radical ≤X^{1/2+2δ+o(1)}. The strict abc margin for δ<1/6 is unchanged.

For the alternative moving-M input, a hypothetical sequence n/m→S_e forces minimizing j≥2 and the same relation with h(λ0)+h(μ)=o(log X), λ0≥X^{-o(1)} (from k^j≥X^{1−o(1)}). With T=b^{floor(m/j)} and fixed residue class m mod j, both k and αT are ≥T^{1−o(1)}, with α=(λ0 b^{m mod j})^{1/j} of bounded degree and subheight. The same difference factorization gives |k−αT|≤T^{−(j−1)+o(1)}. The assumed moving lemma forces exact equality, hence μ=0, contradiction. This uses no fixed lower bound on λ0 beyond subpower. The abc conclusion is stronger because it supplies a numerical uniform liminf.
