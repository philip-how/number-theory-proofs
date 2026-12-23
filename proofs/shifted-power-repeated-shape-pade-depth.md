# Repeated-shape Padé depth and exact binomial resonance at actual shifted-power owners

AI-assisted proof note, 23 December 2026. A separate mathematical audit passed; no human peer review or priority claim. This extends the already audited moving-polynomial Padé theorem to a prime that occurs to prescribed depth in *another* polynomial value. It reaches the quarter-height threshold for a shared square at depth two and classifies the resonance at the half-height self-shape. It does not imply that an arbitrary actual square owner has such an independent polynomial representation.

## 1. Statement

Fix an odd signed integer c with |c|>1, a degree d≥2, a positive integer s≥1, and 0<λ≤1/s. Along any sequence k→∞, put Y=2^k, L=k log2. Let F∈Z[T] be moving primitive irreducible of degree d, positive leading A and nonzero constant C, α a root and β=Aα. As before set a=log A, b=log max(1,max_i|β_i|), B=Σ_i log^+|β_i|, where the i run over the d conjugates. Assume a+b=o(L). Suppose p is a prime with
    log p≥λ dL,    p^s | F(Y),    p^E | 2^N+c ≠0, E≥2.
Put e=ceil(E/s). Assume 2λE>e, and if E→∞ impose λ>1/(2s) so the margin is proportional to E. (For constant E this condition is simply 2λE>ceil(E/s); for mixed sequences use subsequences.)

If e≥2, then along this sequence
    (2λE−e) k² log2 ≤ (1+o(1)) N(a+b),
    (2λE−e) k² log2 ≤ (1+o(1)) N(a+2B/d).
If e=1, the same inequalities hold except on the exact binomial-resonant representations specified below; a more precise resultant bound given in §5 applies even without shortness or irreducibility. At e=1 the exceptional polynomial F necessarily divides one of the two binomials
    G_0(T)=2^t T^q+c,
    G_1(T)=T^(q+1)+c 2^(k−t),
where q=floor(N/k), t=N−qk. More precisely, any fixed-margin violation of either inequality yields this divisibility (the chosen floor or ceiling produces the corresponding G). Since G_0(Y)=2^N+c and G_1(Y)=2^(k−t)(2^N+c), these are genuine self-shape resonances, not approximate arithmetic simplifications.

For s=1 this gives the previously unposted λ>1/2 large-factor extension of the moving-polynomial proof. For s=E=2 it gives threshold λ>1/4. In particular if N/k is bounded, every true large shared square in a fixed-degree short polynomial value at log p>(d/4+δ)L comes from an exact binomial factor. The quarter-height threshold is lower than the half-height self-shape, but self-shape is exactly the resonance allowed.

## 2. Genuine prime-ideal depth

β is an algebraic integer with monic irreducible polynomial H(T)=A^(d−1)F(T/A). Its conjugates β_i have maximum modulus exp(b), so H's coefficient heights and the nonzero discriminant Disc(H)=∏_{i<j}(β_i−β_j)^2 have logarithmic magnitude O_d(a+b+1)=o(L). Hence p∤A Disc(H) eventually. The residue AY is a simple root of H modulo p because H(AY)=A^(d−1)F(Y). Since p∤Disc(H), p does not divide the index of Z[β] in the maximal order, and Dedekind factorization gives a unique degree-one unramified prime ideal P above p containing π=AY−β. Every other prime ideal above p has β different from AY in its residue field, hence does not divide π. Norm π=A^(d−1)F(Y), so v_P(π)=v_p(F(Y))≥s, norm P=p. Moreover β is a unit at P since β≡AY≠0. Consequently z=−π/β=1−Y/α has v_P(z)≥s.

Let j=q or q+1, Δ=jk−N, U=2^max(Δ,0), V=2^max(−Δ,0). For m+ν=e−1 use the integral Padé polynomials from the audited affine/moving-polynomial proof:
 Qν(z)=Σ_{l=0}^ν binom(m+ν−l,m) binom(j−m+l−1,l) z^l,
 Pν(z)=Σ_{l=0}^m (−1)^l binom(m+ν−l,ν) binom(j+ν,l) z^l.
When j>m, both have exact indicated degrees, nonzero constants and Pν(1)=(−1)^m binom(j−1,m), Qν(1)>0. Their relation Qν(z)(1−z)^j ≡Pν(z) mod z^e now holds modulo P^(se), at least P^E; this is the key gain. Since p^E divides the genuine integer 2^N+c, the same homogeneous calculation as equation (2) of [moving polynomial Padé depth](shifted-power-moving-polynomial-pade-depth.md) gives the integral
 Jν=(−c) A^j U Q*(π) − V β^(j+ν−m) P*(π),
where Q*=β^ν Qν(−π/β), P*=β^m Pν(−π/β), divisible by P^E (note J involves only integral powers since j+ν−m≥0). A nonzero Jν therefore has |Norm Jν|≥p^E≥exp(λ d E L). No primality of F(Y)/p^s is assumed.

The elementary size p^E≤|2^N+c| implies N/k≥λ d E−o(1), whence q≥e−1 eventually under λE>e/2 and d≥2. (For fixed E, strict λdE>e ensures q≥e; for growing E this holds with proportional margin.) The potential boundary j=m=e−1,ν=0 is the full binomial P=(1−z)^j, Q=1. Were its homogeneous equality exact, division gives (−c)2^Δ=α^j(1−z)^j=Y^j, i.e. −c=2^N, impossible. Thus this boundary can also be admitted. If e=1 choose P=Q=1, no boundary problem because j≥1.

Cyclotomic F cannot occur at unbounded p: fixed degree allows only finitely many cyclotomic orders, hence ord_p(2)=O_d(k); the genuine supporting congruence (−c)∈〈2〉 modulo p and a rectangular box of 2^u(−c)^v integers of size <p/3 imply ord_p(2)≫_c(log p)^2, contradicting log p≥λ d L. Otherwise a+b,a+2B/d are bounded below positively in fixed degree: A>1 gives log2; for monic F, Kronecker's theorem and bounded-degree bounded-coefficient finiteness show a positive gap for log maximum root modulus outside the cyclotomic and zero-root cases.

## 3. Fixed depth and floor/ceiling choice

If E fixed, e fixed. A fixed-margin violation of either stated inequality implies N=O_{d,E,s,λ,c}(k²), hence all Padé coefficients (polynomial in j for fixed e) have log magnitude O(log N)=o(L). Set x=qa/L, y_i=q log^+|β_i|/L, y=qb/L, u=t/k. As in the audited moving-polynomial proof, the logarithmic height of the first term of Jν at embedding i, divided by L, is at most x+ν+o(1) for floor, x+ν+1−u+o(1) for ceiling; the corresponding second bounds are y_i+m+u+o(1) and y_i+m+o(1). Indeed all degree-e homogeneous β,π powers beyond the principal q exponent cost only e o(L), π_i has log height≤L+a+o(1), and a,b=o(L).

For first threshold violation x+y≤2λE−e−η (fixed η>0), choose δ∈(0,η/4). Floor permissible ν interval is
 (y+e−1+u−λE+δ, λE−x−δ),
ceiling interval
 (y+e−1−λE+δ, λE−x−1+u−δ).
They overlap and union has length 1+2λE−e−x−y−2δ>1. As λE≤E/s≤e, endpoints place every integer in union between 0 and e−1. At chosen ν and j both term heights are below (λE−δ+o(1))L in every embedding. Hence Jν=0 by its norm lower bound.

For second threshold violation x+(2/d)Σ_i y_i≤2λE−e−η, put v=(e−x)/2 and choose ν=floor(v) in [0,e−1]. Use floor if ν≥v−1+u, ceiling otherwise. Both base term heights ignoring y_i are at most (e+x)/2+o(1), while adding second's y_i to the maximum costs at most y_i. Thus
 log|Norm Jν|≤[d(e+x)/2+Σ_i y_i+o(1)] L
             ≤d(λE−η/2+o(1))L<E log p
if nonzero, contradiction. Again Jν=0.

In either case exact equality gives
 (−c) 2^Δ Qν(z)=α^j Pν(z),    z=1−Y/α.
If e=1, this IS α^j=−c2^Δ, and the irreducible F divides G_j as stated. If e≥2, except full binomial boundary already ruled out, j>m. The exact-equality contradiction of the published [moving-polynomial Padé proof §3](shifted-power-moving-polynomial-pade-depth.md) depends only on j,m,ν, q=O(k), coefficient size polynomial in N, a+b=o(L); it is unchanged when Padé order is e instead of E. To make explicit: at every odd-place root v_l(α)<0 implies −v_l(α)≤v_l(Pν(1)), because z≈1 locally; v_l(α)>0 implies v_l(α)≤v_l(c qν) by leading coefficient of homogeneous Q*, with h=j+ν−m≥1. Gauss norm gives the corresponding odd parts A_odd|Pν(1)^d, C_odd|(c qν)^d. At 2 all α_i have v_2(α_i)=o(k) since v_2(A),v_2(C)≤o(k); then z−1 has valuation k−v_2(α_i)≫log N. Pν(z),Qν(z) have exact valuations Pν(1),Qν(1), nonzero integers of polynomial height, hence every 2-adic conjugate has the same s_2=(Δ+v_2(Qν(1))−v_2(Pν(1)))/j, d s_2=v_2(C)−v_2(A)∈Z. At all complex embeddings z_i is large exp((1−o(1))L), so leading monomials in the exact ratio show |α_i|^h=(1+o(1)) times a common positive value; the moduli are within 1+o(1) of (|C|/A)^(1/d). Thus γ=2^(−s_2)α has bounded field degree ≤d², logarithmic absolute height O(log N): its arch moduli are polynomially bounded, its 2-adic conjugates are units, and the odd negative valuations are bounded by Pν(1) as above. The ratio
  R(z)=Pν(z)/[(p_m/qν)Qν(z)(z−1)^(m−ν)]
is nonidentically 1 (Pν(1),Qν(1) nonzero; if m=ν use coprimality from adjacent Padé cross determinant). Its numerator after subtracting 1 and clearing denominators has polynomial coefficients, so R(z_i)≠1 at the exponentially large z_i; leading expansion gives |R(z_i)−1|≤exp(−(1−o(1))L). The exact ratio is ±|c qν/p_m| 2^(Δ−k(m−ν)−h s_2) γ^(−h). Multiplying a nonzero small complex logarithm by d clears the rational coefficient of log2 and adding an integer multiple of log(−1) adjusts branches. All coefficient integers are O(N²); algebraic heights are O(log N) at fixed degree. Matveev's complex nonzero linear form bound (Part II Cor.2.3, already checked in published note) yields log absolute ≥−O((log N)^5), contradiction since N=O(k²). This proves fixed-depth assertion.

## 4. Growing depth

For E→∞, s fixed, e=E/s+O(1) and q/e≫1 (or at least q≥e−1) follows from λ>1/(2s) and d≥2. Under a fixed-relative-margin violation, either x+y≤2λE−e−θE or x+(2/d)Σ y_i≤2λE−e−θE; e/E→1/s and 2λE−e has positive proportional margin. Positivity of a+b etc implies q/e≪L. Coefficient 1-norm logs are O(e log(2+q/e))=o(EL), all extra homogeneous powers cost O(e(a+b))=o(EL), and use floor throughout since the t contribution is at most L=o(EL).

First inequality: choose adjacent ν,ν+1 near y+e−λE+θE/3; both within 0..e−1 at fixed proportional distance from endpoints because λE≤e and x+y bound. Then x+ν and y+e−1−ν both below λE by proportional slack, hence Jν=Jν+1=0. Second inequality: choose adjacent ν near (e−x)/2, also strictly interior since x≤2λE−e−θE≤e−θE. Aggregate log norm at most (d(e+x)/2+Σ y_i+o(E))L < E log p; both exact equalities again. Eliminate the common exact ratio as in previous Padé argument: adjacent P,Q cross determinant equals nonzero constant times z^e from the Padé congruence and exact degrees. Since z≠0, impossible. This proves both growing-depth bounds.

## 5. Sharper exact boundary at shared square depth and the relation lattice

There is an elementary resultant version needing no shortness, degree restriction, or unramified primes. For nonzero integer F degree d and either binomial G_j (if j=0 allow its constant resultant), let s_0=min(s,E), M(F)=|A|∏ max(1,|α_i|) be Mahler measure and G_j(T)=u_j T^j+v_j with u_q=2^t,v_q=c; u_{q+1}=1,v_{q+1}=c2^(k−t). The Sylvester resultant is an integer combination of F(Y),G_j(Y): indeed there are integral polynomial Bézout cofactors from the adjugate of Sylvester matrix, or use the constant resultant identity. Since both evaluated values are divisible by p^s_0, if resultant nonzero then
  s_0 log p ≤ log|Res(F,G_j)|
    ≤ j log|A|+Σ_i log(|u_j||α_i|^j+|v_j|)
    ≤ j log M(F)+d log(|u_j|+|v_j|).
If F is irreducible, zero resultant means F|G_j over Q. Choosing j nearest N/k gives, when neither binomial is divisible by F,
 s_0 log p ≤ (N/k+1) log M(F)+ d(L/2+O_c(1)).
This sharpens the Mahler bound for e=1, and works for growing degrees with this explicit error. When k|N, choosing G=T^(N/k)+c gives
  min(s,E) log p ≤ (N/k) log M(F)+d log(1+|c|).
Consequently, by applying this bound only when the resultant is nonzero, every low-Mahler modular polynomial relation at the actual half-height self-shape must share a precise binomial factor. This exact result is a mixed-shape constraint, not a single-shape exclusion.

For c=3, N=j k with j≥2, G=T^j+3 is Eisenstein at 3. For every actual p^E|G(Y), let \Lambda_j={F degree<j integer: F(Y)≡0 mod p^E}; coefficient vectors give a full lattice of exact determinant p^E since constant coordinate maps onto Z/p^E. Every nonzero F∈\Lambda_j has nonzero norm resultant with G. Write its coefficient vector a=(a_l)_{0≤l<j}. The complex roots θ_i of G equal 3^(1/j) times the j evenly spaced roots of −1, so orthogonality gives
 (1/j)Σ_i |F(θ_i)|² = Σ_l |a_l|² 3^(2l/j) ≤9||a||²_2.
By arithmetic/geometric mean and p^E|Res(G,F),
  ||a||_2 ≥ p^(E/j)/3,
  ||a||_∞ ≥ p^(E/j)/(3√j).
The lattice is stable under multiplication by T modulo G (evaluation T→Y gives G(Y)≡0), and for every nonzero F the j polynomials T^iF mod G, 0≤i<j, are rationally independent since Q[T]/(G) is a field. Their infinity norms at most 3||a||∞, Euclidean norms at most 3||a||2, because each coefficient wraps at most once. Thus all successive minima are within factor3 of the first, in either norm. Minkowski cube bound λ1,∞≤p^(E/j) gives every infinity minimum between p^(E/j)/(3√j) and 3p^(E/j). This is an unconditional, uniform-dimensional obstruction: at near-half actual height with p^E ≈Y^j, independent degree<j modular relations need digit coefficients ≳Y/√j. The existing binomial relation itself is constant-height; all its multiples live in the trivial polynomial subspace. Lattice counting cannot manufacture another short independent relation there. The exact statement does not exclude the actual prime owner.

## 6. Comparable-scale repeated polynomial values, including reducible shapes

A useful fixed-depth corollary permits arbitrary integer F of fixed degree D, nonzero constant, short coefficient log height o(L), and bounded N/k. If p^2 divides both F(Y) and 2^N+c, log p≥(D/4+δ)L for fixed δ>0, then the p-bearing irreducible factor of F must divide either G_0 or G_1 and occurs to multiplicity one. To justify: absorb the content (prime p huge cannot divide it); all irreducible factors have short heights by root bounds, or Mahler multiplicativity and coefficient-vs-Mahler inequalities in fixed degree. Distinct primitive irreducibles have nonzero resultant with log size o(L) (fixed degree), hence cannot both vanish at Y modulo p. Thus unique factor H has p-bearing value.

If H appears once, p²|H(Y), so resultant §5 with d=deg H ≤D, j=O(1), log M(H)=o(L), forces H to divide the nearer binomial, since 2logp>(D/2+2δ)L. If H multiplicity m≥2, then deg H≤D/2 and p|H(Y). For H degree≥2, use §1 with s=1,E=2, λ'=(D/4+δ)/deg H>1/2, giving contradiction by the nonresonant e=2 bound (N/k bounded, short heights). If λ'>1, already impossible by size of H(Y); otherwise apply as stated. For H linear, same Padé proof works at e=E=2 because λ'E>1 ensures j=floor/ceil≥1; full binomial boundary j=m=1 gives immediate contradiction (−c=2^N), and otherwise fixed-degree Matveev works exactly as above. Cyclotomic H excluded by the rank-two order bound. Therefore multiplicity m≥2 is impossible. This improves the large-prime factor restriction to a full resonance classification for *shared repeated* shapes without an irreducibility requirement. It leaves the actual self-value's own binomial factor untouched.

No priority claim; the exact resultant argument is elementary classical, new gain is using local v_P(z)≥s to reduce Padé order, combining it with previous moving-shape rigidity and explicit resonance classification.