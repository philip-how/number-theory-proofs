# Joint dyadic/odd actual conductor: four-coset sign-regulator packing

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

Companion to the [exact dyadic conductor index theorem](plus3-real-norm-ratio-dyadic-conductor-cyclic-kernel.md). Incorporates the full dyadic nonrational coefficient depth into the norm factors, in addition to every physical kernel/erased-square prime. No unrestricted owner exclusion.

Use N=2^n+3=D y², d=D or2D, β=−α/barα as above, E=floor(n/2)+1, w=2^h w_o with h≥2 and w_o supported on odd actual primes, g=2^{min(h,E)}gcd(w_o,y). Put
 I=(w/g)r_g, Δ=I R log3,
 S=log(D w_o²), H=(v_2(d)+2h−1)log2, L0=S+H−log2.
Then
 Δ ≥ L0²/8.                                      (1)
A four-coset optimization below sharpens the constant according to actual sign weights. In particular w=2^E y gives S≈n log2 and H≈n log2, hence regulator r_w R ≥ ((1−o(1)) n²(log2)^2)/(2 log3). If ε^{r_y} is already scalar modulo 2^h for some 2≤h≤E, then I=r_y (no extra dyadic unit index) and (1) directly constrains the actual residual order r_y. This is stronger than the odd-only floor when that existing dyadic depth is a sufficiently large fraction of n.

## Exact mass assignments

The exponent lattice Λ_w has index I and is a sublattice of Λ_g (because w multiple g). Since β scalar at g, write its members as γ=ε^{r_g j}β^k. Let P⊂F_2² be the parity image of this lattice in j,k coordinates, of size ≤4. The kernel of parity has covolume |P| Δ when mapped into log coordinates (logγ,k log3).

For γ≠1, write 3^{|k|}γ=A+B√d, A²−d B²=3^{2|k|}, w|B. Thus
 (A−3^{|k|})(A+3^{|k|})=dB²,
 0<A±3^{|k|}, A+3^{|k|}≤2 exp(|logγ|+|k|log3).
For every odd q|D w_o, its whole q^{v_q(D)+2v_q(w_o)} enters the same one of these factors, with sign σ_q^j(−1)^k where σ_q is the scalar/ramified sign of ε^{r_g} determined already at the lower conductor g. In addition A is odd since B divisible4. The two factors differ by 2·3^{|k|} of exact dyadic valuation1; one has v2=1, the other has v2≥v2(d)+2h−1. This latter factor is determined by the sign of γ modulo4. Since 2^min(h,E) divides g and E≥2, ε^{r_g} is scalar modulo4. Let δ∈{±1} be that scalar sign; β≡1 modulo4, so the dyadic high-weight sign is δ^j.

For each parity v=(j mod2,k mod2), put M_{v,+}, M_{v,−} equal to the sums of all assigned logarithmic weights: each odd q contributes (v_q(D)+2v_q(w_o))log q to sign σ_q^j(−1)^k, and one additional dyadic weight H contributes to sign δ^j. Set L_v=max(M_{v,+},M_{v,−})−log2. Then the L¹ log lattice distance of every nonzero vector of parity v is at least L_v. At v=0 all signs +, so L_0=L0.

## Packing

The parity-zero sublattice has shortest L¹ norm ≥L0, so centered diamonds of radius L0/2 disjoint in its covolume |P|Δ. Hence |P|Δ≥L0²/2 and |P|≤4 gives (1).

More generally choose one radius ρ_v≥0 for each parity coset v∈P, with 2ρ_v≤L0 and ρ_v+ρ_u≤L_{v−u} for distinct used cosets. Place those L¹ diamonds around each coset's lattice points. Same-coset and cross-coset interiors are disjoint by exact mass bounds. Each even-parity fundamental region has one point per coset, so
 Δ ≥ (2/|P|) Σ_{v∈P} ρ_v².
This finite four-variable packing gives an explicit stronger lower bound if desired from actual local signs, and recovers earlier two-coset formulas when h is omitted. No artificial representation assumed.
