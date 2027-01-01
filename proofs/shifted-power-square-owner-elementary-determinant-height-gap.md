# Elementary determinant replaces quantitative Subspace Theorem and lowers the high-height cutoff

AI-assisted partial theorem, 1 January 2027. This strengthens the [quantitative subspace and radical-support theorem](shifted-powers-large-square-owners-small-radical-density.md). It uses no Subspace Theorem, only an elementary determinant gap and the classical rational Matveev logarithmic lower bound. All exponents are integer and all square owners actual.

## 1. Statements

Fix integer b≥2, c≠0, constants γ,δ≥0, 0<ρ<1/2 and fixed integer k≥0. Among integer n∈(R,2R], count those with an actual prime p²|b^n+c such that

    log p≥R^(1−ρ),
    p−1=tV,  U=rad(V)≤R^γ,  ω(U)≤k,  log t≤R^δ.

As usual γ=0 permits a fixed radical bound, and δ=0 permits any fixed polynomial residual bound t≤R^β. Assume 2ρ+δ<1. Then the number of distinct such n is at most

    R^(γ+δ+ρ(k+4)+o(1)).

In particular this is density zero whenever γ+δ+ρ(k+4)<1, and for any fixed prime-power support k=1 and polynomial residual it reaches the height exp(R^(4/5+ε)) for arbitrary fixed ε>0. The result applies to every signed shift c and includes every repeated depth ≥2; there is no Wieferich or exact-order restriction.

There is also an arbitrary-support result (no bound on ω(U)): for any fixed K_0>0, replace the height condition by log p≥R/(log R)^K_0, and keep U≤R^γ, log t≤R^δ, δ<1. Then the distinct exponent count is

    R^(γ max(1,K_0)+δ+o(1)).

Consequently even without an omega cap, a density-zero result holds for γ max(1,K_0)+δ<1. For fixed support radical (γ=0) this reaches all fixed logarithmic powers K_0.

## 2. Dyadic logarithmic-height slices

Write X=b^n, Y=p−1, x=log X, y=log Y. Partition y into O(log R) dyadic intervals [L,2L], with L≫R^(1−ρ) in the first theorem, or L≫R/(log R)^K_0 in the second. Also y≤x+O_c(1)≤O_b,c(R). For each such slice choose a common integer J=max(4,ceil(K_b R/L)) with fixed K_b sufficiently large that Jy≥4x. Crucially Jy=O_b,c(R) now holds as well, and J≍_b,c R/L. Thus D=2J+1, J≤O(R^ρ) or J≤O(log^K_0 R), respectively.

Use the integral vector and rational local forms of the linked theorem:

    z_0j=(((−Y)^j)−1)/p,      1≤j≤J,
    z_1j=(−X(−Y)^j−c)/p,    0≤j≤J.

It has z_01=−1 and finite maximum norms 1. The logarithm H of the projective height is H=x+Jy−log p+O_c(1)≍_b,c R uniformly on the slice. At infinity choose coordinate forms; at each q|Ub choose the reference z_0J, all z_0j−z_0J (1≤j<J), all z_1j−z_1J (0≤j<J), and z_1J−c z_0J. All systems have determinant ±1 and integral coefficients. All normalized evaluations have absolute value ≤1, at finite places by primitivity and integrality and at infinity because the forms are coordinates.

The explicit normalized exponent upper array in the linked theorem has sum ≤−D−1/2; the same proof remains valid with omitted finite-place y mass log t and error O(J²(R^δ+log R))=o(R). This remains true if we retain only the valuations of V in the Y portion of the finite exponent array (instead of all q-adic valuations of Y). Indeed the total omitted logarithmic mass is precisely at most log t. The constant .5x margin before dividing by H suffices, as in the linked theorem. To see the exact sign, the sum of logarithmic upper bounds prior to division by H is ≤−DH+M−D log p+o(R), M=x+Jy, and M−D log p+H/2≤−x/2+O(1) from Jy≥4x. Any zero evaluations can be assigned to their fixed proper rational linear subspaces directly.

## 3. One-dimensional archimedean grid, support valuation grid, and elementary gap

Fix U and the slice. Let s=|S| for S consisting of infinity and primes q|Ub, so s=ω(U)+O_b(1). Put u=x/H,v=y/H,w=(log p)/H. Then

    u+(J−1)v=1+O_c(1/H),   w=v+O(1/H),   0≤v≤4/J.

Indeed H=x+Jy−log p+O(1) and log p−y=o(1). At infinity the normalized logarithmic bounds are min(0, i u+j v−w−1+O_c(1/H)). At finite places, the reference bound is 0; the zero-row differences have bound −j v_q', the one-row differences −u_q−j v_q', and cross difference −J v_q', where

    u_q= v_q(b) log(q)·u/log b  (zero if q∤b),
    v_q'=v_q(V)log(q)/H  (zero if q∤U).

In particular Σ_q v_q'≤v. Choose a mesh τ=1/(M_0 s J²) with sufficiently large fixed absolute M_0. Round v down and up to grid points v_lo,v_hi with difference at most τ. We need only this one global parameter; infer upper and lower bounds on u by

    u_hi=1−(J−1)v_lo+τ,
    u_lo=max(0,1−(J−1)v_hi−τ),

and choose w_lo=max(0,v_lo−τ). These are valid for large R because fixed O_c(1/H) errors are at most τ: s=O(log R), J²s=o(R) by 2ρ<1 or the logarithmic J size. Replacing O_c(1/H) in the arch bound by τ is likewise valid. Use u_hi,v_hi,w_lo in the arch array, and at finite places use the exact fixed base proportions defining u_q but with u replaced by u_lo. Round each v_q' down to mesh multiples for q|U, other places keep zero. All new exponents dominate the previous upper bounds and are nonpositive after capping arch at 0. Their total increase is O(sJ²τ)=O(1/M_0): for arch, u incurs O(Jτ) error with O(J) uses and v incurs τ error with O(J²) weighted uses; base finite u errors also sum O(J²τ) because the base proportions sum to one; support finite v errors sum O(sJ²τ). Thus the total rounded sum remains ≤−D−1/4. Relax negative entries in deterministic order to get sum exactly −D−1/4 as previously.

The v grid has O(sJ) possible values. Write k_U=ω(U). The k_U support grid indices are nonnegative integers whose sum ≤4 M_0 s J. For k_U≥1, s≤k_U+O_b(1) gives at most binom(4M_0 sJ+k_U,k_U)≤(C_b J)^k_U possible vectors; for k_U=0 there is just one. So the number of fixed exponent systems is O_b(sJ)(C_bJ)^k_U. In contrast to the previous EF proof, there is no grid for x_q, and no independent arch grid for u or w.

Now divide the possible logarithmic heights H, which range in [c_b R,C_b,c R], into O_b,c(D) bands with upper-to-lower ratio at most 1+1/(16D). Fix one band and one exponent system, with sum of exponents d_iv=−D−1/4 and all d_iv≤0. Suppose D candidate vectors z^(1),...,z^(D) in that band are linearly independent, and write H_min,H_max for their minimum and maximum logarithmic heights. Their determinant Δ is a nonzero rational integer. At each place apply its local linear form system to the columns; its determinant is ±1, so |Δ|_v equals the local determinant absolute value. The archimedean expansion gives

    |Δ|_∞ ≤ D! exp(Σ_l H_l + H_min Σ_i d_i,∞),

because all normalized exponents are nonpositive. At finite q∈S expansion and the ultrametric inequality give

    |Δ|_q ≤ exp(H_min Σ_i d_i,q),

using finite coordinate norms 1. Multiplying over S therefore gives

    ∏_(v∈S)|Δ|_v
       ≤ D! exp(D H_max−(D+1/4)H_min)
       ≤ D! exp(−(3/16)H_min) < 1

for large R, since log D!=O(D log D)=o(R), H_min≫R. But a nonzero integer determinant has product over S≥1 by the product formula and |Δ|_q≤1 at each omitted finite prime. This contradiction proves that all vectors in one such grid and height band span a proper rational subspace. Hence there is precisely no quantitative Subspace Theorem factor at all: at most one subspace per grid and band. Adding the O(D) possible zero-evaluation subspaces yields

    O_b,c(s J²)(C_b J)^k_U

proper rational subspaces per U and slice.

## 4. Count exponents per subspace, including stable regions at polynomial J

Each proper subspace gives A_0(Y)X+B_0(Y)=0 for integer polynomials of degrees ≤J, not both zero, as in the linked theorem. Use the root-band argument of the linked theorem. For completeness the resulting uniform count is as follows.

The near-root gap and stable-region comparison involve nonzero rational logarithmic forms with arguments the primes of U, b, and one rational t_1/t_2 (terms may be omitted). Their coefficient bounds are O(RJ). Matveev (2000) Corollary 2.3, p. 1219, exact dimension constant 2^(6l+20), directly checked in the prior proof, gives negative logarithmic lower-bound scale R^(δ+o(1)) uniformly. For fixed k this is immediate from the prime argument heights O(log R) and residual argument height O(R^δ+log R); without omega cap use AM-GM and U≥(ω(U)+1)! as in the linked theorem. Choose W=R^(δ+o(1)) dominating this scale. The log|Y| root bands of half-width W around roots of either polynomial give O(J) bands. Near any root there is at most one distinct candidate Y with |Y−root|≤Y e^(−W), and otherwise within any single band any two solution exponents differ by O_b(JW) via the distance-factor ratio estimate. Thus at most O(J²W) exponents are contributed by the bands.

Common-root or identically-zero-polynomial cases leave at most J fixed Y; these also have O(J²) exponents. Indeed each Y fixes p=Y+1, and p∤bc. Thus any two exponents producing the same p differ by a multiple of ord_p b>log_b p≫L, giving O(R/L+1)=O(J) possible exponents per fixed Y. This also bounds the near-root exceptional Y count by O(J²).

Outside the bands, the comparison of any two candidates in the same component gives either the excluded nonzero logarithmic form or the common exact identity X/Y^d=K_* for a positive rational K_* and |d|≤J. The dyadic slice now ensures h(K_*)≤x+|d|y=O_b,c(R), not O(JR). At any actual candidate p divides the numerator of the rational K_*(−1)^d+c unless it vanishes. If nonzero, its logarithmic height is O_b,c(R) and it has at most O(R/L)=O(J) distinct possible high primes. Each such p=Y+1 determines X exactly from the stable identity, hence at most one exponent n. Summing O(J) components gives O(J²) exponents. If the rational vanishes, the exact resonance forces d≥1 for large n and yields b^n+c=K_*(Y^d−(−1)^d), which has p-valuation exactly one since p∤cd and Y=p−1; impossible for an actual square owner. Consequently every proper subspace contributes O(J²W)=J² R^(δ+o(1)) exponents, uniform in the coefficients and U.

## 5. Sum the grids and supports

Each U and slice contributes O(s J^4)(C_bJ)^k_U R^(δ+o(1)). With k_U≤k fixed, J≤O(R^ρ), s bounded, and at most O(R^γ) choices of U, summing the O(log R) slices proves R^(γ+δ+ρ(k+4)+o(1)) as asserted.

For arbitrary omega but J≤O(log^K_0 R), use the same weighted Euler product as in the linked theorem with A=C_bJ. Choose σ=max(1,K_0)+1/sqrt(loglog R). Then A^(1/σ)/(σ−1)=o(log R) by the same split at A^(1/σ), so the weighted sum over squarefree U≤R^γ is R^(γ max(1,K_0)+o(1)). All extra s J^4 factors and slices are subpower. This proves the second theorem.

The elementary determinant is applicable here precisely because the logarithmic heights of candidate vectors in a dyadic y-slice are all comparable and each height band may be made short. It would not by itself imply a finite number of exceptional subspaces over unbounded heights. Neither theorem treats unrestricted coindices or polynomial-height primes, and neither settles squarefree-infinitude.

## 6. Offset neighbors

Both theorems hold with \(p-1\) replaced by \(p-a\) for a fixed nonzero integer \(a\), or a prescribed menu of \(R^{\alpha+o(1)}\) nonzero integer offsets, with the exponent of the exceptional count increased by \(\alpha\). Individual \(\log|a|\le R^\kappa\) are allowed, where \(\kappa<1-\rho\) in the polynomial-gap theorem and \(\kappa<1\) in the logarithmic-gap theorem. The menu cardinality and individual magnitude are separate assumptions.

Indeed, set \(Y=p-a>0\), \(C_j=(-a)^j\), and use \(z_{0j}=(Y^j-C_j)/p\), \(z_{1j}=(XY^j+c C_j)/p\) with the same index sets. These are integral and \(z_{01}=1\); \(H=x+Jy-\log p+O_c(1)\) and \(\log p-y=O(|a|/p)\). At finite places \(q\nmid a\), take reference \(z_{0J}\), differences \(z_{ij}-(C_j/C_J)z_{iJ}\) for the two rows as before, and cross form \(z_{1J}+cz_{0J}\). They are \(q\)-integral, unimodular over \(\mathbb Q\), with determinant \(\pm1\). Their valuations bound the same monomials as in Section 2. At \(q\mid a\), \(v_q(Y)=0\); take all \(z_{0j}\), reference \(z_{10}\), and \(z_{1j}-C_jz_{10}=Xz_{0j}\) for \(1\le j\le J\). This unimodular system gives \(J\) entries bounded by \(-u_q\) in the normalized exponent array, exactly the same total valuation bound. All other entries have bound zero. Thus the compact grids and elementary determinant argument are unchanged.

For each fixed \(Y\) the prime is now \(p=Y+a\); all fixed-prime and root-band bounds are unchanged. Stable relations give \(p\)-divisibility of the numerator of \(K_*(-a)^d+c\), of logarithmic height \(O(R+J\log|a|)=O(R)\). If that rational number vanishes then \(d>0\), since otherwise \(X=K_*Y^d\le\exp(o(R))\), contradicting \(x\asymp R\). In the resonant case \(b^n+c=K_*(Y^d-(-a)^d)\). As \(p\) exceeds \(|a|,|c|,J\), the value of the derivative at \(-a\) is a \(p\)-unit and \(K_*=-c/(-a)^d\) is a \(p\)-unit. Hence the valuation is exactly one, excluding actual square ownership. All counts hold separately for fixed \(a\); sum over the allowed menu.
