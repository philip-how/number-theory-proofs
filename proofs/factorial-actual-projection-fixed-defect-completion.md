# Completing the fixed-prime projection-unit defect screen at actual factorial prime powers

AI-assisted research note, checked by a separate AI reviewer. Complements the [actual projection-unit Kummer/Gram note](factorial-actual-projection-unit-defect-kummer-density.md). Let C be any fixed positive integer, F=n!/C integral, s=±1, S=F+s>0. Suppose an actual exterior prime p>n has x=p^e|S for a fixed exponent e≥2, set y=S/x. In the ranges below x<y and y−x→∞. For either σ=±1, set L=y+σ x, τ=σs, λ=(L+√(L²−4τ))/2=ε^k>1, where ε is the full real quadratic fundamental unit at the distinguished positive embedding. For large n the discriminant positive nonsquare follows directly from its position between consecutive squares. Both σ are treated.

The prior theorem removes any fixed odd r not dividing e from k on density-one rows at polynomial heights and at each fixed-r superpolynomial bound p≤exp(ρ(log n)^2/loglog n), ρ<4/[9(r−1)]. Here we remove the finitely many odd r dividing e pointwise (at a much larger stretched exponential range), and remove the excess 2-primary defect on density-one rows. No arbitrary singleton owner exclusion follows.

## 1. Odd defect r dividing the actual removed exponent e

Fix odd prime r|e. For any fixed
    0<α<1−(r−1)/(r(r−2)),
we claim that r∤k for every sufficiently large actual owner with p≤exp(n^α). This includes all fixed polynomial owner bounds, all e, and both signs.

Suppose r|k and put μ=ε^(k/r), t=μ+barμ∈Z. Its norm is τ because r is odd. Define P=p^(e/r)∈Z. For every q≤n, q≠r, with q not≡1 mod r and q not dividing x²−τ, consider q^a with a=v_q(F)>0 (for n large all q≤n have positive valuation in F). The exact λ polynomial reduces modulo q^a to
    Z²−(s/x+σ x)Z+τ=(Z−σ x)(Z−s/x),
since y=(F+s)/x and x a q-unit (p>n). The two roots are distinct modulo q exactly when q∤x²−τ. Hensel then gives both branches in Q_q, with residues modulo q^a equal to those two displayed rational q-units. Reduction of μ in those respective embeddings is the unique r-th root mod q^a: since q≠r and q not≡1 modr, exponent r is an automorphism of the group (Z/q^a)^×. Because r odd and r|e, these roots are respectively σP and s/P. Consequently
    P t−σ P²−s≡0 mod q^a.                                   (1)
This is an integer congruence independent of the orientation. The same integer is nonzero since P>1 divides its first two terms, but not s.

All collision primes omitted divide the single nonzero integer x²−τ with log absolute value O_e(log p)=O_e(n^α). Choose fixed α<β<1 such that δ(1−β)>1/r, where δ=(r−2)/(r−1). This is possible precisely by the claimed inequality. Restrict to q>n^β. The weighted reciprocal loss of collision primes in this range is bounded by
    Σ_(q|x²−τ, q>n^β) log q/q ≤ log|x²−τ|/n^β = o(1).
So PNT in the fixed progressions mod r, by partial summation, gives
    Σ_(n^β<q≤n, q not≡1 modr, q∤x²−τ) log q/q
       = (δ(1−β)+o(1)) log n.
Here q=r is absent for large n and fixed normalization C has no prime factors in this growing interval. Since v_q(F)=v_q(n!)≥n/q−1 there, subtracting Σ_(q≤n)log q=O(n) by PNT yields full divisibility log mass from (1) at least
    (δ(1−β)+o(1)) n log n.
On the other hand λ≪F/x (uniformly in the given subexponential p range since y≫x), so |t|≤λ^(1/r)+1 and
    |P t−σ P²−s| ≤ O(F^(1/r)+P²+P+1)
       = exp((1/r+o(1))n log n).
These contradict δ(1−β)>1/r and nonzero (1). The proof is unconditional and effective apart from ordinary fixed-modulus prime asymptotics. Example thresholds: r=3 gives α<1/3, r=5 gives α<11/15, r=7 gives α<29/35. It uses the *full* factorial valuation, not just first-power congruences.

## 2. Excess 2-primary defect on all fixed polynomial bands and a superpolynomial band

For any fixed e≥2 (not necessarily even), put u=v_2(e). On density-one n in every fixed polynomial owner-height band p≤n^A (A>1), the two actual projection multipliers k satisfy v_2(k)≤u. More strongly the same conclusion holds throughout p≤exp(ρ(log n)^2/loglog n) for every fixed ρ<4/9, ρ>0. When e=2 this caps the even part at 2, and on a negative shift the prior elementary sum-of-squares proof already removes the even part entirely at all heights x<y. Odd e gives odd k on density-one rows.

Suppose 2^(u+1)|k. Then λ is a 2^(u+1)-th power of an algebraic integral unit and necessarily τ=+1. For every rational q≤n with q≡1 mod 2^(u+2) and q∤x²−τ, the two λ roots σx,s/x are distinct in F_q, so its field splits locally by Hensel. One of these roots is a 2^(u+1)-th power in F_q, and −1 is itself a 2^(u+1)-th power because 2^(u+2)|q−1. Since v_2(e)=u, the cyclic exponent test implies p is a quadratic residue modulo q. By quadratic reciprocity at q≡1 mod4 this gives χ_p(q)=(q/p)=1. Here χ_p is primitive real Dirichlet character mod the actual odd prime p.

We adapt the preceding Kummer Gram bound to allow the candidate-dependent collision primes (often none in the large indicated norm interval), without requiring a common test set avoiding all of them. Fix n∈[X,2X], p>X. For a fixed A and p≤(2X)^A, products of B distinct test primes q∈[X/2,X], q≡1 mod2^(u+2), give a family V with all a≤H=X^B and |V|≳H/(log X)^B by fixed-progression PNT. Each candidate p has at most O_(e,A)(1) collision primes in that interval since log|p^(2e)−τ|=O(log X). The fraction of products involving one of them is O(B log X/X)=o(1). Thus for every candidate, Σ_(a∈V) χ_p(a)≥(1−o(1))|V| uniformly: the exceptional products have character ≥−1. For signs, candidate may arise from either σ, s fixed; if 2^(u+1)|k then τ=+1, so the collision integer is always p^(2e)−1.

For distinct candidate p,p', χ_pχ_{p'} is primitive of conductor pp' and nonprincipal. Use the same smooth Gram and Yang bound as in the preceding theorem (now over Q; primary Corollary 1.2 https://arxiv.org/pdf/2305.10719 gives exponent3/16 on analytic conductor). Mellin shifting to Re z=1/2 bounds each off-diagonal smoothed sum by O(H^(1/2) X^(2A(3/16+η)))=O(H X^(−δ')) for fixed B>3A/4+2 and small fixed η. Cauchy–Schwarz on V yields
    (1−o(1))J²|V| ≤ Σ_(a≥1) W(a/H)|Σ_p χ_p(a)|²
        ≪ J H+J² H X^(−δ').
Absorb to obtain J≪(log X)^B candidate primes p. Each candidate has O(X^(2/3)) actual factorial visits n<p by the gap lemma already proved, so all but o(X) physical rows are clean.

For the claimed superpolynomial range, fix ρ<ρ'<4/9, b<1/3, η>0 with b(1−η)>3ρ'/4. Put l=log X, ell=loglog X, j=ceil(b l/ell). Select test primes q∈[X^(1−η),X], q≡1 mod2^(u+2). Their reciprocal sum S is bounded above and below by positive constants by fixed-progression PNT/Mertens. Distinct j-fold products have total reciprocal weight (1−o(1))S^j/j!=X^(−b+o(1)), because the weighted repeated-prime loss is O(j² X^(−1+η)/S). Bin the products by intervals of log norm of width √l, choose one of maximal reciprocal weight. Let H be its upper endpoint and V its actual distinct integer products. Then
    |V|≥H X^(−b+o(1)),   log H≥(b(1−η)+o(1)) l²/ell.
There are polylogarithmically many bins; factor exp(−√l) is X^o(1).

Uniformly among candidates p≤exp(ρ' l²/ell), the collision primes in the whole test interval have weighted reciprocal sum at most O(log|p^(2e)−1|)/[X^(1−η)(1−η)log X]=X^(−1+η+o(1)). (Indeed their count is at most log of the integer divided by (1−η)log X.) In all ordered weighted tuples the fraction meeting them is at most j times that weight divided by S. Relative to the distinct-product total, bad reciprocal weight is thus X^(−1+η+o(1)) times the full reciprocal mass. Even after restricting to the maximizing bin, whose weight is at least a polylogarithmic inverse of the whole, the bad reciprocal fraction is X^(−1+η+o(1)). Conversion to ordinary relative counts in V loses at most exp(√l)=X^o(1). Therefore for EACH candidate p, uniformly, Σ_(a∈V)χ_p(a)≥(1−o(1))|V|.

The product character conductor pp'≤exp(2ρ' l²/ell), so Yang gives off-diagonal O(H^(1/2) exp((3ρ'/8+o(1)+ξ)l²/ell))=H exp(−κ l²/ell)=o(|V|) with fixed small ξ and κ>0. Same Cauchy–Schwarz/Gram yields J≪H/|V|≤X^(b+o(1)); actual exceptional rows O(X^(2/3+b+o(1)))=o(X). This is the precise superpolynomial candidate-character bound. It requires no hypothesis on a fixed nonsquare cofactor or dedicated residue menu.

## 3. Combined scope

Combining §1 with the prior odd Kummer theorem removes EVERY fixed odd prime from k on density-one rows throughout every fixed polynomial owner-height band. The new §2 also enforces v_2(k)≤v_2(e). For e=2 and s=−1, both multipliers are odd by the preceding all-height sum-of-squares identity, so both are either 1 or have least prime factor tending to infinity. For e=2 and s=+1, the negative-norm unit is odd automatically, and the positive-norm unit has at most one factor of 2 on density-one rows, with its odd part either 1 or composed entirely of growing primes. Diagonalization only gives a slowly growing cutoff; no claim that all growing-prime defects vanish or that arbitrary actual repeated prime owners disappear.
