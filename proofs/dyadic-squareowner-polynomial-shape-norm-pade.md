# Square-owner height bounds for polynomial-shaped dyadic primes

22 December 2026. AI-assisted proof note, independently reasoned checks; no human review or priority claim. These actual-depth results extend sparse predecessor/offset criteria to fixed polynomial shapes p=F(2^k), not arbitrary primes. The general fixed-translate squarefree-infinitude problem remains open.

## Theorem, monic polynomial
Let F∈Z[T] be fixed monic nonconstant, F(0)≠0, degree d. Let k→∞, X=2^k, p=F(X) odd prime, E≥2 arbitrary, and assume p^E|2^N+1. Write N=qk+t, q≥0, 0≤t<k, D=dE, R=max(1,max{|α|:F(α)=0}). Define
    B=(D+1)^2 (1+R)^D binom(q+D+1,D) R^(q+1).
Then necessarily
    log B ≥ (1−o(1)) k log2.
Equivalently no such actual congruence along any sequence with fixed δ>0 and B≤X^(1−δ). In particular when E fixed and R>1,
    (N/k) log R + O_{F,E}(log(N/k+2)) ≥ (1−o(1))k log2,
so log p≤(d+o(1))sqrt(N log R log2) (if N/k=O(k), the O(log q) absorbed; if larger, automatically). For growing E, log B=(q+1)logR+O_F(E log(2+q/E)+log(E+1)). This bound is useful for polynomial shapes F, not generic p.

### Remainder coefficient bound (exact)
Let G(T)=F(T)^E monic degree D, roots β_i counted with multiplicity (all |β_i|≤R), and let S_j(T) be the unique integer polynomial remainder of T^j modulo G, degree<D. Let
    C(z)=z^D G(1/z)=Σ_{ℓ=0}^D c_ℓ z^ℓ=∏_{i=1}^D(1−β_i z), c0=1.
In Z[T]/(G)[[z]], geometric series 1/(1−Tz) gives Σ_j S_j(T)z^j. Multiplying by C(z), coefficients of z^m for m≥D vanish in quotient, because coefficient is T^(m−D)G(T). For m<D coefficient A_m(T)=Σ_{ℓ=0}^m c_ℓ T^(m−ℓ) is already polynomial degree<D. Therefore
    Σ_{j≥0} S_j(T) z^j = (Σ_{m=0}^{D−1} A_m(T) z^m)/C(z)
as formal series with polynomial coefficients (unique representatives). Sum of absolute c coefficients ≤(1+R)^D, hence norm_1 A_m≤(1+R)^D. Coefficients h_i of 1/C(z) are complete homogeneous symmetric sums of i root products, so |h_i|≤binom(i+D−1,D−1) R^i. Thus
    ||S_j||_1 ≤ D(1+R)^D binom(j+D,D) R^j,
less than B for j=q,q+1. This proof has explicit E dependence, no diagonalizability assumption.

### Congruence-to-polynomial impossibility
For fixed δ>0 assume B≤X^(1−δ). Since log B≥D log(1+R)≥D log2, this implies E=O_F(k). Also F(X)=X^d(1+O_F(X^−1)), so p^E=X^D(1+o(1)) uniformly (E/X→0).
If t≤δk/2, reduce 2^N+1=2^t X^q+1 mod p^E using G(X)=p^E. The remainder integer H=2^t S_q(X)+1 has |H|≤ X^(δ/2) B X^(D−1)+1 ≤ X^(D−δ/2)+1=o(p^E), so H=0. Necessarily t=0 by parity, then S_q(X)=-1. Polynomial S_q(T)+1 has integral coefficient norm≤B+1=o(X), so if nonconstant or nonzero constant, its nonzero roots have absolute value≤1+B+1=o(X) by the Cauchy bound (or leading term domination). Since it vanishes at X, it is identically zero. Then G(T)|T^q+1. q=0 gives constant2 contradiction, q≥1 gives polynomial with simple roots, impossible E≥2 and F nonconstant.
If t>δk/2, multiply congruence by 2^(k−t) to obtain p^E|X^(q+1)+2^(k−t). Reduce to H=S_(q+1)(X)+2^(k−t). Magnitude ≤B X^(D−1)+X^(1−δ/2)=o(p^E) because D≥2. Thus H=0. Polynomial S_(q+1)(T)+2^(k−t) coefficient norm≤B+X^(1−δ/2)=o(X), so identically zero by same root bound. Then G(T)|T^(q+1)+2^(k−t), again nonzero constant and simple roots. Contradiction.
This proves uniform displayed inequality. For cyclotomic F, R=1 gives stronger q growth from binomial bound, but if F is irreducible cyclotomic then primitive owners are intrinsically simple for much easier reasons. No priority claim.

## Stronger ideal-norm argument (17:12), Mahler measure instead of worst root
Let F monic irreducible nonconstant in Z[T], F(0)≠0, noncyclotomic. Put d=degF, α a root, K=Q(α), M=∏_{i=1}^d max(1,|α_i|)>1 (Kronecker), X=2^k, p=F(X)>0 prime, E≥2, N=qk+t (0≤t<k). Then uniformly an actual p^E|2^N+1 requires
    (q+1)log M + O_F(E log(2+q/E)) ≥ (1−o(1)) d k log2,
where the O_F can be made a sufficiently large fixed positive constant. In fixed E form,
    (N/k)log M + O_{F,E}(log(N/k+2)) ≥ (1−o(1))d k log2.
In particular log p≤(1+o(1)) sqrt(d N log M log2) for fixed E, no rank assumption. This improves d sqrt(N logR log2) of remainder theorem because M≤R^d.

Proof: π=X−α∈O_K has norm p, so (π)=P prime ideal norm p. Since P lies above p, p^E∣2^N+1 implies π^E divides 2^N+1 in O_K. Multiply by 2^(k−t) and expand X^(q+1)=(α+π)^(q+1). Then π^E divides
    J=Σ_{ℓ=0}^{E−1} binom(q+1,ℓ) α^(q+1−ℓ) π^ℓ + 2^(k−t).
Actual p^E≤2^N+1 and log p=d k log2+O_F(1/X) imply q+1≥E for large k whenever E=O(k). Indeed N≥d E k−o(1); for d≥1, q+1≥E even at equality. This is enough for all binomial terms used below.

Suppose (q+1)log M+C_F E log(2+q/E)≤(1−δ)d k log2 with δ>0 and C_F sufficiently large. Since M>1, q=O_F(k), and actual elementary size upper gives E=O_F(q+1)=O_F(k). For each embedding i, |π_i|≤X+R_F, α_i fixed nonzero, and for ℓ<E,
 |α_i^(q+1−ℓ) π_i^ℓ|≤max(1,|α_i|)^(q+1) (X+R_F)^(E−1)
 (q+1≥E). Summing binomials through E−1 contributes exp(O(E log(2+q/E))), by standard binomial bound (or 2^(q+1) when E comparable q), and 2^(k−t)≤X≤X^(E−1). Since E=O(k), (X+R_F)^(E−1)=X^(E−1) exp(o(1)). Thus
 log|Norm J|≤d(E−1) k log2+(q+1)log M+O_F(E log(2+q/E)),
if J nonzero. Under the contrary inequality this is ≤(dE−δ d)k log2 and hence <E log p, since log p=d k log2+O_F(1/X).

Nonvanishing: choose embedding with |α_i|>1 (Kronecker). The last term ℓ=E−1 has magnitude binom(q+1,E−1)|α_i|^(q−E+2)|π_i|^(E−1). Ratio of term ℓ−1 to term ℓ in absolute value is ℓ/(q+2−ℓ)*|α_i|/|π_i|≤O_F(E/X)=o(1). Thus lower terms together o(1) of last term. For E≥3, last magnitude ≥(1−o(1))X^(E−1)≫X, so additive 2^(k−t)≤X cannot cancel. For E=2, magnitude is (q+1)|α_i|^q|π_i|≥2|α_i|X(1−o(1)) (q≥1 eventually by p^E size), still >X. Hence J≠0. Its absolute norm is integer divisible by p^E because P^E divides J, contradiction. This proves theorem.

For monic cyclotomic F, M=1, the same norm upper bound exists but nonvanishing at an embedding |α|>1 unavailable; remainder theorem still valid; also p=F(X) normally intrinsically simple as factor of X^m−1 of exact value p. This note restricts stronger Mahler theorem to noncyclotomic.

## Full-depth ideal-norm Padé theorem (17:14)
For fixed monic irreducible noncyclotomic F, d=degF, R=max_i|α_i|>1, p=F(X)>0 prime X=2^k, actual p^E|2^N+1, E≥2 arbitrary, uniformly
    (N/k)log R ≥ (1−o(1)) E k log2,
so log p≤(d+o(1)) sqrt(N logR log2/E). No rank assumption. This may be combined with Mahler theorem above, stronger depending root distribution. Proof:

As before K=Q(α), π=X−α prime ideal generator of norm p, and α is a local unit at π for large p (p∤Norm α fixed). Put N=qk+t, z=−π/α=1−X/α. Assume violation by fixed relative δ, so q logR≤(1−ρ)E k log2 with fixed ρ>0. Elementary size p^E≤2^N+1 implies q/E≥d−o(1)−1/E, since log p=d k log2+O_F(1/X). Thus q/E≪_F k and in growing E, j=q+1≥(1−o(1))E. For fixed E, j=q or q+1≥E eventually: from size, E d k≤N+o(1) and integers imply N≥E d k, hence q≥Ed.

**Growing E:** take n near (1−ρ/4)E, n+1, and m=E−1−n. The same integral Padé polynomials Q_n,P_n from the preceding [binomial Padé proof](dyadic-depth-odd-predecessor-height.md) satisfy Q_n(z)(1−z)^j≡P_n(z) mod z^E. Here j=q+1≥m+1 (actual lower bound above), so leading Q coefficient nonzero. Multiplying original congruence by 2^(k−t), we obtain α^j(1−z)^j+2^(k−t)≡0 mod π^E. Multiply Padé Q and clear α^{max(m,n)} (local unit), giving algebraic integer
    J_n=α^max(m,n)[α^j P_n(z)+2^(k−t) Q_n(z)]
divisible by π^E. At every complex embedding i, log|z_i|=k log2+O_F(1), log|α_i|≤logR, clearing denominator height cost O_F(E), Padé coefficient logs O(E log(2+j/E))=o(Ek) (because j/E≪k). Thus term logs respectively ≤j logR+m k log2+o(Ek)≤(1−ρ/2)E k log2, and ≤(n+1)k log2+o(Ek)≤(1−ρ/8)E k log2. Same bounds for adjacent n+1 (m−1). If J_n nonzero, its absolute norm is product of d such magnitudes, <exp(dE k log2+O_F(E/X))=p^E, yet divisible p^E (norm π^E). Hence J_n=J_(n+1)=0. Eliminating factors yields P_n(z)Q_(n+1)(z)−P_(n+1)(z)Q_n(z)=0. But polynomial cross difference is divisible by z^E and exactly degree E (only first product has nonzero degree-E leading coefficient), hence nonzero const*z^E. Impossible at z≠0 (X large). Uniform growing E proof allows E itself enormous; overhead E/X error remains o(Ek).

**Fixed E:** use Padé m=0,n=E−1, P=1 and
 Q_j(z)=Σ_{ℓ=0}^{E−1}binom(j+ℓ−1,ℓ) z^ℓ,
so (1−z)^j Q_j(z)≡1 mod z^E. If t≤ρk/2, floor j=q, original congruence gives Q_j(z)+2^t α^j≡0 modπ^E. After clearing α^(E−1), both terms at every embedding have log height ≤max((E−1)k log2, t log2+j log R)+O_{F,E}(log N) ≤(E−δ')k log2 for fixed δ'>0. Here violation implies N=O_E(k²), so log N=o(k). Thus norm zero and exact equality Q_j(z)=−2^t α^j. If t>ρk/2, ceil j=q+1 gives 2^(k−t)Q_j(z)+α^j≡0; term heights ≤max((E−t/k)k log2, j logR)+O_{F,E}(logN)≤(E−δ')k log2, again norm zero and exact equality. Unified A Q_j(z)=−B α^j where A,B positive powers2, Δ=log2(B/A) integer O(k).

Let C_j=binom(j+E−2,E−1)>0 leading Q. Rational function F_j(z)=Q_j(z)/(C_j(z−1)^(E−1)) tends to1 with ratio error O_E(poly(j)/|z|) as |z|≫poly(j). It is not identically1 because Q_j(1)>0 while denominator vanishes at1 (E≥2). Numerator of F_j−1 is a nonzero integer polynomial of coefficient bound poly_E(j); its roots all ≤poly_E(j) by Cauchy. At our z in any embedding |z|≈X/|α_i|≫poly(N), F_j(z)≠1 and |F_j(z)−1|≤poly_E(N)/X. Exact equality and z−1=−X/α give
 F_j(z)=(-1)^E 2^(Δ−(E−1)k) α^(j+E−1)/C_j.
Fix any embedding of α in C, choose principal complex logs (log(−1)=iπ). Since F_j(z) near1 and not equal1, its principal log Λ nonzero, size ≪poly_E(N)/X. It equals
 Λ=(j+E−1)log α+(Δ−(E−1)k)log2−log C_j+(E+2h)log(−1)
for some integer h=O_F(j+E) by imaginary branch adjustment. All integer coefficients O_{F,E}(N) (k=O_F(N) by elementary size); algebraic bases fixed except C_j of log height O_E(logN). Apply Baker–Wüstholz complex logarithmic form bound: A. Baker, G. Wüstholz, 'Logarithmic forms and group varieties', J. reine angew. Math. 442 (1993), 19–62, DOI 10.1515/crll.1993.442.19 (allows chosen complex logarithms of nonzero algebraic numbers, integer coefficients, nonzero form; omit any base 1/zero coefficient). Field degree fixed, one variable base log height O(logN), coefficient log size O(logN), all other heights O(1), so log|Λ|≥−O_{F,E}((log N)^2). Upper bound ≤−k log2+O_E(logN). Hence k≪_{F,E}(logN)^2, contradicting N=O_E(k²) from violation and k→∞. This proves fixed-depth case.

The subsequence argument gives the full uniform theorem.

## Nonmonic all-depth extension
Let F primitive irreducible in Z[T], degree d, positive leading A, F(0)≠0, α root, β=Aα integral, Rβ=max(1,max_i|β_i|), and assume J0=log A+log Rβ>0. For actual p=F(2^k)>0 prime, p^E|2^N+1, E≥2 arbitrary, uniformly
    (N/k) J0 ≥ (1−o(1))E k log2.
This includes monic noncyclotomic (A=1). It is a little weaker than desired Mahler refinements but extends to nonmonic with no E=o(k) restriction.

Let X=2^k, N=qk+t. In K=Q(α), π=AX−β has norm A^(d−1)p. For large p coprime A, exactly one prime ideal P above p divides π, with valuation1 and norm p, because rational norm has v_p=1. β also a P-unit (norm fixed). z=−π/β=1−X/α lies in P and X=α(1−z). Multiplying floor/ceil congruence by A^j, multiplying Padé Q and clearing β^max(m,n), yields algebraic integer P^E-divisible of form
  β^max(m,n)[A^j Q(z)+2^t β^j P(z)] (floor j=q),
or β^max(m,n)[2^(k−t)A^j Q(z)+β^j P(z)] (ceil j=q+1).
Notation P(z) here Padé numerator, P ideal distinguished by context. Assume violation so q J0≤(1−ρ)E k log2. Let L0=k log2, x=q log A/L0, y=q logRβ/L0, s=t/k. Then x+y≤(1−ρ)E. Coefficient 1-norm logs O(E log(2+q/E))=o(E L0) since q/E=O_F(k); clearing β powers and evaluation z_i=exp(L0+O_F(1)) cost O_F(E). 
For growing E, choose n=ceil(y+ρE/3) and n+1; m=E−1−n. These lie in 1..E−2 eventually, and j=q+1≥(1−o(1))E≥m+1 from elementary p^E height. Use ceil. First log/L0≤ x+1+n+o(E)≤(1−2ρ/3)E+o(E); second≤y+m+o(E)≤(1−ρ/3)E+o(E). At all embeddings norms <p^E because logp=dL0+log A+o(1); each integer is zero. Cross Padé determinant contradiction as before.
For fixed E, q≥E eventually by height (A>1 gives log p>dL0; monic case already shown), x+y≤E−ρ. Choose n=floor(y+ρ/4), 0..E−1,m=E−1−n. Floor when s+y−n≤1−η with η small positive <ρ/16, giving x+n≤E−3ρ/4 and s+y+m≤E−η. Otherwise ceil j=q+1: fail condition gives 1−s<y−n+η, first normalized log x+log A/L0+1−s+n <x+y+η+o(1)≤E−ρ/2; second y+logRβ/L0+m<E−ρ/4+o(1). Norm exact equality in both. Let ℛ=lead(P)/lead(Q), rational height O_E(logN); F(z)=P(z)/[Q(z)ℛ(z−1)^(m−n)] tends to1 with error O_E(poly(j)/X), nonidentical since P(1)≠0,Q(1)>0 and m≠n, or opposite coefficient signs if m=n≥1 (E≥2). Cauchy root bound after clearing denominators gives F(z)≠1 for |z|≫poly(N). Exact equality C A^j Q=−D β^j P with C,D positive powers2 yields
 F(z)=(-1)^(1−m+n) (C/D) 2^(−k(m−n)) α^(−j+m−n)/ℛ.
Choose small nonzero principal complex log and adjust multiple of 2πi using log(−1). Linear form in α,2,|ℛ|,−1, integer coefficients O(N), all fixed heights except ℛ logheight O_E(logN), hence Baker–Wüstholz lower log −O_{F,E}(log²N) contradicts upper −k log2+O(logN) and violation N=O_E(k²). This proves optional nonmonic theorem, still shape-only.
