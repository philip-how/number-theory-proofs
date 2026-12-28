# Superpolynomial-height full-group cubic and symmetric quintic actual norm-profile exclusion
28 December 2026. AI-assisted proof note, independently checked. Builds on the [fixed-group rectangular LOTZ theorem](factorial-fixed-group-superpoly-root-cover-lotz.md), extending the unconditional polynomial-owner norm-gap results to superpolynomial actual p with a growing Dirichlet large-sieve moment. No generic singleton closure.

Fix 0<γ<1, C>0, c>0 integral, sign s=±1, h≥1 fixed, F=n!/c. For n∈[X,2X] suppose actual n<p≤exp(C (\log n)^{2−γ}), p^h|F+s, and T=(F+s)/p^h is represented in one of the following profiles:
- cubic, gcd(h,3)=1, T=a(a+d)(a+e), integers a>0, 0<d<e≤n^δ;
- symmetric quintic, gcd(h,5)=1, T=a(a+E-A)(a+E)(a+E+A)(a+2E), integers a>0, 0<A<E≤n^δ.
For every fixed δ<1/6, the number of such eligible rows is \(O(X^{2/3+2\delta+\epsilon})\) for every sufficiently small fixed ε>0 (may enlarge constants with fixed data). This covers all actual rational Galois groups at those degrees, genuinely superpolynomial owner cap. Compare earlier polynomial K-only bounds.

## 1. Actual field families and trace transfer
For either fixed degree r=3 or5, \(P(U)\) product indicated, \(G_P=p^hP-s\), Newton segment of slope +h/r (root valuation −h/r) gives degree r irreducible and total ramification at p. Coefficient log heights \(\ll_{r,h,c,C}(\log X)^{2-\gamma}\) (offsets polynomial). Hence normal-closure discriminant cap \(\log Q\ll(\log X)^{2-\gamma}\), as proved in rectangular LOTZ note. For every actual transitive prime-degree G (including solvable), unique minimal nontrivial normal subgroup N exists (LOTZ Lemma8.1) and T(G,N) holds (Cor3.5). Rectangular proof §2–3 applies to all irreducible chars not killing N independently of whether N 2-transitive. Thus exclude O(X^{ε/3}) normal closures with some zero in chosen rectangle, and on every remaining actual field obtain prime trace estimates \(o(X/\log X)\), uniformly in superpoly cap. Each exceptional field has at most \(\log D_L/\log X=\operatorname{polylog}X\) candidate p>X ramified in it; hence O(X^{2/3+ε}) exceptional rows by contact fibre. As before nonexceptional nonsolvable actual G_r (for r5) has N 2-transitive, excluded by first and second permutation traces. For r3 all groups solvable.

On nonexceptional solvable affine groups, transitive N ensures the nontrivial root permutation constituents don't kill N. So first trace average root count is \(1+o(1)\) over good primes [X/2,X]. Actual root-cover G_P(a)=F forces every such count≥1, with identity Frobenius rare o(1). For cubic G=C3 or S3, C3 impossible; S3 implies all but o(1) primes have transposition, hence discr sign quadratic character mean −1+o(1). For quintic C5⋊C_m,m|4: m1 impossible; m2 sign trivial; m4 actual faithful order4 linear quotient χ is 1 exactly at identity among root-bearing types, hence rare. Then identity test (1+χ+χ²+χ³)/4 gives at least one nontrivial power χ^j with prime sum modulus ≥M/5 (primitive inducing character differs only O(log discr)=polylog X ramified prime terms, negligible). Its unique quadratic character recovers actual discriminant sign χ². This is exactly the earlier fixed-degree actual D inventory logic; only the Dirichlet conductor cap now superpoly Q, polynomial-log.

## 2. Common discriminant kernel inventory using growing R
Let M=#primes in [X/2,X] ≍X/log X. Every resulting primitive character ψ (quadratic, or order2/4 for quintic) has conductor ≤Q_1=exp(B(\log X)^{2−γ}) for fixed B, by the conductor-discriminant formula for associated fixed degree abelian extensions. For cubic D sign, |Σψ(ℓ)|≥M/5 as well. Choose
\[
 R=\left\lceil 2\log Q_1/\log X\right\rceil+2=O((\log X)^{1-\gamma}+1).
\]
An integer R growing with X is allowed since ordinary multiplicative large sieve has an absolute constant independent of lengths and coefficients. Expand \((\sum_{\ell\in I}\psi(\ell))^R=\sum_{u≤X^R} a_u\psi(u)\) over ordered R-tuples of primes (repeats allowed). Unique factorization gives \(a_u≤R!\), \(\sum a_u=M^R\), \(\sum a_u²≤R! M^R\). Large sieve over primitive conductors≤Q1 now gives character count
\[
 \ll \frac{(X^R+Q_1^2) R! M^R}{(M/5)^{2R}}
 \le 2R!(25X/M)^R
 \le \exp(O(R\log(2R)+R\log\log X))
 =X^{o(1)}
\]
since γ>0 fixed. For quintic each ψ yields the one quadratic sign (itself or primitive square); add sign-trivial D=1. Thus common inventory of signed squarefree discriminant kernels D of cardinality X^{o(1)}, still uniform across all offsets and owners in the dyad. No PNT in variable conductor or sieve of squarefree kernels required. (For cap \(\exp(\sigma \log²X/\log\log X)\), R=O(\sigma\log X/\log\log X) and bound X^{O(\sigma)}, fixed implied B depending groups/heights; choosing sufficiently small σ would recover density saving with an extra small exponent. Main theorem stated only log^{2−γ} cap to isolate exact exponent without tracking B.)

## 3. Actual completed-square norm equations and uniform p-bank transfer
Cubic: P=U(U+d)(U+e), A=d e(e−d)>0, B=d+e, C0=de, J=s(4B³−18BC0). As shown previously
\[
 \operatorname{Disc}(p^hP-s)=p^{2h}\Delta,\quad
 \Delta=A²p^{2h}+J p^h-27=D w².
\]
Completed square:
 \((2A²p^h+J)^2-D(2Aw)^2=J²+108A²=:m_0>0.\)
For each fixed offsets d,e,D, \(m_0\) polynomial height in X (independent of p). If D=1 integer factorization gives O(τ(|m_0|)); else quadratic ideal norm m0 in maximal order gives ≤τ(|m_0|)^2 ideals, X^{o(1)}. For each fixed principal ideal, all admissible generators have both embeddings bounded above in absolute value by exp(O(log^{2−γ} X)), since p superpoly cap and \(|\sqrt D w|=\sqrt{|\Delta|}\). Both embeddings bounded below by inverse since nonzero integral norm. Thus real-quadratic unit orbits have O(log^{2−γ} X) generators (unit minimum ≥golden ratio); imaginary at most6. Each generator fixes rational coefficient and at most one positive p. Hence X^{o(1)} p per fixed d,e,D uniformly, including huge D.

Symmetric quintic: centered polynomial odd, discr \(R(V)=L V^4+B V²+C_0\) even with \(L=5^5\) nonsquare and \(C_0=S²\) nonzero square. Then \(\operatorname{Disc}(p^h P-s)=p^{4h}\Delta\), \(\Delta=C_0 p^{4h}+B p^{2h}+L=D w²\). Exact norm
\[
 (2 C_0 p^{2h}+B)^2-D(2S w)^2=B²-4 C_0 L=:m_0\ne0
\]
by nonsquare L. Coefficient m0 polynomial height offsets, sign immaterial. Same ideal/unit count X^{o(1)} per offsets E,A,D, since logs of embeddings now polylog rather than O(log X), still subpolynomial count. For D<0 and negative m0 no solutions; integer norm sign otherwise handled.

There are O(X^{2δ}) offset pairs in either profile and X^{o(1)} possible signed D. Thus owner bank X^{2δ+o(1)}. Each p>X has O(X^{2/3}) actual contact rows, independently of p height, by standard consecutive-gap polynomial root transfer. Add exceptional normal closure rows O(X^{2/3+ε}), and obtain announced O(X^{2/3+2δ+ε}), density-zero δ<1/6. Both profiles all actual groups covered. Symmetric nonmonic weighted quintics, with p not dividing the leading coefficient and the same irreducibility/normalization assumptions as the preceding weighted symmetric theorem, polynomial coefficient heights and normalized tuple count X^\lambda likewise get owner bank X^{λ+o}, condition λ<1/3; leading L in quartic discr becomes \(5^5(\prod u_i)^4\), still nonsquare, constant discr rational square integral, exactly prior weighted symmetric proof.

Scope: no variable fixed-group LOTZ constants assumed; Dirichlet large sieve moment grows but absolute inequality and explicit R! coefficient bound valid; norm count doesn't require polynomial p, only logarithmic heights polylog. These are actual equality profile exclusions including all groups at cubic and symmetric quintic, genuinely superpoly, not generic singleton or fixed-shift conclusion.

## 4. Explicit small log²/loglog cap
For fixed r=3 or5, fixed h coprime r, actual cubic or symmetric quintic near-product with polynomial span n^δ (δ<1/6), let \(B\ge B_{r,h}\) be any explicit fixed constant in the root/normal-closure discriminant height bound from rectangular LOTZ note (enlarge slightly to handle the dyad), so for p≤exp(σ log²n/loglog n), polynomial coefficient offsets contribute o(log²/loglog) and for sufficiently large X
 \(\log D_L, \log Q_1\le (B\sigma+o(1))(\log X)^2/\log\log X.\)
Here Q1 upper bounds all primitive Dirichlet conductors used in actual sign inventory by conductor-discriminant formula. Fix margin η>0 small relative to 1/3−2δ and choose ζ as in rectangular LOTZ theorem, e.g. \(\zeta=\eta/(100\max |G|)\) over fixed transitive groups of degree r. If \(\sigma<\zeta/(60B)\), rectangle exceptional owner rows O(X^{2/3+η}) and trace averages o(1) hold uniformly, as before.

Now select \(R=\lceil 2\log Q_1/\log X\rceil+2\le(2B\sigma+o(1))\log X/\log\log X\). Primitive character inventory large-sieve estimate \(2 R!(25X/M)^R\) yields
 \(\log\#D\le R(\log R+\log(O(\log X)))+O(1)
 \le (4B\sigma+o(1))\log X,\)
since \(\log R\le(1+o(1))\log\log X\). Thus \(\#D\le X^{4B\sigma+o(1)}\). Norm equation residual m0 depends only on polynomial offsets, not p, so ideal divisor bound still X^{o(1)}; generator embeddings logarithms now O(log²X/loglog X), unit count polylog. There are O(X^{2δ}) offset pairs. Owner bank X^{2δ+4Bσ+o}, rows X^{2/3+2δ+4Bσ+o} plus exceptional O(X^{2/3+η}).

Hence if additionally \(4B\sigma<1/3-2\delta\), a fixed positive σ exists and these full-group actual cubic and symmetric quintic profiles are density-zero even with owner p≤exp(σ log²n/loglog n). Same weighted symmetric proof, retaining the preceding irreducibility and normalization assumptions, replaces 2δ with normalized tuple exponent λ (polynomial coefficient heights), require λ+4Bσ<1/3. All signs and fixed h coprime r unaffected. No claim arbitrary singleton.
