# An explicit 33.57002% lower density of non-Wieferich primes

*AI-assisted proof note. This improves the density for base 2, not the classification of squared factors at an exact order rank.*

The [rank-one fourth-digit calculation](non-wieferich-density-fourth-digit.md) extends from its original main strip to four separate bands with 17 qualified affine cells. The total additional fourth-digit saving is \(263583/123318272\) in the normalized determinant height. Reproducible [exact rational arithmetic](../code/wieferich-fourth-digit-scan.js) checks the local profile identities and integrates the area. Here we give the general calculation using the notation of the [third-digit proof](non-wieferich-density-general-third-digit.md).

## Profile hypotheses and kernel bookkeeping

Use normalized M=p²L, normalization 1+kp/(2x) on each branch. Let full odd bank have identical reflection-complete one-nullity profile D, even kernel vector w and nonzero A=sum w. Put B=U·w, c=B1−AU, K=diag(k), h_k=|k| mod 2, G_kl=(h_k−h_l)/(k−l) (diag 0), and solve D e=G w in center-zero complement (w_0≠0), e even. Write a_e=Σe, b_e=U·e, h_w=h·w, g=(K²w)·c. Commutator [K,D]=U1ᵀ−1Uᵀ gives D Kw=c. Every singular even block must be complete, one-nullity, with c_y·w_e≠0 where c_y=B1−AU_y. For invertible even node y put t_y=D_y^-1 c_y, μ_y=Σt_y, ν_y=U_y·t_y, Γ_y=(Kc_y)·t_y. Denote S the even centers between p/3 and p/2. A survivor is y∈S with c_y·t_y=A². Require no cancellation c_y·t_y=0 for invertible y outside S. For all survivors verify rational equalities
\[
-A²-2\Gamma_y+2A\mu_y=-2g,\qquad
4\mu_y(b_e-Ba_e/A+A-h_w)-4A h·t_y-2t_y^t G_y t_y=0.
\]

The first kernel is whole odd bank plus complete even kernels. The odd–even second off-diagonal is Cauchy with nonzero column charges, and odd–odd zero; any even–even term is harmless. Thus K2 is odd weights v, satisfying H(y²)=0 on complete even nodes, H(Y)=Σ_x v_x/(x²−Y). Within K2 third form is Gram at noncanceling incomplete even nodes. This uses the odd-bank calculation in the third-digit proof, and excludes only finitely many primes dividing the rational profile coefficients. Joint independent Cauchy columns for complete+residual nodes when fewer than odd bank show K3 = odd weights v with H(y²)=0 for all nonsurvivor even y. Lift v to satisfy these exact p-adic equations; O(1) deleted centers cost O(1) extra constraints (zero v for odd, zero H for even). Against entire odd bank, third K3 pairing is zero. The inverse second complement pivot [[0,C],[Cᵀ,E]] has even–even block zero; thus second Schur correction on fourth vanishes. Third elimination affects only fifth. Compute fourth after first elimination as direct normalized (v−pY) pairing, with \(Y=B_0^{-1}C_1^t v\); remaining p² first complement adjustments pair to zero mod p⁴. On odd y, Y=2yH_y Kw+C v_y e; surviving even Y=2yH_y t_y; other even Y=0. H_y denotes H(y²) omitting own pole if odd. C=−2q_p(2).

## Branch constants and raw shifted form

The first finite U_{k,y} parts are J1(y)+C h_k at odd y, and S_e(y)−C h_k at even y, where S_e=regularized J1 omitting p denominators. Regularized J1(a+2p)−J1(a)≡0 by full 2-step cycle; odd constants from a=1 versus p±1 and even from 0 versus p (J1(p)^reg=−C). The regular finite difference between F_{p±1}(ξ) and F_1(ξ) is T_ξ=Σ_{j=0}^{p−1} (−1)^j/(j+ξ) with pole omitted, and F_p(ξ)^reg=−T_ξ (use T_{−ξ}=T_ξ−2/ξ by reflection). Shift by h≡−ξ to obtain T_ξ=(−1)^h[−2q_p(2)−2Σ_{1≤j≤h} (−1)^j/j]; T_{1/2}=0 directly, T_{1/3}=2q_p(2) via central alternating congruence (partial half=−q, partial through p/3=−2q, then reflect for p≡5 mod6). General odd Taylor for signed branches: U_k=u_k+pJ1−kp²J2+k²p³J3+constant mod p⁴; V_k=v_k+s_k p²J2−2s_k k p³J3+constant mod p⁴. This follows by expanding exact two-step differences f, −f′, f″/2 and using even J1,J3, odd J2 extensions on odd lattice; constants even in k from x↦−x. No denominator is a pole on steps traversed. Distinct raw fourth terms from leading U compare equal k²/l² coefficients after normalization, hence cancel; odd moments kill other terms. Own factors have 1+kl p²/(4x²)−kl(k+l)p³/(8x³) divided by 2x, with k=l on diagonal; own fourth −g/(8x⁴). Thus raw = A²p² vᵀ L_odd v −p³ g D0/8 with D0=Σ v_x²/x⁴.

Exact lifting of odd Gram: translate all even t∈(0,p/d) to t−p/d before summing 1/(t+x)+1/(t−x), then shift j=t±x. Upper endpoint equals F_x(1/d) exactly; lower is Σ_{0<j<x odd}[1/(j−p/d)+1/(j+p/d)]+1/(x−p/d). The difference of lower endpoints for d=2,3 is p/(6x²) mod p². Hence
\[
J1(x)\equiv K_0-\sum_{y\in S}\frac{2y}{x²-y²}+p\Big(\sum_{y\ even \ 0<y<p/2}\lambda_y\frac{x²+y²}{(x²-y²)^2}+\frac1{6x²}\Big) \pmod {p²},
\]
λ=1/3 below p/3 else 1. For −J2/(2x) use exact same shifts for reciprocal-squares difference, giving derivative of displayed rational expression divided by 2x (lower sum difference before derivative is p/(3x³) in J2). Thus shifted raw fourth after subtracting the exact third contribution is \(-A² E-A²H(0)^2/6-gD0/8\), E=Σ_even T_y, T_y=H_y²+4y²H_yH′_y. Early y present with weight λ=1/3 but H_y=0. At y∈S the regular part of K_0−Σ2t/(x²−t²) is S_e(y)−C−1/(2y): shifted harmonic argument removes singular 1/(t−y) but retains 1/(2y) at t=y, then apply alternating central sum. Thus, putting Q_y=Σ_{x≠y}v_x J1(x)/(x²−y²),
\[
 Q_y-S_e(y)H_y=\sum_{t∈S,t≠y}2tH_t/(y²-t²)-2yH′_y+(-C-1/(2y))H_y.
\]
At odd y the analogous difference with J1(y) is Σ_{t∈S} 2t(H_t−v_y/(y²−t²))/(y²−t²).

## First Schur fourth contractions

The divided second coefficient of a cross between w_x and z_y, exterior distinct y, is
\[
\frac{A(\sum z)J1(x)+ C h_w\sum z-A\sum z_k F_{k,y}}{x²-y²}
+(B\sum k z_k-A\sum k U_k z_k)(1/(2y(x²-y²))+2y/(x²-y²)^2),
\]
F first finite parts above. Any source first-moment terms vanish by reflection. For odd y with z=Y_y, geometric gT_y plus own kl correction \(g v_y H_y/(4y²)\), and own even correction \(−C v_y² A a_e J2(y)/(2y)\). The last cancels own pole of Q_y; combining remaining finite terms gives \(2 C A a_e \sum_{t∈S}tH_t²\), plus profile constants times Σv_yH_y=0. For survivor even use z=2yH_y t_y: geometric Γ_y T_y, and mixed finite substitution yields \(−A\mu_y T_y\), double terms \(4AytH_yH_t\mu_y/(y²-t²)\) and local \(2CyH_y²[\mu_y(h_w−A)+A h·t_y]\). In YᵀB1Y, odd–odd off vanishes by same charges, own leftover proportional to ΣvH=0. Even–even off has numerator \(\nu_y\mu_t-\mu_y\nu_t=A(\mu_y-\mu_t)\) by c·t=A²; after symmetrizing cancels earlier double terms multiplied by −2. Odd–even terms are \(4CyH_y²[(b_e−B a_e/A)\mu_y+A a_e]\); own even are \(−2CyH_y²\,t_yᵀG_y t_y\). Profile identity 2 cancels all C. Profile identity 1 makes even T coefficient match odd −2g. In sum, fourth form:
\[
 -2g(E+O)-A²H(0)^2/6-gD0/8-(g/2)\sum v_yH_y/y²,
\]
O=Σ_odd T_y. Over all z mod p, finite-part sum of derivative of z H(z²)^2 is 0: partial fraction expansion only double/triple poles with vanishing full nonzero residue sums. At odd poles the finite addition to T_x is \(v_x²/(16x⁴)-v_x(2H'_x+2x²H''_x-H_x/(4x²))\); after pairing unordered x,y this totals \(H(0)^2/8-D0/16\). At z=0 derivative H(0)^2. Therefore E+O=−5H(0)^2/8+D0/16. Also Σ v_yH_y/y²=(H(0)^2−D0)/2 by antisymmetry and pairing. Fourth form equals \((g−A²/6)H(0)^2\), rank at most 1.

## Area

Fourth loss at least 2s−ν−R−1, s odd bank, ν first nullity, R noncanceling incomplete nodes. Here the second valuation is exactly (2s+O(1)) because the second cross-rank is the number of complete even kernels and these are fewer than the odd centers. The third-digit improvement on this second bound is (2s-
u-R+O(1)); it equals the third-kernel dimension up to the bounded endpoint changes. Thus where the third improvement is positive for such a full odd bank, the fourth gain is its normalized area. Sum integral of positive normalized 2s−ν−R using exact profile scan. Seventeen eligible cells [1/8,1] give 263583/123318272. Whole odd bank is the only candidate in these cells, and prior third bound exceeds prior second bound when 2s−ν−R>0; thus area is disjoint additional height, and multiply by previous seven-scale coefficient 10991740069/49207500000. New density strictly > 0.3357002546171587. No conclusion on actual fixed-rank repeated squares.

The exact extracted bound is `2845240134052204207478619484368049/8475537611066127525000000000000000`. Direct modular checks on all four profile sizes (3, 7, 11, 15) also reproduced the compressed form on sample vectors; the numerical checks are not needed for the argument.
