# Sharp critical-depth tail for the exact-square canonical factorial branch

Retain the notation and hypotheses of the preceding [all-depth critical cluster height spectrum](factorial-all-depth-critical-cluster-height-spectrum.md). Let G=P_n+c, p>n+1, v_p G(0)=e>0, F its monic positive Hensel factor of degree t, and let T be the t−1 positive p-adic critical points of P_n (counted in a splitting field, each distinct). For fixed n,p and shifts c≡−n! mod p, T is independent of c. In particular let D=v_p Δ_n for the shift-independent squarefree critical-value discriminant. For separable G, the following holds.

1. The positive discriminant has the exact spectrum sum

       v_p disc F = ∑_{τ∈T} v_p(P_n(τ)+c).                         (A)

2. Suppose the largest of these depths is >D/2. Then it is unique, belongs to a rational critical point τ∈Q_p, and the exact law is

       v_p disc F = v_p(P_n(τ)+c)+∑_{σ∈T, σ≠τ}v_p(P_n(σ)−P_n(τ)).
                                                                      (B)

The second term is independent of c, is at most D/2, and the entire exceptional deepest cluster is a rational Galois-invariant pair. If no rational positive critical point exists, then v_p disc F≤D.

3. In the actual exact-square case e=2, if t≥3 then

       v_p disc F ≤ D/2 + max(2,D/2).                             (C)

Consequently the only possible unbounded deep critical tail for an exact-square contact at fixed n,p occurs in the quadratic factor t=2. In that case there is a unique positive critical point τ∈pZ_p, and P_n''(τ)/2 is a p-adic unit. If v_p τ≥2 then v_p disc F=2 for every exact-square shift. If v_p τ=1, then for each integer L≥3 the condition v_p disc F≥L is exactly the single residue class c≡−P_n(τ) mod p^L, and all its members have v_p G(0)=2. Relative Haar measure among exact-square shifts is 1/((p−1)p^{L−3}). The two roots have mutual distance valuation ½v_p disc F, and split over Q_p exactly when −(P_n(τ)+c)/(P_n''(τ)/2) is a square in Q_p. This distribution is over variable target shifts, not actual fixed c.

**Proof.** For (A), G'=P'_n has leading coefficient n a unit. For each positive root α of G, v(G'(α)) is the sum of v(α−β) over the other positive roots (all outside unit roots contribute zero), and also the sum over positive critical points τ of v(α−τ), since the other critical points are units or not positive (all are integral). For each positive τ, v(G(τ)) is the sum over positive α of v(τ−α), because other G roots are units. Sum the equalities; the left root-root product is the discriminant of F. The double sum identity gives (A). No choice of leading unit affects valuations.

For (B), the inequality 2∑_{j=1}^{t−2}(t−1−j)λ_j≤D from the preceding note bounds the sum of all but the largest depth by D/2. A depth exceeding D/2 is therefore unique, and its Galois orbit preserves depth, hence the corresponding τ is rational. The cluster-packet result in that note shows it is attached to a Galois-invariant two-root cluster. The pairwise valuation v(P_n(σ)−P_n(τ)) is at most D/2 since positive critical values are distinct and this pair enters the discriminant with coefficient two. Ultrametric equality now gives v(P_n(σ)+c)=v(P_n(σ)−P_n(τ)) for each σ≠τ. This proves (B). If no rational positive critical point exists then max λ≤D/2 and sum≤D, as desired. The cases t=1 (empty) and t=2 cause no difficulty.

For (C), assume e=2 and λ_max>max(2,D/2). Part 2 gives a rational τ∈pZ_p. Write P_n(T)=P_n(τ)+A(T−τ)^2+∑_{j≥3} A_j(T−τ)^j with A=P_n''(τ)/2 and p-integral Taylor coefficients. Since P_n'(τ)=0, P_n(0)−P_n(τ) has valuation at least 2v_p τ. The difference (G(0)−G(τ)) must have valuation exactly 2, since v_p G(0)=2 and v_p G(τ)>2. This forces v_p τ=1 and v_p A=0 (higher terms have valuation >=3). Consequently G mod p has its zero root of exact multiplicity two since τ≡0, G(0)≡0, P_n'(0)≡0 and A unit. Hence t=2, contradiction to the hypothesis t≥3. Thus largest depth ≤max(2,D/2) if t≥3, and (A) and the all-but-largest bound prove (C).

For t=2, T has precisely one positive critical point, fixed by Galois and hence rational; Hensel simple derivative gives A unit. Since v_p τ≥1, Taylor difference P_n(0)−P_n(τ) has exact valuation 2v_p τ by the unit quadratic coefficient. If v_p τ≥2 then G(τ) has valuation 2 for every exact-square shift. If v_p τ=1 then the difference has valuation 2, so imposing v_p G(τ)≥L>2 always implies v_p G(0)=2. This is the single class modulo p^L. Among shifts modulo p^L, the exact-square target class has (p−1)p^{L−3} residues, proving the measure. The discriminant formula for a monic quadratic gives mutual distance valuation half the depth. To verify the splitting condition directly, on the maximal ideal write G(τ+x)=G(τ)+A x²(1+xQ(x)) with Q integral. The analytic map x↦x sqrt(1+xQ(x)) is an isometric bijection of the maximal ideal over Q_p and every finite extension, by its integral unit-linear power series and Hensel inversion (p odd). Both roots lie in this disk; they correspond to the two square roots of −G(τ)/A. This proves the stated criterion.

The discriminant formula and the count are exact in the local parameter. In particular the uniform bound for t≥3 is at all quadratic cluster subdepths, not merely the first repeated residual shell. The rare rational critical tail is described exactly, but no arbitrary actual fixed-shift square owner has been excluded.
