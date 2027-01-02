# Joint finite-logarithm graph bounds on subgroup cosets by spaced differential jets
2 January 2027. Extends earlier [single-log spaced jets](fermat-native-spaced-jet-stepanov.md) and newly checked joint forest nonvanishing. AI-assisted proof note, with a separate internal proof check. Actual companion digit applications included; does not address unrestricted isolated high-index owners.

## Statement
Let p odd prime, H≤F_p^× order d, aH any coset. Fix k≥1 and distinct nonzero `a_i∈F_p^	imes`, i=1..k; write F_i(X)=f(a_i X), f(X)=Σ_{j=1}^{p−1}X^j/j. For a menu of M≥1 k-tuples of affine polynomial targets `(L_{1,s},...,L_{k,s})`, count x∈aH such that F_i(x)=L_{i,s}(x) all i for some s. Put
 U=(M d²/p)^{1/(2k+1)}.
If U^{2k}≤d then count is
 O_k(min(d, p^{k/(2k+1)} d^{1/(2k+1)} M^{(k+1)/(2k+1)})).           (1)
For fixed M this condition holds whenever d large (since p≥d), in particular M=1. Constants uniform in cosets and all moving a_i,L_i. For k=1 recovers previous single exponent; k≥2 gives genuine simultaneous saving relative to single when p<d². No improved bound asserted outside stated growing-menu regime.

## 1. Local pivot-jet independence
Work over F_p(X) with formal variables Y_i and truncated rectangular degrees <C individually. Near X=0, F_i'=a_i(X^p−X)/(X(a_iX−1)) agrees with −a_i/(a_iX−1) modulo X^{p−1}. Define derivation D0=∂X−Σ_i a_i/(a_iX−1) ∂Y_i and q0=∏(a_iX−1), q0(0)≠0. For integers A,C≥1, suppose
 A C^k + (k+2) C^{2k} ≤ d ≤p−1.                           (2)
We claim the A C^k functions X^a ∏ F_i(X)^{c_i}, 0≤a<A,0≤c_i<C have linearly independent d-jets at X=0.

Indeed any nonzero P(X,Y_i) with those rectangular degrees, F_p coefficients, has differential span W of D0^j P over F_p(X), dimension r≤C^k; first r rows independent, as first dependence makes preceding span D0-stable. Clear row j denominators by q0^j; each polynomial coefficient X-degree <A+(k−1)j by product recurrence q0^{j+1}D0^{j+1}P=q0 D0(q0^j D0^jP)−j q0'(q0^jD0^jP). So every r×r minor has degree <rA+(k−1)r(r−1)/2. In particular degree <p and ≤d−r by (2).
Order monomial columns descending graded lex, echelon normalize with nonzero pivot minor Δ. Last pivot row Q has minimal possible leading monomial in W, coefficient1, all coefficients ratios of minors of degrees<p. D0Q has lower leading monomial so zero. For top total Y-degree d' of Q, ∂X Q_{d'}=0, top coefficients in F_p(X^p), but rational degrees<p imply constant F_p. If d'>0, next-degree identity
 ∂X Q_{d'−1}−Σ_i a_i/(a_iX−1) ∂_{Y_i}Q_{d'}=0
at distinct poles X=1/a_i gives each partial zero by residues (rational derivative residue zero); exponents<C<p force Q_{d'} constant, contradiction. Thus Q=1. Multiplying by pivot minor, Δ is a polynomial-coefficient linear combination of cleared rows (Gaussian elimination via Cramer's rule), nonzero Δ degree≤d−r.

Suppose P evaluated in actual logs F_i(X) vanishes to order at least d. Evaluation of D0^j P agrees with ordinary jth derivative modulo X^{p−j} for j≥1: derivative approximations differ by O(X^{p−1}), differentiation lowers order by at most1, coefficients of local differential model regular at 0, and induction via chain rule. (For j=0 exact.) For j<r, because d≤p−1, every evaluated cleared row thus vanishes to order ≥d−j≥d−r+1. Their polynomial combination Δ has that order, contradiction degree≤d−r. This proves claimed independence.

Gaussian elimination on d-jet coefficients now supplies a constant invertible basis of the A C^k functions having distinct exact X-adic valuations j_l in [0,d−1] (not necessarily consecutive). Let m=(p−1)/d. Multiplying each by X^{bd}, 0≤b<m gives distinct valuations bd+j_l∈[0,p−2]. Coefficients in F_p(X^p) have valuations multiples p, so no nonzero linear combination over Frobenius field can vanish (unique least valuation). Thus all m A C^k spaced functions are independent over F_p(X^p).

## 2. Coset auxiliary
Take P(X,Z,Y_1,..,Y_k,W) with separate degrees <A,E,C,...,C,m, specialize
 Ψ(X)=P(X,X^p,F_1(X),...,F_k(X),X^d).
By the preceding independence any nonzero coefficient vector gives nonzero Ψ. Unknown count m A E C^k, degree Ψ≤A+pE+kpC+md=O_k(p(E+C)).
Put q=X q0, and use polynomial derivation
 D=q∂X+ Σ_i [a_i(Z−X)q0/(a_iX−1)]∂Y_i + d q0 W∂W.
The Z coordinate fixed (characteristic p). Then D^j P specialized is (q d/dX)^jΨ. Combined X,Z degree increases at most k per derivative (q degree k+1, Y coefficients degree k, W coefficient degree k); Y and W degrees do not rise.
On target coset x∈aH impose for all s, j=0,...,J−1:
 (D^j P)(X,X,L_{1,s}(X),...,L_{k,s}(X),a^d)=0 identically.
Each identity degree≤A+E+k C+k j (loose bound), so at most
 M J (A+E+k C+kJ)
linear equations. If fewer than m A E C^k, nonzero solution. At all matching x except k poles, q(x)≠0; since J<p the ordinary derivatives through J−1 vanish (triangular identity and factorial units), so multiplicity≥J. Hence root count ≤k+O_k(p(E+C)/J).

## 3. Parameters
If desired RHS exponent scale R=p^{k/(2k+1)} d^{1/(2k+1)} M^{(k+1)/(2k+1)}≥d then trivial. Thus assume M<(d²/p)^{k/(k+1)}≤d^{k/(k+1)}. If U bounded in terms of k, d/R=U^k/M bounded and trivial again. Otherwise choose sufficiently large fixed K_k, C=floor(U/K_k), A=floor(d/(2 C^k)), E=C. Under U^{2k}≤d, pick K_k so (k+2)C^{2k}≤d/2, hence (2). C≥U/(2K_k) for large U; A C^k≥d/3 eventually since C^k≤√d/K_k^k. Unknown count ≥(p−1)C/3.
Put T=√(p C/M), then A≤O_k(T) by U^{2k+1}=M d²/p and C≈U/K_k. Also C≤T: M≤d^{k/(k+1)}, C≤d^{1/(2k)}, exponents k/(k+1)+1/(2k)≤1, so MC≤d≤p. T→∞ because M≤d^{k/(k+1)}, p≥d and C≥1. Choose J=floor(ε_k T) with sufficiently small fixed ε_k>0, J≥1 and J<p for large p. Constraint count ≤M ε_k T(O_k(T)+k ε_k T)<(p−1)C/3. Result count ≤k+O_k(p C/J)=O_k(√(p M C))=O_k(R). This proves (1). Finitely small U,d,p absorbed uniformly.

## 4. Actual native Wieferich companion vectors
For actual p²|2^n±1 with native order d and q_p(2)=0, every literal 2^u reduces to Teich unit. For fixed k distinct offsets t_i modulo d, nonsingular positions u, let
 W_i(u)=q_p(1+2^{u+t_i}).
By binomial formula W_i=−f(−2^{t_i}x)/(1+2^{t_i}x), x=2^u modp, so vector W_i=w_i iff F_i(x)=−w_i(1+2^{t_i}x) with distinct a_i=−2^{t_i}. Any prescribed vector occurs in coset order d'|d (u restricted to corresponding exponent coset) at O_k(p^{k/(2k+1)} (d')^{1/(2k+1)}) nonsingular positions; exceptional positions at most k. If p=o((d')²), this is fraction O_k((p/(d')²)^{k/(2k+1)}), improving single-coordinate scale exponent1/3 to approaching1/2 as fixed k grows. More generally any menu of M digit tuples obeys (1) with d' where U condition holds. It follows actual vector entropy has at least ≫_k ((d')²/p)^{k/(2k+1)} distinct values when p<(d')².

A true simultaneous contamination by this p² of all k moving shifts 2^{m_i}+1+2^{u+t_i} (arbitrary m_i) requires all k digits zero by Fermat quotient additivity. Hence its fraction among u in any such coset is ≤O_k((p/(d')²)^{k/(2k+1)}) in p<(d')² range. At genuine primitive prime ranks d=C0 r fixed color, restrict u=v+C0 j, d'=r; for p≤r^{2−δ}, bound O_k(r^{−δ k/(2k+1)}) uniform offsets distinct mod d and v. Over any prescribed finite family of pairwise distinct prime ranks on same color, CRT gives product bounds on their simultaneous contamination frequencies, as earlier one-coordinate note. No claims for arbitrary high owner p≥d² and no fixed-shift closure.
