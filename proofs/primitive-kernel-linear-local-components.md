# Linear local floors for low-rank primitive regulator components of shifted-power kernels

*AI-assisted research note, 28 December 2026; independently checked.*

## Statement

This is an improvement to the published [pointwise primitive regulator bounds](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-power-primitive-kernel-regulators.md), using the normalized two-logarithm p-adic method on primitive components of rank one. We retain its exact primitive lattice decomposition and norm elements; no priority claim or squarefree-infinitude conclusion.

Fix e≥2 and C≠0. Consider actual positive integral solutions

    D y^e = X^e+C

with D e-power-free. All sufficiently large X are considered. Fix a nonempty finite rational prime set S and initially let X be S-smooth. Write T=log X. For d|e,d>1 let K_d=Q(D^(1/d)) with the positive real embedding, and let H_d and mathcal R_d be the primitive log space and intrinsic covolume of the primitive unit lattice as in the cited note. In particular rank H_d=1 for d∈{2,3,4,6}. Then

    mathcal R_d >>_{S,e,C} T     (d|e, d∈{2,3,4,6}).                (1)

The earlier bound was T/log T. For a given e put

    kappa_e = #{d|e : d∈{2,3,4,6}},
    a_e = 2(tau(e)−1)/(e−1).

Combining (1) with the previous floors for the other primitive components gives

    R_e >> T^(tau(e)−1) / (log T)^(tau(e)−1−kappa_e),              (2)
    D >> T^a_e / (log T)^(2+a_e−2 kappa_e/(e−1)).                  (3)

The class-number-sensitive version before solving for D is

    D^((e−1)/2) (log(2D))^(e−1)
       >> h_{K_e} T^(tau(e)−1)/(log T)^(tau(e)−1−kappa_e).       (4)

For e=2,3,4,6 all primitive divisors are of the indicated ranks and the denominator in (3) is simply (log T)^2. For an actual shifted power b^N+c, e|N−u as in the prior note, take X=b^(m+u), C=b^((e−1)u)c, and T comparable to N. The parity normalizing multiplier is bounded for fixed data, and every actual e-th power divisor B^e|b^N+c gives

    B <<_{b,c,e} b^(N/e) (log N)^((2+a_e−2 kappa_e/(e−1))/e)
                          / N^(a_e/e).

The result is unconditional, even for arbitrary square or higher-power divisor roots without a size or shape assumption.

## 1. Exact primitive norm-one p-adic depth

For large X, D is not a qth power for any prime q|e: otherwise D y^e and X^e would be positive qth powers of bounded nonzero difference C, impossible at large X. The cited note proves each T^d−D irreducible, so [K_d:Q]=d, and establishes the primitive lattice decomposition

    R_e ≍_e ∏_{d|e,d>1} mathcal R_d.

We use its norm elements, reproducing the definitions. Set s=sgn(C), for each f|d

    Z_f = y^(e/f) D^(1/f),    alpha_f=s(Z_f−X^(e/f))>0.

This includes f=1, where alpha_1=|C|. They are algebraic integers with norm magnitude |C| in K_f. Define

    delta_d=∏_{f|d} alpha_f^(f μ(d/f)),    gamma_d=delta_d².

The norm to each maximal proper subfield K_{d/l} of K_d (l prime dividing d) of delta_d is ±1, by pairing f with f/l and using the norm of the binomial alpha_f. Thus its log vector lies in H_d; this is exactly the cited primitive norm-one construction. The squared element gamma_d retains this property and is positive in the real embedding.

Now choose p∈S with v_p(X) log p≥T/|S|. For any fixed embedding of K_d into the algebraic closure of Q_p use v_p(p)=1. For large X we have v_p(Dy^e)=v_p(C) since Dy^e=X^e+C. Put

    L=e v_p(X)−v_p(C),    U_f=X^(e/f)/Z_f.

Then v_p(U_f)=L/f>0 and tends to infinity uniformly in the chosen p. From alpha_f=s Z_f(1−U_f), squaring the product eliminates s, and all common Dy^e factors cancel because Σ_{f|d} μ(d/f)=0 for d>1. Therefore there is the exact local identity

    gamma_d = ∏_{f|d} (1−U_f)^(2 f μ(d/f)).                         (5)

Every factor is a p-adic unit. The term f=d has positive exponent 2d and

    v_p((1−U_d)^(2d)−1)=L/d+v_p(2d),

by the ordinary local LTE for v_p(U_d)>1/(p−1). Each proper f|d with nonzero Möbius coefficient has f≤d/2, and its analogous difference from 1 has valuation L/f+v_p(2f)≥2L/d (negative exponent does not alter this valuation). For all large X those depths are strictly larger than L/d+v_p(2d). There is no cancellation of the unique first lowest-valuation term when multiplying the factors. Consequently

    v_p(gamma_d−1)=L/d+v_p(2d) >>_{S,e,C} T.                       (6)

This holds in every p-adic embedding above the selected prime. The sign-square in gamma_d is important, especially at d=2 and C<0.

Note also that the finite logarithmic valuation mass

    W(gamma_d)=∑_P |v_P(gamma_d)| log N(P)

is bounded in terms of e,C only, since each alpha_f has norm of magnitude |C| in its own field. All archimedean log coordinates are O_{e,C}(T). At the real embedding the prior exact asymptotic is

    log delta_d=−e phi(d) log X+O_{e,C}(1),

which follows by subtracting fth powers at the real root and summing f μ(d/f), whose sum is phi(d). Thus gamma_d is nontrivial and its real log has magnitude comparable to T.

## 2. Rank-one primitive components and local two-logarithm normalization

Fix d∈{2,3,4,6} dividing e. The primitive log lattice mathcal L_d^prim has rank one, is full in H_d, and covolume mathcal R_d, by the previous decomposition. A positive real unit of this primitive lattice means a unit positive in the distinguished real embedding whose log vector lies in H_d. The log map is injective on such units since a unit with all absolute conjugates 1 is a root of unity, and positive real roots of unity are 1.

If gamma_d is a unit, it is a nonzero power of the primitive unit generator epsilon_d>0 (choose either sign of its log coordinate). Its exponent k satisfies |k| mathcal R_d << T because its log vector is O(T). Both epsilon_d and gamma_d are p-adic units. Let a be the order of epsilon_d in the residue field at the selected place; it divides p^f−1 with f≤d, and a|k by (6). A bounded p-power p^J makes v_p(epsilon_d^(a p^J)−1)>1/(p−1) uniformly in degree d: positive local valuations start at ≥1/d, and the binomial lower bound min(v+1,pv) increases them to this range in O_d(1) iterations. Local LTE, comparing with an additional p^J multiple if necessary, yields

    v_p(gamma_d−1) ≤ v_p(epsilon_d^(a p^J)−1)+v_p(|k|).

The first is O_{S,e}(mathcal R_d) by the usual absolute height bound for epsilon_d and its bounded powers minus 1: degree is bounded and h(epsilon_d)≤const ||L_d(epsilon_d)||=const mathcal R_d. The second is O_S(log(2+T/mathcal R_d)). Nontrivial unit log lengths have a uniform absolute positive lower bound in bounded degree. Since by (6) the left side is ≫T, this forces mathcal R_d≫T.

If gamma_d is a nonunit, form the rank-two lattice

    Gamma={(L_d(gamma_d^a epsilon),a): a∈Z,
              epsilon positive real primitive unit}
              ⊂ H_d × R.

Its covolume is exactly mathcal R_d: the additional vector has last coordinate 1. The group-log-exponent map is injective by the positive-unit property. For every lattice vector w of corresponding element eta, the absolute height satisfies h(eta)≪_{e,C}||w||, since its finite valuation mass equals |a|W(gamma_d), bounded by a fixed constant times |a|, while the archimedean log terms are bounded by the log-vector norm. A nonzero lattice vector has a uniform positive length minimum (if a≠0 use |a|≥1; otherwise use the unit minimum in bounded degree). The vector of gamma_d itself has length O(T) and also ≫T.

Take a Gauss-reduced lattice basis with lengths l_1,l_2 and angle between π/3 and 2π/3, so l_1 l_2 ≍ mathcal R_d. Its two positive preimages eta_1,eta_2 are multiplicatively independent, and both are p-adic units because gamma_d and every unit are. Write gamma_d=eta_1^k1 eta_2^k2. The angle-based determinant bound gives |k_i| l_i≪T. If one exponent is zero, the other is ±1 because gamma_d is primitive in the generated rank-two group (its last coordinate is 1). Then that length is ≫T, and the other has uniform lower bound, giving mathcal R_d≫T directly.

Otherwise invert one of the eta_i as needed to express the p-adic valuation of gamma_d−1 as the valuation of the difference of two positive powers of independent p-adic units. Apply Bugeaud–Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), J. Number Theory 61 (1996), 311–342, Corollaire 1. With p∈S and degree at most d≤6, all constants depending on p, local residue degree f, and D_0=[Q(eta_1,eta_2):Q]/f are uniformly bounded. Height parameters log A_i can be chosen comparable to l_i, because h(eta_i) is bounded by the length and the length minimum absorbs the necessary fixed floor log p/D_0. Their normalized exponent parameter satisfies

    b'=|k_1|/(D_0 log A_2)+|k_2|/(D_0 log A_1)
       <<_{S,e,C} T/(l_1 l_2) ≍ T/mathcal R_d.

Their resulting bound is

    v_p(gamma_d−1) <<_{S,e,C} mathcal R_d
                           (1+log⁺(T/mathcal R_d))².

Combining with (6) gives T≪mathcal R_d(1+log⁺(T/mathcal R_d))². Since x/(1+log⁺x)²→∞, the ratio T/mathcal R_d is effectively bounded. This proves (1).

## 3. Consequences for full kernel

Use the previous primitive lower bounds ≫T/log T for all remaining d>1 dividing e. Their decomposition gives (2). The field discriminant divides the polynomial discriminant e^e D^(e−1); the class number formula and Louboutin residue bound cited in the previous proof give

    h_{K_e} R_e <<_e D^((e−1)/2) (log(2D))^(e−1).

Combine with (2) to obtain (4). Dropping class number and restricting to D≤T^(a_e+1) (otherwise (3) already holds) permits replacing log D by O_e(log T), yielding exactly (3).

For b^N+c write N=e m+u, 0≤u<e, X=b^(m+u), C=b^((e−1)u)c. The finitely many C and fixed S allow uniform constants. In the e-th-power-free decomposition D y^e of the parity-adjusted integer b^((e−1)u)(b^N+c), every actual e-th power divisor B^e of the original shifted row has B|y. Therefore D≤b^((e−1)u)(b^N+c)/B^e. Inequality (3) then gives the specified owner cutoff.

## 4. Extension to input with one substantial fixed-prime valuation

The local argument does not require all prime factors of X to be in S. For any X let

    H=max(1, max_{p∈S} v_p(X) log p),    T=log X.

For large H, choose the maximizing p. The depth in (6) is now ≫_{S,e,C} H, while the arch logarithmic vector is still O(T). The same rank-two comparison yields

    H << mathcal R_d (1+log⁺(T/mathcal R_d))².

This implies

    mathcal R_d >> H/(1+log(T/H))²                      (7)

for d∈{2,3,4,6}, with T≥H for large X. To verify the inversion, put z=T/H≥1 and x=T/mathcal R_d. From x≤C z(1+log⁺x)², monotonicity for sufficiently large x gives x≪ z(1+log z)²: at x=K z(1+log z)² the ratio x/(1+log x)² is at least cK z for all z≥1 and sufficiently large fixed K (the denominator involves logK+log z+2log(1+log z), bounded by a fixed multiple of 1+log z times logK), and K/(1+log K)²→∞. The unit case gives H≪mathcal R_d+log(2+T/mathcal R_d), which implies the same bound after enlarging constants, or directly apply H≪mathcal R_d(1+log⁺(T/mathcal R_d))² using the uniform positive minimum of mathcal R_d.

Thus linear floors hold whenever one prime from a fixed finite set contributes a positive proportion of log X, even if all other factors of X vary arbitrarily. For smaller H, (7) remains a useful conditional-on-input-size regulator lower bound (for bounded H, use the positive unit minimum). This extends the earlier bounded-support input hypothesis in the rank-one primitive components. Other components d>2 still have the prior unrestricted archimedean T/log T floor; d=2 in absence of a large p-adic input cannot have a uniform T/log T bound for arbitrary X, as Pell solutions demonstrate.

All statements are actual regulator and kernel lower bounds. No statement about arbitrary square-owner exclusion away from the topmost tail or property P is inferred.

## 5. Moving-norm extension and unit-only rank-two primitive components

*Independently checked addendum, 28 December 2026. No priority claim.*

Fix e≥2, a finite nonempty prime set S, and 0<theta<1/2. Let X grow through S-smooth positive integers, let C be a nonzero signed integer with |C|≤X^(e theta), and suppose

    D y^e = X^e+C

with D positive e-power-free. As before fix d|e, d∈{2,3,4,6}. Let mathcal R_d be the intrinsic primitive regulator of Q(D^(1/d)). Put

    W_d = ∑_P |v_P(gamma_d)| log N(P),
    gamma_d = (∏_{f|d} alpha_f^(f μ(d/f)))²,
    alpha_f = sign(C)(y^(e/f)D^(1/f)−X^(e/f)).

Then uniformly in moving C we have

    mathcal R_d max(1,W_d) >>_{e,S,theta} log X,          (1)

and the mass has the sharper support bound

    W_d <<_e ∑_{q: v_q(C)≥e v_q(X)} v_q(C) log q.        (2)

In particular the linear regulator bound mathcal R_d≫log X holds uniformly whenever every prime q|C has v_q(C)<e v_q(X), irrespective of |C| up to the stated height range. More generally (1) yields mathcal R_d≫log X/log(2|C|).

### Proof

First D is not a qth power for any prime q dividing e once X is large uniformly: otherwise D y^e and X^e are distinct positive qth powers whose gap is ≫_e X^(e(1−1/q))≥const X^(e/2), contradicting theta<1/2. Thus all pure fields and the primitive norm decomposition in the prior proof apply. The signatures and primitive ranks remain fixed.

Write T=log X. By the smoothness assumption and height of C,

    ∑_{p∈S} (e v_p(X)−v_p(C)) log p ≥ e(1−theta) T.

Choose p∈S with difference ≫_{e,S,theta} T, where p fixed finite choices. Then v_p(D y^e)=v_p(C) and the local identity from the preceding proof applies exactly: with L=e v_p(X)−v_p(C), U_f=X^(e/f)/(y^(e/f)D^(1/f)),

    gamma_d=∏_{f|d}(1−U_f)^(2f μ(d/f)),
    v_p(U_f)=L/f,
    v_p(gamma_d−1)=L/d+v_p(2d)>>T.

The last equality is the unique lowest-depth f=d term plus local LTE; uniform since L→∞.

For any rational q with e v_q(X)>v_q(C) the same valuation calculation at any place over q gives v_q(alpha_f)=v_q(C)/f, so v_q(gamma_d)=2 v_q(C) Σ_{f|d} μ(d/f)=0. At remaining q the valuation mass is at most a constant times v_q(C) log q: each alpha_f is integral of absolute norm |C| in K_f, so its weighted sum over places of K_d over q equals (d/f) v_q(C) log q. Using the triangle inequality in the product defining gamma_d proves (2). In particular W_d=O_e(log|C|)=O_e(T), and if positive it has an absolute positive minimum (at least log2).

All archimedean log coordinates of gamma_d are O_{e,theta}(T), since nonidentity conjugates of alpha_f have absolute value comparable to X^(e/f), while its distinguished real value is |C|/(f X^((f−1)e/f))(1+o(1)). The error is uniform in |C|≤X^(e theta). The real log of delta_d is phi(d)(log |C|−e log X)+O_e(1), obtained by summing fμ and μ as before. Thus the real log of gamma_d has magnitude ≫_{e,theta} T.

If W_d=0, gamma_d is a positive integral primitive unit. The rank-one unit argument of the preceding proof gives mathcal R_d≫T from its p-adic depth and primitive log-coordinate size. All constants are uniform because the real logs and exact local depth just established are uniform.

If W_d>0, use the scaled rank-two lattice

    {(L_d(gamma_d^a epsilon), a W_d):
       a∈Z, epsilon positive primitive unit}.

The second coordinate is scaled by W_d rather than 1. Its determinant is mathcal R_d W_d. The height of the preimage of any vector is bounded by a fixed degree constant times its Euclidean length: finite valuation mass is precisely |a|W_d and the arch component bounds the arch height terms. There is a uniform positive minimum on nonzero lengths (the unit minimum, or second coordinate of absolute size≥log2). The vector of gamma_d has length comparable to T since W_d=O(T) and its real log has lower bound. A Gauss basis has length product comparable to mathcal R_d W_d and coefficient estimates |k_i|l_i≪T. If one coefficient vanishes the other is ±1 because gamma_d is primitive in the group (a=1), so the product floor follows directly. Otherwise both basis preimages are p-adic units and multiplicatively independent, and normalized Bugeaud–Laurent Corollary 1 gives

    T << mathcal R_d W_d (1+log⁺(T/(mathcal R_d W_d)))².

Inverting as before proves (1).

No claim for moving C outside the displayed irreducibility range is made, unless full pure degree is supplied separately. No full-kernel absolute estimate involving higher-rank components is asserted here, because their previous fixed-C archimedean constants would need a separate moving-parameter analysis.

### Unit-only rank-two primitive components

When W_d=0, gamma_d is a positive integral primitive unit. Then the **rank-two primitive spaces** also admit the same linear floor, because the finite exponent direction is not needed. In addition to d=2,3,4,6 of primitive rank one, this covers d=5,8,10,12 (phi(d)=4). The other hypotheses and exact high p-adic depth from the preceding arguments remain unchanged.

For such a rank-two H_d take a Gauss-reduced basis of the full primitive unit lattice, with positive real unit preimages eta_1,eta_2 and lengths l_1,l_2. They are independent p-adic units, h(eta_i)≪l_i, l_i uniformly bounded below, and l_1 l_2 ≍ mathcal R_d. Express gamma_d=eta_1^k1 eta_2^k2, with |k_i| l_i≪T by the angle bound and log-vector size of gamma_d. If both coefficients are nonzero, the normalized Bugeaud–Laurent Corollary 1 applies exactly as above to deduce T≪mathcal R_d(1+log⁺(T/mathcal R_d))² from v_p(gamma_d−1)≫T, forcing mathcal R_d≫T.

If one coefficient vanishes, gamma_d is a nonzero integral power of a single eta_i, not necessarily primitive in this unit-only group. The fixed local residue-order plus bounded p-power LTE argument gives v_p(gamma_d−1)≪_{S,e} l_i+log(2+|k_i|). Since |k_i|≪T/l_i and l_i has a fixed positive minimum, the logarithmic term is O(log T)=o(T). Thus l_i≫T, and the other basis length has an absolute positive minimum, again giving mathcal R_d≫T. This covers all cases without adding a finite exponent direction.

In particular for fixed smooth X and C=±1, or more generally fixed C all of whose prime support lies in the input with v_q(C)<e v_q(X), all primitive delta elements are units by the same cancellation proof. Define kappa'_e=#{d|e:d∈{2,3,4,5,6,8,10,12}}; for the fixed-C kernel the previous exponent loss can then use kappa'_e instead of kappa_e. If e lies in this displayed list, every primitive divisor is covered and R_e≫(log X)^(tau(e)−1), D≫(log X)^a_e/(loglog X)^2. For shifted b^N±1 after the bounded residue adjustment, C=b^((e−1)u)(±1) and X=b^(m+u), so e v_q(X)>v_q(C) for every q|C, hence this unit case always applies. The same argument works uniformly with moving C in the above irreducibility range when W_d=0; no assertion about general higher-rank moving-C components.
