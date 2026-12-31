# Higher q-power kernels in prime-power amplifiers

## Statement
Fix rational primes p and q with q odd, and fix 0<δ<1. Let A=p^N, with N sufficiently large uniformly in signed nonzero integers c satisfying |c|≤A^{1−δ}. For each integer f≥1, let D_f be the positive q-power-free kernel of A^f+c^f>0, i.e. A^f+c^f=D_f y_f^q, with y_f>0 integral and each prime exponent of D_f in {0,...,q−1}. Then:
- If p is not congruent to 1 modulo q (this includes p=q), among exponents f in any fixed class modulo q, the D_f are pairwise distinct for all positive f, without upper bound. If c is a rational q-th power, the residue class restriction is unnecessary.
- For arbitrary p, any fixed D occurs at most q^{q(q−1)} times in each f-class modulo q, with the same bound across all f when c is a rational q-th power. The stronger underlying statement is that two rows with matching p-adic orientations cannot share D in the same Kummer field.
- In particular for dyadic A, for every odd amplifier f≥3 with f≡1 mod q the integer (A^f+c^f)/(A+c) is not a qth power. This holds uniformly for the stated large moving-shift range. If c is a rational qth power, all odd f≥3 qualify. No assertion for f in other residue classes when c is not a q-power.

The proof uses a small global unit itself as a logarithmic algebraic number, avoiding any regulator or unit-basis estimates in degrees >2. It is a moving-amplifier result, not squarefree infinitude at fixed shifts.

## Common Kummer field
Put t=A/c (signed rational), so v_p(t)=T=N−v_p(c)≥δN and |t|≥p^{δN}. Also |t|≤p^N as |c|≥1. For row f choose its real qth root
x_f=y_f (D_f/c^f)^{1/q},   x_f^q=1+t^f
(the real root exists and is unique because q odd; x_f can be negative if t^f<−1). Suppose f<g share D and either f≡g mod q or c is a rational qth power. Then x_g/x_f is a nonzero rational r, since (c^{f−g})^{1/q}∈Q and y_g/y_f∈Q. In particular L=Q(ζ_q,x_f)=Q(ζ_q,x_g) is common, degree at most q(q−1), and contains both rows' roots. Here ζ_q is any fixed primitive qth root of unity and actual orientation comparison uses this fixed choice of x_f,x_g.

Define U_f=(x_f−ζ_q)/(x_f−1), U_g analogously. Both are nonzero because x_f^q−1=t^f≠0. At every embedding τ:L→C, τ(x_f)^q=1+t^f, so |τ(x_f)|=|1+t^f|^{1/q}≍|t|^{f/q} uniformly for large N. Also τ(ζ_q) primitive, hence |1−τ(ζ_q)| bounded above and uniformly away from zero in q. Thus
|τ(U_f)−1|=|1−τ(ζ_q)|/|τ(x_f)−1|≍_q |t|^{−f/q}.
For large N all these ratios lie close to1. In any fixed embedding, their principal logarithms L_f=log U_f satisfy |L_f|≍_q|t|^{−f/q}, and similarly g, with all embedding-wise real logarithms |log|τ(U_f)||≪_q|t|^{−f/q}.

## Finite valuations and orientations
At a finite prime not above p, either t has negative valuation (a prime dividing c), so x_f^q=1+t^f gives x_f negative valuation, and x_f−ζ^i all have the same valuation as x_f; or t is a local unit, so x_f integral and ∏_(i=0)^(q−1)(x_f−ζ^i)=t^f a unit. In the latter case all factors are units. Hence U_f is an S-unit supported only above p, including when some of these other primes lie above q.

At a prime v above p, normalize its discrete valuation with value group Z and put e_v=v(p). Then x_f is a unit, v(t^f)=f e_v T>0. If p≠q, the q roots ζ^i are pairwise distinct modulo v; exactly one factor x_f−ζ^i has positive valuation, necessarily f e_v T, and the others have valuation zero. Call distinguished index i the orientation of row f at v. The valuation of U_f is +e_v fT if i=1, −e_v fT if i=0, and zero otherwise. In particular let r_f=fT for p≠q; valuations are e_v r_f times a sign from the orientation. (The factor T could be canceled from all rows, but keeping it makes r_f comparable to fN.)

If p=q, every pair of distinct qth roots has distance valuation e_v/(q−1), since Φ_q(1)=q and conjugation permutes the nontrivial differences. More explicitly ζ_q−1 has local valuation e_v/(q−1) in every extension of Q_q containing ζ_q; all ζ_q^i−ζ_q^j differ from it by a unit. Since the sum of valuations over all factors is f e_v T, for large N some factor has valuation >e_v/(q−1). It is unique by the ultrametric inequality, and each of the other q−1 factors has valuation exactly e_v/(q−1). The distinguished factor therefore has valuation e_v(fT−1). Taking numerator-minus-denominator gives v(U_f)=± e_v(fT−q/(q−1)) if the distinguished root is 1 or ζ, otherwise zero. Put r_f=(q−1)fT−q in this case; valuations equal ±(e_v/(q−1))r_f or zero. Here e_v/(q−1) is an integer because the cyclotomic subfield is present. In both cases r_g>r_f>0 and δ fN−O_q(1)≤r_f≤O_q(fN) for large N.

Thus if orientations match at every prime v over p for two rows in the common field, their U elements' finite ideals cancel in
W=U_g^{r_f}/U_f^{r_g},
which is a global algebraic unit of L.

## Automatic orientation alignment when p is not 1 modulo q
Recall rational r=x_g/x_f. Since both x_f,x_g are p-local units, so is r. Its qth power is (1+t^g)/(1+t^f), which is ≡1 modulo p. If p≠q, p not congruent1 mod q, and q prime, the only qth root of unity in F_p^× is 1; r≡1 mod p. Hence x_g and x_f have equal reductions at every prime v|p, and their distinguished roots match (roots distinct mod v).

If p=q, again r≡1 mod q since F_q^× has order q−1. For rational q-adic units r≡1 mod q with odd q, LTE yields v_q(r^q−1)=v_q(r−1)+1. Also
r^q−1=(t^g−t^f)/(1+t^f),
so v_q(r^q−1)=fT since t positive valuation and g>f. Thus v_q(r−1)=fT−1. At every v above q, x_g−x_f=x_f(r−1) has valuation e_v(fT−1)>e_v/(q−1) for large N. Therefore the distinguished root for x_f (distance valuation strictly larger than e_v/(q−1)) is also the distinguished root for x_g. Orientations align automatically. This handles p=q without any unverified p-adic lifting assumption.

For p≡1 mod q, automatic alignment is not claimed. For fixed common L, at most q^{#primes v|p}≤q^{q(q−1)} exact orientation patterns exist, independent of discriminant. Pigeonhole gives the eventual multiplicity bound once aligned repetitions are excluded.

## Contradiction using actual small unit W
Suppose orientations match. In the chosen complex embedding fix the logarithm
F=r_f L_g−r_g L_f of W.
This is a logarithm determination, not necessarily principal. It is nonzero: since g>f and |t|≥p^{δN}, the ratio |L_g|/|L_f|≤C_q |t|^{−(g−f)/q}<1 for sufficiently large N, and r_g>r_f>0. Thus the first term has strictly smaller absolute magnitude than the second. Put V=|t|^{−f/q}. Then |F|≪_q r_g V. In every embedding, computing real parts of the corresponding principal logs of U_g,U_f gives |log|τ(W)||≪_q r_g V. Because W is a global unit, h(W)≪_q r_g V.

There is a uniform positive lower bound c_q on r_g V. If W is not a root of unity, Northcott finiteness for algebraic numbers of degree ≤q(q−1) and height ≤1, together with the zero-height Kronecker theorem, gives h(W)≥c(q)>0. If W is a root of unity (including W=1), its order is uniformly bounded in this degree, and F a nonzero logarithm determination has magnitude uniformly bounded below (for W=1, at least 2π). Thus either the height or the selected logarithm gives r_g V≫_q1.

The height h(U_f)≪_{p,q} fN: at finite primes only p occurs with valuations O_q(f e_v N), and archimedean log absolute values O_q(V). Apply complex Matveev Corollary 2.3 to the nonzero form
r_g L_f + F = r_f L_g,
with algebraic numbers U_f and W, their chosen nonzero logs L_f,F, coefficients r_g,1, degree ≤q(q−1), and height parameters A_1=C_{p,q} fN, A_2=C'_{p,q} r_g V. These satisfy the required bounds on D h(α), |log α| and 0.16 by the estimates and the uniform lower bound on r_gV. If W=1, its nonzero logarithm determination is expressly allowed in Matveev's setup (p1219). Order W last; the weighted parameter B=max(1,r_g A_1/A_2,1)≪fN/V. Since |t|≤p^N, log(eB)≪_{p,q} fN. Thus Matveev gives the lower bound
log |r_f L_g| ≥ −C_{p,q} (fN)^2 r_g V.
The upper bound from |L_g|≪|t|^{−g/q} is
log |r_f L_g| ≤ log(C_q fN)−(g/q)log|t| ≤ −c_{p,q,δ} gN
for all sufficiently large N, uniformly g>f. Since r_g≤C_q gN, the two bounds imply (fN)^2 V≫_{p,q,δ}1, impossible as V≤p^{−δ fN/q}. This proves that matching orientation repetitions cannot exist.

Matveev primary weighted parameter and complex nonzero-form corollary: E. M. Matveev, Izv. Math. 64:6 (2000), equation (1.3) p1218 and Corollary 2.3 p1219, DOI 10.1070/IM2000v064n06ABEH000314. Primary pages https://m.mathnet.ru/links/99d5f9a0c7b2d21034ac5e3ed959c9f4/im314_eng.pdf#page=2 and https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf#page=3 . No independence of logs or regulator bound is needed.

## Consequences and limitations
Equality of q-power kernels is equivalent to the ratio of the two positive integers being a rational qth power. For f odd, A+c divides A^f+c^f, so under the dyadic/congruence condition the quotient is not a qth power (its having an exponent not divisible q does not assert any prime exponent is exactly one). If gcd(A,c)=1 and f is an odd prime with f≡1 mod q and f∤A+c, every prime in that quotient has native signed order 2f, as in the odd-amplifier theorem; at least one has valuation not divisible q. This extends the parity-ray mechanism to selected higher kernels, not the full fixed-shift problem.

For p=2 each residue class f mod q has injective D_f; thus any q-kernel occurs at most q times even if c not a q-power. For p≡1 mod q and arbitrary c, summing the exact orientation bound over the at most q residue classes gives q^{q(q−1)+1} eventual multiplicity. The arbitrary p bound is weaker than injectivity; orientation alignment was only proved where stated.
