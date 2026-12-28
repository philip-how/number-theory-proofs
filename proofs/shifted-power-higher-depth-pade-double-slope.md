# Fixed-radix higher-power divisors: effective double-depth slope via Padé and an unconditional additive gap

28 December 2026. A new elementary effective coefficient and a classical-Subspace additive improvement. This supersedes the earlier inverse-truncation and second-carry slopes in these fixed residue classes. It is an actual higher-power owner theorem, not generic fixed-shift squarefree infinitude.

## Theorem

Fix integers e≥2, b≥2, a≥1, s≥1, r≠0, and shift sign ε=±1. Suppose positive integers D,k,m,n satisfy
                    sD=k b^m+r,   D^e|(b^n+εa)>0.
Then:
1. **Effective:** n≥(2e+1)m−O_{a,b,r,s,e}(1) for sufficiently large m, uniformly k and the cofactor.
2. **Unconditional additive gap:** n−(2e+1)m→+∞ along actual hits as m→∞ (ineffective; uses classical fixed-coefficient S-adic Subspace theorem).
3. **Moving subheight rational residues:** for e,a,b fixed but signed r≠0,s≥1 varying with log(|r|s)=o(m), liminf n/m≥2e+1 unconditionally.

No coprimality assumption, no primality of D. For e=3,4,5,6 slopes are 7,9,11,13. For e=2 this bound is not competitive with the previously established stronger square bounds in special integral residue classes. For growing e this proof has not yet established uniform constants. All statements concern a small rational residue relative to the deep radix, not arbitrary residues.

## 1. First inverse carry and size partition

Set X=b^m, κ=k/r (signed rational), Q=(b^n+εa)/D^e positive integer, Q0=ε r^e Q/(a s^e). Then
 (1+κX)^e Q0=1+ε b^n/a.
Use coefficients b_i=(−1)^i binom(e+i−1,i), inverse truncations R_j(T)=Σ_{i<j} b_i T^i, and integer polynomial
 P_j(T)=((1+T)^e R_j(T)−1)/T^j.
It has degree e−1 and constant term −b_j≠0. Choose fixed integer J>e+1 and C=a s^e |r|^{J+e}. For each j≤J+1 with n≥jm, exact subtraction gives
 Q0−R_j(κX)=[ε b^n/a−(κX)^j P_j(κX)]/(1+κX)^e.
For each rational prime ℓ|b, v_ℓ(1+κX)=0 for large m and the numerator has valuation at least j v_ℓ(X)−max(v_ℓ(a),(j+e−1)v_ℓ(r)). Multiplying by C clears all rational denominators and compensates for this loss. Thus Q0−R_j(κX) lies in (X^j/C)Z.

The equality Q0=R_j(κX) is impossible for large m, uniformly k: it would force r^{j+e−1}b^n=ε a(kX)^j S_j(kX), where S_j(T)=r^{e−1}P_j(T/r) is a fixed nonconstant integer polynomial with nonzero constant. Its prime factors lie in support br, with valuations bounded by v_ℓ(S_j(0)) for ℓ|b by exact valuation at large X, and (j+e−1)v_ℓ(r) otherwise by the integer equality. Hence |S_j(kX)| bounded, contrary to polynomial growth.

Choose fixed λ>0 so that λ Σ_{i≤J} binom(e+i−1,i)≤1/(4C). For j=1 or k^{j−1}≤λX, |R_j(κX)|≤X^j/(4C) for large X, since |κ|≤k. Starting n≥m (D≥kX/(2s), e≥2), induction gives n≥jm and |Q0|≥3X^j/(4C), using the lattice and nonzero difference. The next admission follows from N=b^n+εa≥c k^e X^{e+j}, forcing n≥(j+1)m. Choose largest eligible j≤J. If j=J, this gives n≥(e+J)m−O(1), stronger than (2e+1)m. Else k^j>λX, so k≥c X^{1/j}; consequently
 N≥c k^e X^{e+j},  n≥(e+j+e/j)m−O(1).                    (1)
Writing Q0=R_j(κX)+B X^j, B∈(1/C)Z, we have
 |B|≤(4/3)|Q0|/X^j
since |R_j|≤X^j/(4C) and |Q0|≥3X^j/(4C). Constants throughout can be made effective from the fixed finite list of polynomials and integers.

## 2. Exact diagonal Padé approximants

Define a rational function analytic at zero
 F_j(T)=−P_j(T)/(1+T)^e=Σ_{h≥0} b_{j+h} T^h.
For any fixed integer 1≤l≤e−1, there are rational polynomials U,V with deg U≤l, deg V=l, V(0)=1, gcd(U,V)=1, satisfying
                   V(T)F_j(T)−U(T)=O(T^{2l+1}).             (2)
Proof: write V=1+Σ_{s=1}^l v_s T^s. Vanishing coefficients at indices h=l+1,...,2l gives l equations for v_s. Strip row signs (−1)^{j+h} and column signs (−1)^s, obtaining matrix (h_{j+l+i−s}(1^e))_{1≤i,s≤l}, where h_q(1^e)=binom(e+q−1,e−1) is the complete homogeneous symmetric polynomial. Its transpose is the Jacobi–Trudi matrix for rectangle partition (j+l)^l, so determinant equals the positive Schur value s_{(j+l)^l}(1^e)>0 (l≤e; positivity follows e.g. semistandard tableaux). This gives a unique rational normalized solution. Cramer's rule replacing the last column by the RHS corresponds, up to signs/column permutation, to columns indexed s=0,...,l−1; determinant is the Schur rectangle (j+l+1)^l at 1^e, again nonzero. Hence v_l≠0. Define U as the first l+1 coefficients of VF_j, giving (2). If U,V had a common nonconstant factor, its constant term nonzero since V(0)=1, cancellation and renormalization would give another normalized solution with degree V<l and the same approximation order, contradiction. This proves (2).

This finite linear algebra can use Jacobi–Trudi as standard symmetric polynomial identity; no analytic transcendence hypothesis. All coefficients and Bézout resultants are computable exactly for fixed e,j,l.

## 3. Padé carry and size improvement

Suppose n≥(j+2l+1)m. Actual normalized equality gives
 (1+κX)^e B = ε b^n/(a X^j)−κ^j P_j(κX).
Multiply by V and subtract κ^j U(1+κX)^e:
 (VB−κ^j U)(1+κX)^e
   = V ε b^n/(a X^j)+κ^j[−V P_j−U(1+κX)^e],
where all polynomials are evaluated at κX. The polynomial in brackets vanishes to order 2l+1 at zero by (2). All rational denominators on both sides are bounded by fixed integers independent k,X; for ℓ|b, (1+κX)^e is a unit for large X. Clear denominators and use n admission to obtain
                        VB−κ^j U ∈ (X^{2l+1}/C_l) Z          (3)
with fixed computable positive integer C_l.

The expression (3) is nonzero for large X uniformly k. If zero, V(κX)B=κ^j U(κX). Substitute κX=kX/r and clear fixed denominators to obtain integer polynomials U_*,V_* in kX and fixed-denominator equality. They have no common root since U,V coprime, so their evaluated integer gcd divides a fixed nonzero integer by polynomial Bézout identity. Also gcd(k,V_*(kX)) divides the fixed nonzero constant V_*(0), because V(0)=1. Clearing B's fixed denominator and r^j, equality would force V_*(kX) to divide a fixed integer times k^j U_*(kX), hence |V_*(kX)| bounded by constant independent k (use gcd of V,U and gcd of V,k^j). But deg V=l≥1 gives |V_*(kX)|≫X^l, contradiction.

Since deg U,V≤l, κ=k/r with fixed r≠0, the nonzero (3) implies
 X^{l+1} ≪ k^l |B|+k^{j+l}.
If k^{j+l}≫X^{l+1}, then (1) gives N≫X^{e+j+e(l+1)/(j+l)}. Otherwise |B|≫X^{l+1}/k^l. By |B|≤(4/3)|Q0|/X^j, this gives N≫k^{e-l} X^{e+j+l+1}, and using k≥cX^{1/j} and l≤e−1 yields N≫X^{e+j+l+1+(e−l)/j}. In either case
 n/m ≥ min(e+j+e(l+1)/(j+l), e+j+l+1+(e−l)/j)−O(1/m).      (4)

## 4. Bootstrapping to slope 2e+1

If j=1 or j≥e, (1) already gives n≥(2e+1)m−O(1). For 2≤j<e, apply (4) successively l=1,...,e−j, using (1) as l=0 initial estimate, which is the minimum of the same displayed branches at l=0. To justify admission n≥(j+2l+1)m, the previous l−1 bound gives lower exponents
 e+j+e l/(j+l−1),   e+j+l+(e−l+1)/j.
Both exceed j+2l+1 by fixed positive margin for l≤e−j: e≥j+l implies
 e(1+l/(j+l−1))≥j+2l+l/(j+l−1)>2l+1
since j≥2, and e−l−1+(e−l+1)/j>0 since e−l≥j≥2. Thus every step admissible for large m. At l=e−j the first exponent in (4) equals
 e+j+e(e−j+1)/e=2e+1,
and the second equals 2e+2. Hence all partition branches give the asserted effective 2e+1 slope. Because e and j≤J fixed, there are finitely many steps, each with computable constants and positive admission margins, so effectivity is uniform k.

## 5. Unconditional additive gap beyond 2e+1

Suppose n≤(2e+1)m+K for fixed K along infinitely many hits with m→∞. The effective lower bound fixes the integer h=n−(2e+1)m after subsequence. Pass also to fixed partition j<J. In j=1 or j≥e cases (1) forces j=1 or e, and then k comparable to X^{(e−j+1)/e}; |Q0| comparable to X^j follows from first lower bound and N upper bound. For 2≤j<e, final l=e−j in (4) cannot take second branch (exponent 2e+2); first branch forces k≥c X^{(e−j+1)/e}, and N upper bound with |Q0|≥c X^j gives matching upper bound on k and |Q0|. Thus in all cases B=(Q0−R_j(κX))/X^j is a bounded rational on a fixed-denominator lattice. Pass to fixed B.

The exact equality is now a fixed polynomial equation in X,k:
 (1+(k/r)X)^e [R_j((k/r)X)+B X^j] = 1+ ε b^h X^{2e+1}/a.
This is nonzero as a polynomial in the variable k (its term of degree e+j−1 has nonzero coefficient for j≥2; for j=1 the coefficient of k^e is proportional to 1+BX, a nonzero polynomial).

By the classical Newton–Puiseux theorem, roots of this fixed algebraic equation near X=∞ lie on finitely many convergent Puiseux branches, with algebraic coefficients and finite pole part. Select a branch containing infinitely many of the observed real k; for sufficiently large positive X, fix its real choice on that ray. There is a fixed positive ramification integer d0 such that, after fixing m mod d0 =r0 and writing X=b^{r0} T^{d0}, T=b^{floor(m/d0)}→∞,
                         k=P(T)+O(T^(−1)),
where P is a fixed polynomial with real algebraic coefficients. Its degree d≥1 because k grows by a fixed positive power of X. The coefficients can be taken real since the chosen branch has real values on an infinite sequence.

Apply the classical S-adic Subspace theorem in fixed dimension d+2 to the primitive integer vector (k,T^d,T^{d−1},...,1). Archimedean forms are k−P(T), T^d,...,1 and at the fixed primes of b the coordinate forms. They are linearly independent at every place. Since T is an S-unit, their unnormalized product is O(T^−1) (each power of T is canceled by its finite factors, and the finite |k| product is ≤1). Height is comparable with T^d, so the product is ≤H^{-ε0} for some fixed ε0>0 eventually. The Subspace theorem gives finitely many proper rational subspaces. On an infinite subsequence a nonzero rational relation holds; its coefficient of k must be nonzero, since a nonzero polynomial in T cannot vanish at infinitely many T. Hence k=Q_1(T) exactly for a fixed rational polynomial Q_1.

Now substitute into the preceding exact algebraic equation, with X=b^{r0}T^{d0}. It holds at infinitely many T, so is a formal polynomial identity. But nonconstant polynomial 1+Q_1(T)b^{r0}T^{d0}/r occurs squared (e≥2) on left, and would divide the squarefree binomial 1+(ε b^h/a)b^{r0(2e+1)}T^{d0(2e+1)} twice, impossible in characteristic zero. Contradiction proves the unconditional additive gap. This argument needs only fixed-coefficient Subspace theorem and Newton–Puiseux, not moving-target approximations. It makes no effective threshold claim.

## 6. Moving subheight rational residues

For fixed e,a,b with log(|r|s)=o(m), the same effective coefficient survives asymptotically. All denominator constants and coefficient/Bezout clearing factors involving r,s are X^{o(1)} (fixed degrees; the Padé U,V depend only on fixed e,j,l). The initial exceptional polynomial S_j(T) has subheight coefficients and nonzero integer leading coefficient, grows ≥X^{e−1}/2, whereas its prime support valuation bound is X^{o(1)} (total log cost outside b bounded by (j+e−1)log|r|, and constant-term valuations at b are o(log X)). Thus truncations remain nonzero. Choose λ=X^{-o(1)} as in finite partition; induction gives N≥k^e X^{e+j−o(1)} and k≥X^{1/j−o(1)} when j<J.

In the Padé nonzero step, clearing U(κX),V(κX) denominators via r powers gives integer polynomials U_*,V_* with coefficients X^{o(1)} and nonzero resultant with magnitude X^{o(1)} (bounded degree, resultant determinant). V_*(0) also nonzero subheight. If (3) vanished, divisibility would give |V_*(kX)|≤X^{o(1)} by the same gcd argument, contrary to its leading integer coefficient and subheight lower coefficients at kX≥X. The carry lattice denominator is X^{o(1)}, hence size alternatives yield (4) with o(1) in place of O(1/m). The strict admission margins in the finite bootstrap are unchanged. This proves liminf≥2e+1 with moving subheight residues. The fixed polynomial hypothesis in the Puiseux argument fails when residues move; no unconditional additive gap is asserted in that scope.

## Scope

All claims are unconditional: elementary effective fixed-depth coefficient, ineffective fixed-parameter additive gain, and moving-subheight asymptotic coefficient. The generalized conductor and polynomial denominator estimates are exact p-adic valuations; no ordinary-prime, prime-power base, moving-field Subspace theorem, ABC, or GRH condition. The result does not control arbitrary residues, arbitrary growing e, or squarefreeness infinitude of a fixed shift.

## 7. Unconditional linear refinement of the 2e+1 fixed-radix Padé slope

This section strengthens the fixed-depth, fixed-rational-residue theorem above. Keep all of its assumptions and notation: fixed integers e≥2,b≥2,a≥1,s≥1,r≠0, shift ε=±1, sD=kX+r, X=b^m, D^e|(b^n+εa)>0. Then unconditionally
                      liminf_{m→∞} n/m ≥2e+1+1/(e+1).
The threshold is ineffective because the proof uses the already established unconditional additive gap, not because of any external hypothesis.

Choose J>e+2 in the finite first-truncation partition, and write Q0=R_j(κX)+B X^j, κ=k/r. For 2≤j≤e, apply the exact Padé size inequality (4) one more time with l=e−j+1≤e−1. Its admission n≥(j+2l+1)m=(2e−j+3)m follows for sufficiently large m from the unconditional additive gap n−(2e+1)m→∞. The two size exponents are
 e+j+e(e−j+2)/(e+1)=2e+1+(j−1)/(e+1),
 e+j+l+1+(e−l)/j=2e+3−1/j.
Both are at least the desired slope. For e<j<J, monotonicity of j+e/j on j≥e+1 gives the baseline lower slope ≥2e+1+e/(e+1). The j=J branch is still stronger. This leaves j=1.

Suppose for fixed 0<δ<1/(e+1) there are infinitely many j=1 hits with n≤(2e+1+δ)m. By the partition k≥cX; the established lower N≥c k^e X^{e+1} and upper N≪X^{2e+1+δ} give
 k≤C X^{1+δ/e},   |Q0|≤C X^{1+δ}.
Exact inverse carries modulo X and X² give Q0=1+B X and B=b_1 k/r+A X, b_1=−e, with A,B in fixed-denominator rational lattices. (Admission n≥2m is immediate from the previous bound.) Therefore |B|≤(|Q0|+1)/X≪X^δ, and |A|≤(|B|+e k/|r|)/X≪X^{δ/e}, using δ<1. Solving gives
 k=λ1 X+μ1, λ1=−r A/b_1, μ1=r B/b_1,
with rational coefficients of fixed bounded denominators and magnitudes O(X^δ). In particular λ1≠0 for large X since k≥cX and μ1=O(X^δ)=o(X).

Set h=n−(2e+1)m. Prior effective bound gives h≥−O(1), and hypothesis h≤δm. The exact integer equality, normalized, is
 [1+(λ1 X+μ1)X/r]^e (1+B X)=1+ε b^h X^(2e+1)/a.
The left polynomial has degree at most 2e+1; all coefficients have uniformly bounded denominators and magnitudes O(X^{(e+1)δ}) because λ1,μ1,B=O(X^δ) and e fixed. Right coefficients have fixed bounded denominators (h bounded below) and magnitudes O(X^δ). Hence every coefficient of the difference is o(X) on a fixed rational denominator lattice. A nonzero difference polynomial of this fixed degree cannot vanish at X for large X: its highest nonzero coefficient is ≥1/C in absolute value, and all lower terms together are o of its leading monomial magnitude. Thus the exact equality must hold formally in the polynomial variable, row by row. The polynomial 1+(λ1 T+μ1)T/r is nonconstant, and its e-th power cannot divide the squarefree binomial 1+ε b^h T^(2e+1)/a in characteristic zero, e≥2. Contradiction.

All partition branches excluded for any fixed δ<1/(e+1); this proves the liminf. For e=2 the slope is 5+1/3 (still not competitive with special integral-residue square bounds), for e=3 it is 7.25, for e=4 it is 9.2. The result is unconditional for fixed parameters only; with moving subheight r,s the preceding effective-asymptotic coefficient 2e+1 remains the proved statement.
