# Repeated-shape Padé bounds in growing degree, without an unramified-prime hypothesis

AI-assisted proof note, 23 Dec 2026. Separate mathematical audit passed; no human peer review or priority claim. This is a follow-on to the audited [repeated polynomial shapes](shifted-power-repeated-shape-pade-depth.md). It removes the discriminant and unique-prime assumptions from the local norm argument, gives an arbitrary-growing-degree theorem and explicit fixed-depth resonance alternatives, and extends the one-identity argument to a moderate growing degree. No arbitrary singleton owner has been proved to obey these shapes.

## Statements

Fix c odd signed, |c|>1, a positive integer s, and 0<λ≤1/s. Let k→∞, Y=2^k, L=k log2. Take any moving primitive irreducible F∈Z[T] with positive leading A, nonzero constant C, degree d=d(k)≥2 (not necessarily bounded). Put α a root, β=Aα, a=log A, b=log max(1,max_i|β_i|), B=Σ_i log^+|β_i|. Assume only a+b=o(L). Suppose p is a genuine prime with
   log p ≥ λ d L, p^s|F(Y), p^E|2^N+c ≠0, E≥2.
Define e=ceil(E/s), q=floor(N/k), t=N−qk. As before, local residue depth e rather than E suffices, even if p ramifies.

**Growing-depth unrestricted-degree theorem.** If E→∞, λ>1/(2s), and log(2+N/(k e))=o(L), then
 (2λE−e) k²log2≤(1+o(1))N(a+b),
 (2λE−e) k²log2≤(1+o(1))N(a+2B/d).
No further restriction on d or the discriminant or parity of F.

**Fixed-depth arbitrary-degree theorem.** If E,s fixed, log(2N)=o(L), and 2λE>e, then any fixed-relative-margin violation of either preceding inequality forces F to divide one of finitely many explicit Padé-resonance polynomials R_(j,ν) in §2 (at most 2e choices, j=q or q+1, ν=0,...,e−1). At e=1 these are exactly the earlier binomial resonances. If e≥2, one has in addition the slightly weaker but unconditional inequalities
 (2λE−e−1) k²log2≤(1+o(1))N(a+b),
 (2λE−e−1) k²log2≤(1+o(1))N(a+2B/d)
whenever the coefficient on the left is positive. No parity or degree bound is needed. At e=1 retain the exact binomial resonance alternative, not this two-identity exclusion.

**Fixed-depth sharp theorem in arbitrary degree for a shift with an exact valuation-one odd prime.** If e≥2 and there exists an odd ℓ with vℓ(c)=1 (in particular c=3, or any odd squarefree |c|>1), then the original sharp coefficient 2λE−e holds for arbitrary d and all endpoints, with neither subtraction of one nor the following moderate-degree assumptions. The proof uses the common Padé content and a single Newton face (§5).

**Fixed-depth moderate-growing-degree sharpened theorem.** Suppose e≥2 and, in addition, v₂(C)=o(k). Set D0 equal to the denominator of (v₂(C)−v₂(A))/d in lowest terms, so D0|d. If
   d^5 D0 (log(2N))^3 log(2d) = o(L),
both original sharp inequalities (without subtracting one) hold, with no exact-identity exception. In particular, for N polynomially bounded in k, any d≤k^(1/6−ε) works when v₂(C)=o(k), and any d≤k^(1/5−ε) when A,C odd. The degree restriction is from the explicit complex logarithmic-form estimate, not from any unproven degree-uniform Kronecker gap.

All coefficients in these inequalities are explicit asymptotic thresholds, not claims of uniformity when λ approaches its boundary. As before the self-value polynomial at e=1 is a permissible exact resonance.

## 1. Summing local depth over all residue degrees

β is integral with monic polynomial A^(d−1)F(T/A), π=AY−β, N_K/Q π=A^(d−1)F(Y). Since a=o(L), p∤A and p is odd eventually. For every prime ideal P over p dividing π, β≡AY is a local unit. Write v_P for the normalized integral ideal valuation, f_P for residue degree, g_P for ramification index. Then z=−π/β=1−Y/α has v_P(z)=v_P(π)>0.

Use the same integral Padé polynomials Pν,Qν of order e=m+ν+1 as in the repeated-shape theorem, and the same homogeneous Jν for j=q or q+1 (Δ=jk−N, U=2^max(Δ,0), V=2^max(−Δ,0)). The actual divisibility of the rational expression 2^N+c holds to valuation E g_P, while the Padé remainder vanishes to valuation e v_P(π). All homogeneous denominator clearing at P uses units. Thus
   v_P(Jν) ≥ min(E g_P, e v_P(π)) ≥ min(E,e v_P(π)).
If Jν≠0, its rational norm has p-valuation ≥Σ_{P|π} f_P min(E,e v_P(π)). For nonnegative integers v and positive integral f, this sum is at least min(E,e Σ f_P v_P(π)): if any e v_P≥E its contribution alone is ≥E, otherwise sum all the e f_P v_P. Since Σ f_P v_P(π)=v_p(Normπ)≥s and e s≥E, the norm has p-valuation ≥E. Hence |Norm Jν|≥p^E≥exp(λ d E L). This proof does not use p∤Disc(F), unique P, or unramified splitting.

As always, N/k≥λ d E−o(1) from actual size, and when 2λE>e (uniform proportional margin in growing E) d≥2 ensures j≥e−1. The binomial boundary j=m=e−1,ν=0 gives full Pν=(1−z)^j, so exact homogeneous equality would imply −c=2^N and is impossible. All other choices have j>m and true polynomial degrees, Pν(1)≠0, Qν(1)>0.

## 2. Fixed-depth resonance and two-identity loss-one bounds

For E fixed, binomial Padé coefficient heights O_E(log(2N))=o(L). The same per-embedding upper bounds as in the repeated-shape theorem are uniform in d: for x=qa/L, y_i=q log^+|β_i|/L, y=qb/L, u=t/k, the two term heights of the homogeneous Jν divided by L are bounded by
 floor: x+ν+o(1), y_i+e−1−ν+u+o(1);
 ceil:  x+ν+1−u+o(1), y_i+e−1−ν+o(1).
All error terms are uniform in i because a+b=o(L), degree e fixed, and log N=o(L). The same intervals and balanced choice from §3 of the repeated-shape proof give one Jν=0 under a strict violation of the original sharp coefficient 2λE−e. The norm lower bound in §1 is the only local input.

Exact equality yields
  (−c)2^Δ Qν(z) = α^j Pν(z), z=1−Y/α.
Clearing denominators in α and any fixed dyadic scalar from Δ gives a polynomial in T divisible by irreducible F:
 R_(j,ν)(T)=(-c)2^Δ Σ_{l=0}^ν q_l T^(ν−l)(T−Y)^l
            − T^(j+ν−m) Σ_{l=0}^m p_l T^(m−l)(T−Y)^l.
It is nonzero: the leading coefficient of the first summation is proportional to Qν(1)≠0 and the second to Pν(1)≠0; their degrees are ν and j+ν, distinct (j≥1). Its degree is j+ν. At T=Y, Pν(0)=Qν(0)=binom(e−1,m), and R_(j,ν)(Y)=−2^Δ binom(e−1,m)Y^ν (2^N+c), i.e. an exact multiple of the actual row after clearing the dyadic denominator. For e=1 this is the earlier binomial. This resonance statement is valid at arbitrary degree; it doesn't pretend the shared-shape polynomial is independent if its factor comes from this list.

To get unconditional exclusion with one additional unit of slack, require x+y≤2λE−e−1−η. The same floor and ceiling intervals are
 (y+e−1+u−λE+δ, λE−x−δ), (y+e−1−λE+δ, λE−x−1+u−δ),
with 0<δ<η/4. They overlap, and their union now has length strictly greater than two, so contains at least two *different* integers ν, both in 0,...,e−1 because λE≤e. Each chosen integer has a floor or ceiling identity with strict norm-height slack. This gives two exact equalities, possibly at different j's.

For the second inequality, impose x+(2/d)Σ y_i≤2λE−e−1−η and put v=(e−x)/2. For base bound (e+x)/2+1/2, permissible ν for floor range [v−3/2+u,v+1/2] and for ceiling [v−3/2,v−1/2+u]. The overlapping union [v−3/2,v+1/2] has length two, is above −1 (since v≥(1+η)/2), and upper endpoint <e for e≥2. Thus choose two different integer ν's in [0,e−1], each with appropriate floor or ceiling. Both base term heights are at most (e+x+1)/2; summing log norm adds at most Σ y_i and o(d), giving strict margin below λ d E L. Again obtain two exact identities.

Two different ν at the same j are incompatible: cross polynomial Pν Qν'−Pν'Qν has distinct product degrees e−1+(ν'−ν) and e−1−(ν'−ν), hence is nonzero. If j differ (floor and ceiling), the second exact ratio must be (1−z) times the first because 2^k/α=1−z. Cross polynomial P_(j+1,ν') Q_(j,ν)−(1−z) P_(j,ν) Q_(j+1,ν') has degrees e−1+ν−ν' and e+ν'−ν, distinct because equality would force 2(ν−ν')=1. Thus nonzero also. Both cross polynomials have degree O_E(1) and integer coefficients polynomially bounded in N. Their roots have modulus polynomially bounded in N by Cauchy, whereas each complex z_i=1−Y/α_i has modulus exp((1−o(1))L). Since logN=o(L), no common exact identity is possible. This proves the loss-one statements for *all* degrees and endpoints, using neither logarithmic forms nor regulator/class number estimates.

## 3. Growing depth proof

For E→∞, e=E/s+O(1), λ>1/(2s), and the hypothesis log(2+N/(k e))=o(L). The coefficient 1-norm logs are O(e log(2+q/e))=o(EL) by the elementary binomial upper bound; likewise all homogeneous extra powers cost O(e(a+b))=o(EL), and the floor's t contribution is O(L)=o(EL). These estimates remain uniform in every conjugate, irrespective of d. A fixed-relative-margin violation gives x+y≤2λE−e−θE or x+(2/d)Σ y_i≤2λE−e−θE for fixed θ>0.

In first case choose adjacent integer ν,ν+1 near y+e−λE+θE/3, interior at proportional distance from endpoints (λE≤e). Then x+ν and y+e−1−ν are both below λE by proportional slack. For second choose adjacent ν near (e−x)/2; x≤2λE−e−θE≤e−θE gives interior margin; the per-embedding bound on the larger term is (e+x)/2+y_i+o(E). Both norms are strictly below exp(λ d E L) unless zero. Thus both exact equalities at same floor j hold. Adjacent Padé cross determinant is nonzero constant times z^e by congruence and exact degrees, impossible at z≠0. This proves both sharp bounds without any dependence on d, no fixed-degree cyclotomic gap or positivity argument: log(q/e)=o(L) was explicitly assumed.

## 4. Moderate growing degree and explicit height dependence

Suppose E fixed and e≥2, v₂(C)=o(k), and the degree/log bound stated above. It in particular implies logN=o(L). If an original bound fails, §2 produces a single exact equality. The parity-free arithmetic rigidity steps of the audited moving-polynomial proof are uniform in d as follows.

At every odd place ℓ each conjugate with vℓ(α)<0 obeys −vℓ(α)≤vℓ(Pν(1)), by integrality of z and proximity to 1; vℓ(α)>0 obeys vℓ(α)≤vℓ(c qν) by reducing the homogenized Q* to its leading term. These estimates are exactly as in fixed degree, h=j+ν−m≥1. The Gauss norm for primitive F gives
 A_odd | |Pν(1)|^d, |C|_odd | |c qν|^d.
Here odd part means stripping the entire power of 2. Although d grows, Pν(1),qν are nonzero integers of size (2N)^O_E(1), so the *d-th roots* of odd endpoint heights are polynomial in N.

At 2, the primitive Gauss identities for valuations bound every normalized conjugate valuation between −v₂(A) and v₂(C); both are o(k) by hypothesis. Therefore v₂(z−1)=k−v₂(α)=(1−o(1))k, while valuations of the nonzero integers Pν(1),Qν(1) are O_E(log N)=o(k). Exact identity gives the same s₂=(Δ+v₂Qν(1)−v₂Pν(1))/j for every conjugate α, ds₂=v₂(C)−v₂(A) integral. Let γ=2^(−s₂) α (using positive real root of rational power of2). Its conjugates at 2 all valuation zero, odd valuations unchanged. Complex root moduli |α_i|^h are (1+o(1)) times a common number by leading expansion at exponentially large z_i, uniform in i because all Padé coefficient logs are o(L). Thus each |α_i| lies within factor 1+o(1) of (|C|/A)^(1/d), independently of d: take geometric mean of the multiplicative errors. It follows that each |γ_i| and its reciprocal is at most (2N)^O_E,c(1), by the odd endpoint bounds. At each odd ℓ, negative normalized valuations of every conjugate of γ are bounded by vℓ(Pν(1)); hence the normalized average finite-place contribution to absolute h(γ) is ≤log|Pν(1)|=O_E(log N), not multiplied by d or by number of places. The arch contribution has identical bound independent of d. Therefore h(γ)=O_E,c(log(2N)).

To keep field degree ≤d (not d²), do *not* use γ itself in the linear form. Let D0 denominator of s₂ in lowest terms, D0|d, and γ'=α^(D0)/2^(D0 s₂)=γ^(D0)∈K. Absolute height h(γ')=D0 h(γ)=O_E,c(D0 log(2N)); at the chosen complex embedding its principal logarithm absolute size is O_E,c(D0 log(2N)), since log modulus is bounded and phase ≤π. If s₂=0 then D0=1 (in particular odd endpoints).

As in fixed degree, R(z)=Pν(z)/[(p_m/qν)Qν(z)(z−1)^(m−ν)] not identically 1 since Pν(1),Qν(1)≠0 with m≠ν, and coprimality if equal. Its nonzero difference at z_i has size ≤exp(−(1−o(1))L) and cannot vanish by coefficient-size root bound. Exact expression is ±|c qν/p_m|·2^(Δ−k(m−ν)) α^(−h). Multiply a small nonzero principal complex logarithm by D0, then substitute γ':
 D0 log R(z_i)=D0 log|c qν/p_m|+
 [D0(Δ−k(m−ν))−hD0s₂] log2 −h log γ' + u log(−1),
with an integer branch adjustment u. All coefficients are integers O_E(D0 N²), including u by bounded phases and D0 factors, and d≤N eventually since N≥(λdE−o(1))k; hence log coefficient bound O(log N). Omit zero logarithms if needed, or choose fixed positive lower height parameters.

Apply Matveev Part II Corollary 2.3 (same primary checked source), with at most four logarithms in field degree at most d. The admissible A's can be chosen O_E,c(d log(2N)), O(d), O_E,c(d D0 log(2N)), O(1), respectively: last base −1 has height 0, log abs π. Their product is O_E,c(d³D0 log²(2N)). The outer factor d² and log(e d) and log(e B) give
 log|D0 log R(z_i)| ≥ −O_E,c(d^5 D0 (log(2N))^3 log(2d)).
Here B of Matveev can be bounded by a polynomial in N since d,D0≤N and chosen A ratios are polynomial, so log B=O(log N). The upper bound is −(1−o(1))L after the negligible log D0. Contradiction under the stated degree/log hypothesis. This proves fixed-depth sharp bounds in growing degree without implying anything about arbitrarily high v₂(C) outside the hypotheses.

All results concern a p repeated in a second short polynomial shape. The exact self-shape remains among e=1 binomial resonances at p²|2^N+c, so neither fixed-shift case is resolved. No human peer review or priority claim.

## 5. Sharp all-degree fixed-depth theorem from one Newton face

Assume E,s fixed, e≥2 and some odd ℓ has vℓ(c)=1. A violation of either sharp inequality gives one exact equality and F|R_(j,ν) as in §2. If d stays bounded on a subsequence, v₂(C)≤O_d(a+b+1)=o(k), and the degree-log hypothesis of §4 holds provided log³N=o(L), not merely log N=o(L). In fact the fixed-depth violation implies this stronger bound automatically for bounded degree: the cyclotomic F case is impossible by the bounded-degree rank-two order argument of the first proof (ord_p2≫log²p, but ord_p2≤O_d(k)). Noncyclotomic a+b,a+2B/d are uniformly bounded below positively in fixed degree by elementary finiteness/Kronecker. Thus N=O_d,E(k²) under violation and log N=O(log k), as required. Hence d bounded yields a contradiction from the fixed-degree Matveev proof.

Consider instead d→∞ and therefore j→∞, since actual size enforces N/k≥λ d E−o(1) and j differs from N/k by at most one. Fixed e means j≫e. The following Padé content observation removes *all* binomial coefficient divisibility issues. Let g_P,g_Q be the positive integer gcds of coefficients of Pν,Qν. The congruence Qν(z)(1−z)^j≡Pν(z) mod z^e and integral coefficients, with both degrees <e, give g_Q|g_P. Multiplying by the integral formal series (1−z)^(-j) gives Qν(z)≡Pν(z)(1−z)^(-j) mod z^e, hence g_P|g_Q. Therefore they have exactly equal content. Divide Pν,Qν by this common content, after already forcing J=0, so no required prime divisibility is lost. In fact the normalized pair still has the same Padé congruence over Z: every coefficient of the difference is a multiple of the common content, and the first e coefficients were exactly zero; division leaves an integral polynomial divisible by z^e. Thus one could also reconstruct J from the primitive pair from the outset. The exact equality and rational R divisor are unchanged. The resulting polynomials are primitive at every rational prime. In particular after homogenization
 Q_h(T)=T^ν Qν((T−Y)/T),    P_h(T)=T^m Pν((T−Y)/T)
are each primitive at ℓ: the linear substitution (T,S)↦(T−YS,T) has determinant Y, an ℓ-unit since ℓ odd, so invertible on homogeneous forms over the residue field. Thus neither homogeneous form is identically zero mod ℓ. This does not require Pν(0) to be an ℓ-unit.

The exact polynomial R(T)=(−c)2^Δ Q_h(T)−T^h P_h(T), h=j+ν−m, has two disjoint coefficient blocks because j>m. (If Δ<0, clear powers of2; they are ℓ-units and change no valuations.) Low degrees 0..ν have all coefficient ℓ-valuations ≥1, some exactly 1 from Q_h's primitivity and vℓ(c)=1. High degrees h..h+m=j+ν have all ≥0, some exactly 0. Let i_0 be the earliest low index of valuation one and i_1 the earliest high index of valuation zero. Their gap g=i_1−i_0≥h−ν=j−m→∞. The segment from (i_0,1) to (i_1,0) is an actual lower Newton polygon face: between these indices, every nonzero coefficient has integer valuation ≥1 (the intervening gap may have no coefficients), hence lies on or above the line; right of i_1 all valuations ≥0; earlier low coefficients have valuation ≥2 and the extrapolated line has height at most 1+ν/g<2 for large j, so also lie above it. The line slope is −1/g in lowest terms. Newton polygon theory gives exactly g roots, counted with multiplicity in the algebraic closure of Q_ℓ, of rational normalized valuation 1/g. Any irreducible local factor containing one such root has degree at least g, because the denominator g divides the local ramification index, itself bounded by that degree. Thus there is one factor over Q_ℓ of degree exactly g accounting for the full face. Consequently there is an irreducible rational factor containing that local factor of degree at least g; all other rational factors together have degrees at most
  deg R−g = j+ν−g ≤ m+ν=e−1.
Since the moving irreducible F|R has d→∞ while e fixed, it must be that large carrier factor, and d≥g≥j−m. But actual p^E≤2^N+|c| and log p≥λ dL yield λE d≤N/k+o(1)=j+O(1). With λE>e/2≥1 and d≥j−m=j−O_E(1), this is impossible for growing j. Hence the original sharp thresholds hold in arbitrary degree, no 2-adic endpoint restriction and no weakening by one, for c with an exact valuation-one odd prime.

This argument also handles an odd ℓ with vℓ(c)=r>1 provided j≫e fixed and λE>r: earliest low valuation r and earliest high 0 define a face with vertical drop r and gap g≥j−m. The face remains valid: earlier low coefficients have valuation ≥r+1 while line extrapolation adds at most rν/g=o(1); other low coefficients are ≥r above line, and high coefficients before the first valuation-zero index are ≥1 while the line there is at most rm/g=o(1). Its denominator g/gcd(g,r)≥g/r, but there can be multiple local factors and **F may belong to another rational factor on this face**, in which case still d≥g/r; all factors with no root on this face have total degree≤e−1. Then λE d≤j+O(1) contradicts λE>r for d→∞. The exact-val-one shift case is the important one and has no further coefficient condition. Neither theorem excludes the self-value's e=1 resonance.

As an arithmetic sanity check, integer coefficients were explicitly generated for E replaced by e=2,...,20, j=e,...,100, every ν=0,...,e−1; every pair had equal integer content. The proof of equal content is the truncated invertible binomial relation above, not the finite test.