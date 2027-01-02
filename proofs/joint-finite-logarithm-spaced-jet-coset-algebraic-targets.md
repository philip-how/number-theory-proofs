# Algebraic-target version of joint spaced-jet coset bound
2 January 2027. Combines the [joint spaced-jet coset proof](joint-finite-logarithm-spaced-jet-coset-union.md) and the [Hilbert-function algebraic target theorem](joint-rational-fermat-colors-algebraic-target-varieties.md). Actual finite logs for distinct nonzero dilations, arbitrary coset d, k fixed.

Let I⊂F_p[Y_1,...,Y_k] be an ideal with quotient Hilbert function H_I(D)≪_{K0}(D+1)^{k-s}, fixed 1≤s≤k. In the same notation as joint spaced-jet note, count x∈aH for which (f(a_i x))_i∈V(I). Then
 # ≪_{k,K0} min(d, max(d(p/d²)^{s/(k+s+1)}, d^{1−s/(2k)})).        (1)
Uniform moving coefficients and coset. This recovers joint fixed target exponent s=k and global Hilbert theorem at d≈p. Also for arbitrary moving nonzero fixed bounded-degree hypersurface R(X,Y_1,...,Y_k)=0, the same holds with s=1 (uniform coefficient dependence).

Proof: use identical local pivot-jet nonvanishing with A C^k+(k+2)C^{2k}≤d. Auxiliary has coefficient count m A E C^k (m=(p−1)/d), degree O_k(p(E+C)). On coset substitute X^d=a^d,t=X; for each j<J require all coefficients of X in polynomial of Y to vanish in quotient by I. Combined X-degree ≤A+E+kj, total degree Y≤k(C−1). Thus homogeneous constraints O_{k,K0}(J(A+E+J)C^{k-s}), exactly as Hilbert target theorem; at matching x gives multiplicity≥J except poles.
Take U=(d²/p)^{1/(k+s+1)}, C=floor(c_k min(U,d^{1/(2k)})), A=floor(d/(2 C^k)), E=C. If min(...) bounded, desired scale ≳d, so trivial. Otherwise C≫1 and choose c_k small fixed so (k+2)C^{2k}≤d/2. Then A C^k≥d/3 eventually and A≥C up to constant because C≤d^{1/(2k)}. Unknowns ≥(p−1)C/3.
Let B0=p C^{1+s-k}, T=min(√B0,B0/A). Choose J=floor(ε_{k,K0} T), sufficiently small ε. Both T branches grow as C→∞: B0/A≥(p/d) C^{1+s}, p≥d; B0≥d^{(k+s+1)/(2k)} for s-k+1≤0, otherwise ≥p. J<p since √B0≤√(p C) and C<p. Constraint count ≪ J(A+E+J)C^{k-s} ≤ O(ε B0 C^{k-s})=O(ε p C), smaller than unknown count. Hence root count ≪p C/J≈max(√p C^{(k+1-s)/2}, A C^{k-s}). First term ≤d/C^s because C≤U, second comparable d/C^s. Substitution of C gives (1).

For input-dependent hypersurface, if R depends only on X use degree root bound. Else perform the weighted-degree division from algebraic-target note: highest-weight monomial L(X)Y^b unique, b≠0, at most O(C) recursive reductions per branch due strictly declining integer weight, common denominator L(X)^{O(C)}, polynomial X-degree overhead O(C), final O(C^{k−1}) standard monomials. Impose zero coefficients after clearing fixed denominator for each j; constraints O(J(A+E+J+C) C^{k−1}), same as above, exclude ≤deg L roots. Thus s=1 bound with arbitrary moving coefficients.

Native application: actual p²|2^n±1 with native order d, offset list distinct modulo d, companion digits W_i(u)=q_p(1+2^{u+t_i})=−f(−2^{u+t_i})/(1+2^{u+t_i}), x=2^u in any exponent coset of order d'. Any fixed bounded-degree nonzero polynomial relation R(x,W_1,...,W_k)=0, after clearing products of linear denominators 1+2^{t_i}x, becomes nonzero bounded-degree polynomial relation in X and finite logs Y_i (rational scaling invertible). Excluding at most k singular points, fraction of matches in that coset is at most
 O_{k,degR}(min(1,max((p/(d')²)^{1/(k+2)}, (d')^{-1/(2k)}))).
This applies to arbitrary moving coefficient algebraic graph dependencies among k jointly observed actual companion digits. If p=o((d')²), fraction tends zero. Not a generic isolated squareowner exclusion; it excludes concentration in simultaneous low-complexity profiles.


## Growing-degree input-dependent hypersurfaces on joint finite-log subgroup cosets
The [rectangular multiple-space codimension method](joint-rational-fermat-colors-rectangular-degree-relation.md) improves the fixed-degree input-dependent coset bound by avoiding division entirely.

Let k fixed, distinct nonzero dilations a_i∈F_p, F_i(x)=f(a_i x), f finite logarithm; S=aH coset of order d. Any nonzero R(X,Y_1,...,Y_k) over F_p of total degree D≥1 (arbitrary moving coefficients and degree) obeys
 #{x∈S: R(x,F_1(x),...,F_k(x))=0}
  ≪_k min(d, max(D^{(k+1)/(k+2)} d (p/d²)^{1/(k+2)}, D d^{1−1/(2k)})).  (1)
No irreducibility hypothesis. In particular ≤O_k(D) times previous fixed-degree scale. For k=1 first term D^{2/3}(pd)^{1/3}, matching known single-log scale in its applicable regime.

### Proof
Use unchanged joint coset auxiliary P(X,t,Y_1,...,Y_k,W) from the [joint spaced-jet proof](joint-finite-logarithm-spaced-jet-coset-union.md): degrees X<A,t<E,Y_i<C,W<m=(p−1)/d. Nonzero specialization Ψ via spaced jets when A C^k+(k+2)C^{2k}≤d, numerator degree O_k(p(E+C)). On coset replace W=a^d,t=X after j iterations of polynomial-cleared derivative Δ. Y exponents individually<C; X degree bounded by M_j−1 with M_j=A+E+kj (loose).
Instead of reducing by R, require each resulting polynomial P_j to lie in the subspace of its rectangle spanned by actual multiples R*T with deg_X T<M_j−D, individual deg_{Y_i}T<C−D. All such products lie in original rectangle by total deg R=D. Multiplication by nonzero R injective (polynomial ring integral domain), so this linear subspace has dimension exactly (M_j−D)(C−D)^k when D<C and D<M_j. Ambient dimension M_j C^k. Its codimension at most
 M_j[C^k−(C−D)^k]+D(C−D)^k
 ≤ k M_j D C^{k−1}+D C^k ≪_k D M_j C^{k−1},
since M_j≥A≥const*C in parameter choice. Imposing membership therefore costs at most O_k(D J(A+E+J) C^{k−1}) conditions for j<J. At any root of R(x,F_i(x)), all identities P_j vanish because true polynomial divisibility; no exceptional leading coefficient roots, no specialization denominators. Exclude only k derivative poles. If J<p then root multiplicity≥J in nonzero Ψ. Unknown count m A E C^k.

### Parameters and final estimate
Put U_D=(D d²/p)^{1/(k+2)}, V=min(U_D,d^{1/(2k)}). Desired bound scale is D d/V. If D/V bounded below by fixed small constant use trivial d; otherwise take c_k>0 sufficiently small constant, C=floor(c_k V) with D<C/2 and C large (bounded C yields trivial since D≥1). Set A=floor(d/(2C^k)), E=C. By C^{2k}≤c_k^{2k}d, spaced independence holds, A≥const C and A C^k≥d/3 for sufficiently large d (bounded d trivial). Unknowns≥(p−1)C/3.
Put B0=p C^{2−k}/D, T=min(√B0,B0/A), J=floor(ε_k T). Both branches tend to infinity as C grows: B0/A≥(p/d)·2C²/D≳C, while p≥d≥C^{2k} gives B0≥C^{k+2}/D≫C^{k+1}. Also √B0≤√(p C)<p for large p, since k≥1 and C<p. Thus 1≤J<p. With small ε_k, constraint count
 O_k(D J(A+E+J) C^{k−1}) ≤O_k(ε_k D B0 C^{k−1})=O_k(ε_k p C)
is strictly below unknown count. Obtain count ≤k+O_k(p C/J)=O_k(max(√(D p) C^{k/2}, A D C^{k−1})).
Because C≤U_D, first term ≤D d/C (equivalent C^{k+2}≤D d²/p), and second ≤D d/C by A≤d/C^k. Hence bound O_k(D d/V), equivalent to (1), plus trivial d as needed.

### Actual companion application
At a true native p² owner with order d and q_p(2)=0, k distinct fixed offsets t_i give W_i(u)=q_p(1+2^{u+t_i})=−f(−2^{t_i}x)/(1+2^{t_i}x), x=2^u. A nonzero degree-D polynomial relation in x and the k actual W_i becomes a nonzero polynomial in x,F_i(x) of total degree ≤(k+1)D by multiplying all denominators (1+2^{t_i}X)^D; substitution is invertible in F_p(X)[Y]. Exclude at most k singular positions. On any exponent coset of order d', (1) applies with D inflated only by fixed factor and d replaced by d'. Thus any bounded-support degree D=o(min((d'²/p)^{1/(k+1)},d'^{1/(2k)})) gives a proportion-o(1) number of matches when these scales diverge. This does not cover arbitrary high-coindex p≥(d')² or prove squarefree rows, but excludes growing-degree actual joint graph concentrations in the established low-height corridor.
