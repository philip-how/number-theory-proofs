# Explicit rank-refinement bound for uniform primitive odd kernels

This strengthens the effectivity construction in [the uniform bounded-support Jacobi proof](fermat-uniform-bounded-support-polyhedral-jacobi.md), §5 by replacing the abstract Noetherian termination with a bounded number of rank increments, and bounding all state parameters explicitly. It is still an actual odd-kernel upper-tail theorem, not generic singleton exclusion. Constants deliberately enormous.

Use the notation A,P0,k,d_I from that proof, §§1–5; let N=2^m be an upper bound for the coordinate dimension, where k≤m is fixed. Fix the small-rank patterns L_I=1, L_I=2, or ≥3, defining the sign function exactly as there.

## 1. Exact-relation saturation and uniform rank count

Instead of recording only the residue h(l), record each additional actual relation as an integer vector (l,n) satisfying

    U(l)=sum_I l_I d_I = n A/P0.

For |l_I|≤R, every possible n has |n|≤N P0 R because d_I≤A. Thus there are finitely many choices for each new frequency.

At a state let V be the rational span of the asserted vectors in Q^(N+1) (use actual dimension 2^k if smaller), and Gamma=V intersect Z^(N+1). Reject the state if projection (l,n)→l is noninjective on V: a true input gives U(l)=n A/P0 on all of V, so (0,n≠0) is impossible. For every true input all integral vectors in Gamma are exact relations, by linearity. The projected lattice Lambda=pi(Gamma) has a well-defined homomorphism h(l)=n mod2P0. As in root, its rational Haar coset model contains all actual positions of each residue class a.

A missing Fourier moment outside Lambda is a true relation with l not in Lambda. Upon recording the exact integer n (not just residue), (l,n) is outside V; otherwise it would be in Gamma. Thus this refinement strictly increases rank, and there are at most N such steps in each fixed-prime stage. Adding an omitted small prime to P0 is done as in root §5, resetting V=0. There are at most m prime additions, so at most m+N(m+1) child steps total along any path. This argument even works for inconsistent/empty states since noninjective V is discarded and all remaining models exist.

## 2. Explicit denominator bounds for the model

Suppose P0≤T and every coordinate of every asserted relation vector has magnitude ≤T, T≥1 an integer. Choose r≤N linearly independent asserted vectors (l_i,n_i). Projection l_i independent by the rejection criterion. Form r×dimension matrix L of rows l_i. If r>0 choose an invertible r-column pivot matrix L_J with determinant Delta≠0; r=0 use Delta=1. Put

    U=N! T^N,   Vmax=N! U^N.

Then |Delta|≤U. A connected kernel parameterization is given by an integer matrix W whose columns have free coordinates Delta times standard basis and pivot coordinates given by minus the adjugate of L_J applied to the corresponding nonpivot column. Its entries have magnitude ≤U by cofactor/determinant bounds, and its image from the free torus is surjective onto the connected component H0 of the kernel of the row characters. Indeed its real span is the full kernel of L. Saturating the asserted relation lattice changes only the finite component structure, not this tangent space.

Any connected component of the model coset lies in solutions of L x = a(n_i)/(2P0) modulo Z^r. At some real point in a chosen component lift these equations to equalities using integer offsets. Set the free coordinates to zero, solve pivot coordinates over Q. The resulting rational point x0 is in the same component, since its difference from the original lift belongs to the real kernel of L and all projected Gamma rows lie in the rational row span. Its denominators divide 2P0|Delta|. Thus each component has parametrization x0+W y, y on a free standard torus.

Pull back the sign function to the parameter unit cube. Each sign boundary is a rational hyperplane with integer coefficients bounded by U in magnitude (coordinate row of W), RHS denominator dividing 8P0|Delta|, and there are finitely many such pieces. Constant coordinates on boundaries use the prescribed sign. Including cube boundaries, every vertex is the solution of a full-rank system of free-dimension linear equations with integer coefficient determinant of absolute value at most Vmax. This follows by choosing linearly independent active supporting normals; sign cells are bounded polytopes. Hence the common integer

    J=8P0 U! Vmax!

is divisible by all these vertex denominators, fixes all rational component translations, is even, and is divisible by P0. No bound on the number of cells/components is needed. This J works for root's rational-polyhedral correlation lemma across all a and components.

## 3. Explicit nonzero-correlation gap and finite Fourier cutoff

Use N+1 t-values t_j=1+jJ, 1≤j≤N+1. The model mixture polynomial in 1/t has degree ≤N and value phi(P0)/P0≥1/P0 at t=1. Node spacings satisfy |1/t_i−1/t_j|≥1/((N+2)^2 J) for i≠j; all Lagrange numerator factors at argument 1 have modulus≤1. Therefore the Lagrange weights have modulus at most ((N+2)^2 J)^N. At least one t=t_j has correlation magnitude ≥

    c=1/[P0 (N+1) ((N+2)^2 J)^N].

Polynomials may have lower degree; interpolation still works. This c is an explicit conservative lower bound, so all smoothing below use c even if the chosen actual model correlation is larger.

Small omitted-prime threshold Rprime=ceil(t+8m/c+1), giving deleted proportion <c/8 if every omitted prime exceeds Rprime; t then coprime to full 2A. Otherwise add a bounded omitted prime to P0, reset relations and restart as root §5.

For finite projected coordinates of the model, all points have denominator dividing 2P0|Delta| (W row zero), hence separation ≥1/(2P0 U) among distinct points. Choose continuous periodic piecewise-linear replacements of the finitely assigned signs, modulus≤1, exact on these projections, Lipschitz constant ≤4P0 U; if a single point choose constant. t fixes each such projection. Actual positions lie on the model coset, so exactness also holds for them.

For continuous projected coordinates use sign replacements outside bands of half-width epsilon=c/(10^4 N) around each jump, and continuous majorants of the bands, supported within half-width 2epsilon. Each replacement/majorant may be chosen with Lipschitz constant ≤2/epsilon. At z and t z these model marginals are uniform circle measure. Write Q for the product of all replacements, Werr for twice the sum of the relevant majorants; pointwise |F(z)F(tz)−Q(z)|≤Werr(z), model integral Werr≤32N epsilon. Both functions are continuous periodic, |Q|≤1, 0≤Werr≤4N; in the torus sup metric their Lipschitz constants are ≤

    L=10^6 N² t P0 U/c.

Indeed each composed sign/majorant contributes at most t times its single-coordinate Lipschitz bound and there are at most 2N factors for Q or 2N majorants each weighted 2. This L safely dominates all.

Set delta=c/(1000 L), K=ceil(10^12 N² L²/c³). Product Fejer convolution with one-dimensional order K has Fourier frequency cube |l_I|≤K. For either continuous function the uniform error is bounded by L delta + 2 supnorm · N /(4(K+1)delta²): on the delta-box use Lipschitz continuity, outside use union bound and the Fejer kernel tail ≤1/[4(K+1)delta²], from sin(pi x)≥2|x| for |x|≤1/2. This error is <c/100 by the displayed constants. If all actual and model moments in that cube match, Q and Werr integrals each differ by <2c/100. Thus the normalized mixture of true relaxed correlations differs from the model by <c/4 (model Werr≤.0032c; actual Werr additionally differs by <.02c). After deleted proportion <c/8, |S(A,t)|/A≥c/2.

If some moment fails to match, record the exact relation vector with |l_I|≤K, |n|≤N P0 K. This is a rank increase in §1.

## 4. A fully explicit recursive constant (not remotely practical)

All state bounds can be dominated by monotonic scalar recursion initialized T0=1. For any integer T define

    U(T)=N!T^N,
    V(T)=N!U(T)^N,
    Jmax(T)=8T U(T)! V(T)!,
    tmax(T)=1+(N+1)Jmax(T),
    cmin(T)=1/[T(N+1)((N+2)^2Jmax(T))^N],
    Lmax(T)=10^6 N² tmax(T) T U(T)/cmin(T),
    Kmax(T)=ceil(10^12 N² Lmax(T)²/cmin(T)³),
    Rmax(T)=ceil(tmax(T)+8m/cmin(T)+1),
    next(T)=max(T+1,T Rmax(T),N T Kmax(T)).

If state P0 and all asserted vector entries are ≤T, all child P0 and vector entries are ≤next(T), by §§2–3. For smaller coordinate dimension use N everywhere as upper bound. Run this scalar recursion for M=m+N(m+1) steps to get Tfinal, covering every state on every branch by §1. At any terminal successful state the CRT/Weil argument of root gives D/A²≥c²/[4·4^k(t−1)^4] for D<A² and 2A+1>t, A>3. Trivial cases D≥A² or A≤3 or 2A+1≤t give at least 1, 1/9 or 1/t² respectively. Consequently a valid explicit global constant for every A with at most m odd prime support is

    c_m = cmin(Tfinal)^2 / [4 · 4^m · tmax(Tfinal)^4].

All functions are positive explicit integer/rational operations, so this is a numerical formula, not just recursion over an unspecified finite tree. No optimized complexity asserted. One may replace constants by decreasing minima over m to force monotonicity. As a modest growing-support corollary, define an explicit extremely slow threshold sequence A_m≥c_m^(−m), strictly increasing, and m(A)=max{m:A_m≤A}; then D≥A^(2−1/m(A)) whenever the number of odd prime support factors of A is ≤m(A). This allows unbounded support at a fantastically slow effective rate. Still only upper-tail repeated-owner control.

