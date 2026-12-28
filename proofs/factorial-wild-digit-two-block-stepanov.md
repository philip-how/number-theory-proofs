# A power saving for true factorial Fermat-digit fibres by two-block Stepanov
28 December 2026. AI-assisted research note. This is a power saving improving the earlier logarithmic digit-fibre bound, including growing digit menus and shorter physical intervals. It concerns the actual factorial recurrence and true mod-p² wild digit. It does NOT give a singleton square-owner exclusion; for one fixed ordinary factorial residue the tame-only p^{2/3} bound can be stronger.

For an odd prime p, write q_p(u)=(u^{p-1}-1)/p mod p on integer p-units; F_p(n)=q_p(n!), 0≤n<p. Let T⊂F_p have size m0≥1, let I be any consecutive physical interval of N≤p rows. Then uniformly
  #{n∈I:F_p(n)∈T} ≪ min(N, N^{10/13} p^{2/13} m0^{9/13}).
The implied constant is absolute. In particular a single digit fibre on all p rows is O(p^{12/13}); menus m0≤p^{1/9−ε} have a power-saving bound on all p rows. If p∤c and p²|n!+c, then F_p(n)=q_p(c), so this counts a necessary condition on actual square owners without imposing the tame residue. For e.g. N=p^{2/3+ε}, one fixed digit has saving relative to N of order p^{3ε/13}. The ordinary residue n!≡-c modp remains separate.

## 1. Two prescribed adjacent block digits
Let 1≤H≤p^{1/13}, let d1,d2≤H, and take consecutive block polynomials
  B1(X)=∏_{j=1}^{d1}(X+j), B2(X)=∏_{j=d1+1}^{d1+d2}(X+j).
Their roots are simple and disjoint mod p for large p. Fix any t1,t2∈F_p. We prove uniformly that the number of n∈F_p represented by physical integers for which both B_i(n) are units and q_p(B_i(n))=t_i is
  O(p^{2/3}(H+1)^{4/3}).
Here and below evaluations of q use the given physical integer representative, not an arbitrary residue lift.

The resultant Res_X(B1(X)-A,B2(X)-B) is a nonzero polynomial in F_p[A,B], of total degree≤d1+d2≤2H. Nonzero follows since A,B are independent transcendental variables; fixing A leaves finitely many roots and independent B cannot be their B2 values. It vanishes after A=B1(X), B=B2(X). Choose a nonzero polynomial relation G(A,B) over F_p of least total degree, hence degree≤2H<p. It is nonconstant and irreducible (a factor relation would have lower degree), and at least one partial derivative is nonzero. Any nonzero partial derivative does not vanish after substitution A=B1(T),B=B2(T), since it has smaller degree than G.

Lift G's coefficients arbitrarily to integers; denote lifted polynomial by G̃. Choose integer representatives t_i and U_i(X)=(1+p t_i)B_i(X). Since q_p(1+pt_i)=-t_i, the prescribed digits imply q_p(U_i(n))=0, hence U_i(n)^p≡U_i(n) mod p². Let
  K(X)=G̃(U1(X),U2(X))/p ∈ Z[X],
  P(X)=[G̃(U1(X)^p,U2(X)^p)-G̃(U1(X),U2(X))]/p ∈ Z[X].
Both terms defining P are divisible by p coefficientwise: modulo p the second is the relation 0, and the first is its Frobenius power (coeffs in F_p). At a prescribed-digit pattern, P(n)=0 mod p because the numerator values agree mod p². We now regard P as polynomial over F_p; deg P≤2H² p, deg K≤2H².

By exact derivative of the integer formula and reduction mod p,
  P'(X)=R(X,X^p),
  R(X,T)= (B1'(X)/B1(X)) C1(T)+(B2'(X)/B2(X)) C2(T)-K'(X),
  C1(T)=B1(T) G_A(B1(T),B2(T)), C2(T)=B2(T) G_B(B1(T),B2(T)),
with K' reduced mod p. View T independent. At least one C_i nonzero by minimality of G; its block gives a nonzero simple pole of R in F_p(T)(X), since B1 and B2 have disjoint roots, log derivative residue 1, and K' is polynomial. Put D(X)=B1(X)B2(X), J(X,T)=D(X)R(X,T). Let M=4(H+1)^2. Then deg D, deg_X J, deg_T J all ≤M: log-derivative terms contribute X-degree≤2H-1 and T-degree≤2H², and DK' X-degree≤2H+2H²-1. Also deg P≤M p. These bounds and existence of nonzero simple residue are uniform, no integer coefficient height assumptions.

## 2. Scalar differential nonvanishing lemma
General setup: polynomial P∈F_p[X] with P'(X)=R(X,X^p), R=J/D, D∈F_p[X] nonzero, J∈F_p[X,T], separate degrees as above ≤M. Assume R as rational function in X over K0=F_p(T) has a nonzero simple-pole residue. For a nonzero auxiliary polynomial A(X,T,Y)∈F_p[X,T,Y] of X-degree≤a, Y-degree≤c, arbitrary finite T-degree, assume
   a<p, c<p, c(2a+M)<p.
Then Ψ(X)=A(X,X^p,P(X)) is not identically zero.

Proof. Suppose Ψ=0. Regard A∈K0[X,Y], choose an irreducible factor Φ whose evaluation vanishes. This is valid since the evaluation K0→F_p(z), T→z^p, is an embedding, and z has minimal polynomial X^p-T of degree p over K0 (T is not pth power in F_p(T)). If Φ independent of Y, its X-degree<p makes vanishing impossible. Else Φ has Y-degree c0∈[1,c]; it is primitive and irreducible over K0(X)[Y] by Gauss, and separable because c0<p.
On K0(X,Y) use derivation δ=∂_X+R(X,T)∂_Y, T constant. Differentiating the evaluated zero relation correctly gives δΦ(z,z^p,P(z))=0 (d(z^p)/dz=0). Clear denominators: DδΦ=DΦ_X+JΦ_Y has X-degree≤a+M, Y-degree≤c0. The Y-resultant of Φ and DδΦ vanishes after evaluation at X=z over K0 because both have the common Y-value P(z); its X-degree≤c0(a+M)+c0 a≤c(2a+M)<p. By minimal polynomial X^p-T the resultant must be identically zero (if DδΦ=0 polynomial, divisibility below already follows). Thus irreducibility gives Φ | DδΦ in K0(X)[Y].
For a separable root α of Φ over K0(X), extend ∂_X uniquely to its finite separable field. Differentiating Φ(X,α)=0 yields Φ_X+Φ_Y α'=0, and divisibility yields Φ_X+RΦ_Y=0 at α. Since Φ_Y≠0 at α, α'=R. Take field trace divided by degree c0, a p-unit. Derivation commutes with trace, as it commutes with the embeddings by uniqueness of separable extension. Thus a rational function in K0(X) has derivative R. Impossible at a nonzero simple-pole residue: the derivative of a rational function has no Laurent (X-a)^-1 coefficient, in every characteristic. Contradiction. This proves nonvanishing.

## 3. Uniform root bound
Assume p sufficiently large, H≤p^{1/13}, M=4(H+1)² (in particular M≪p^{2/13}). Choose
  a=floor(p^{2/3} M^{2/3}/8),
  b=floor(p^{1/3} M^{1/3}/8),
  c=floor(p^{1/3} M^{-2/3}/8),
  r=floor(p^{2/3} M^{-1/3}/1024).
All positive for large p, a,c,r<p and c(2a+M)≤p/32+p^{1/3}M^{1/3}/8<p. Use aux A of individual X,T,Y degrees ≤a,b,c, with (a+1)(b+1)(c+1) unknown coefficients, at least p^{4/3} M^{1/3}/512.
Define A_0=A and A_{k+1}=D∂_X A_k+J∂_Y A_k-kD' A_k. This is D^k δ^k A=A_k by induction, and separate X,T degrees of A_k are bounded by a+kM, b+kM. Y-degree stays≤c. Impose the polynomial identity A_k(X,X,0)=0 for each 0≤k<r. There are at most
  r(a+b+1)+M r(r-1)
linear conditions, since each substituted polynomial has degree at most a+b+2kM. For large p, a+b+1≤p^{2/3}M^{2/3}/2. Thus this total ≤p^{4/3}M^{1/3}(1/2048+1/1024²), strictly less than unknown count. A nonzero A exists. By section 2 Ψ(X)=A(X,X^p,P(X)) is nonzero. Its degree≤a+pb+Mp c≤(3/8)p^{4/3}M^{1/3}, using M≤p². At each n∈F_p with P(n)=0 and D(n)≠0, the first r derivatives of Ψ (orders 0 through r−1) vanish by imposed identities since n^p=n and denominator D unit at n. Since r<p, this is multiplicity≥r, as all factorial denominators through r−1 invertible. Also r≥p^{2/3}M^{-1/3}/2048 for large p. Number of such roots≤degree/r≤768 p^{2/3}M^{2/3}=O(p^{2/3}(H+1)^{4/3}). All prescribed block-digit patterns are among these roots, proving section 1. No external Stepanov citation is required for correctness, though classical truncated-log Stepanov method underlies approach.

## 4. Factorial fibre count, short intervals, growing menus
Let m=#hits in physical interval I length N. Order hits n_1<...<n_m. Gaps d_i=n_{i+1}-n_i have total≤N-1. At most N/H gaps exceed H. Among m−2 adjacent-gap pairs, at most 2N/H have either gap >H. Every remaining adjacent pair has 1≤d1,d2≤H, and represents a triple consecutive hits n,n+d1,n+d1+d2. The ordinary exact factorial recurrence gives:
 q_p(B1(n))=F_p(n+d1)-F_p(n),
 q_p(B2(n))=F_p(n+d1+d2)-F_p(n+d1).
All involved blocks units since final index<p. For each of H² gap choices and m0³ choices of the three target digits, section 1 bounds the number of possible starts uniformly by O(p^{2/3}(H+1)^{4/3}). Thus, also trivially for m<3,
 m ≪ N/H +1+ H^{10/3} p^{2/3}m0³.
Let Z=N/(p^{2/3}m0³). If Z<2^{13/3}, the desired bound m≪N^{10/13}p^{2/13}m0^{9/13}=N Z^{-3/13} follows from m≤N. Otherwise set H=floor Z^{3/13}≥2, at least Z^{3/13}/2, and H≤(p^{1/3})^{3/13}=p^{1/13}. Then N/H≤2N Z^{-3/13} and H^{10/3} p^{2/3}m0³≤Z^{10/13}p^{2/3}m0³=N Z^{-3/13}. This proves the theorem after combining m≤N. No assumption that N~p or menu fixed is needed.

## Scope, priority, relation to earlier notes
Earlier proofs/factorial-fermat-digit-logarithmic-saving.md used multivariate finite logs and rational dilations to obtain p/loglog p for one target and menus exp(log^.85 p), with local N very near p. Here the key new construction uses an algebraic relation among TWO disjoint products of consecutive factors, evaluates their actual Teichmüller contacts, and forms a scalar divided-Frobenius polynomial with nonzero simple-pole differential. Thus scalar resultant independence replaces iterated multivariate elimination and yields fixed power saving. The scalar trace/resultant argument is closely related to that earlier finite-log proof and should be credited as such; no broad novelty claim on Stepanov itself.
For each actual fixed shift p²|n!+c one obtains the true digit target q_p(c), but tame congruence already has a smaller p^{2/3} fibre bound. The real new information is an independent wild power saving, also for large menus and N>p^{2/3+ε}. It does not solve actual generic singleton owners or either fixed-shift #1102 case.

## 5. Optional simultaneous-target refinement
The same method simultaneously bounds all target pairs, improving the menu exponent from 9/13 to 6/13:
  #{n∈I:F_p(n)∈T} ≪ min(N, N^{10/13}p^{2/13} m0^{6/13}).
In particular on all p rows the bound is p^{12/13} m0^{6/13}, nontrivial for m0≤p^{1/6−ε}. This sharpens section 4 (no change to single-target case).
Fix blocks B_i and use P_0 constructed with U_i=B_i, i.e. t1=t2=0. At target digits t_i, the integer polynomials U_i=(1+pt_i)B_i satisfy U_i^p≡B_i^p mod p² coefficientwise (binomial theorem). Also
  G̃(U1,U2)≡G̃(B1,B2)+p(t1 B1 G̃_A(B1,B2)+t2 B2 G̃_B(B1,B2)) mod p².
Thus P_t=P_0-W_t mod p, W_t(X)=t1 C1(X)+t2 C2(X) with C_i from Section 1, and degree≤M. All prescribed patterns of t1,t2 satisfy P_0(n)=W_t(n) mod p. For a menu of size m0 the relevant target differences have at most S=m0³ ordered pairs (from three labels, possibly fewer).
If S²>p the refined final estimate is trivial because m0>p^{1/6} and N≤p. So assume S²≤p. Use the same scalar nonvanishing lemma and differential recurrence A_k for P_0, with degrees and order
 a=floor(p^{2/3} S^{-1/3} M^{2/3}/8),
 b=floor(p^{1/3} S^{1/3} M^{1/3}/8),
 c=floor(p^{1/3} S^{1/3} M^{-2/3}/8),
 r=floor(p^{2/3} S^{-1/3} M^{-1/3}/1024).
All positive for H≤p^{1/13}, M≪p^{2/13}, S≤sqrt p and large p. a,c,r<p and c(2a+M)≤p/32+p^{1/3}S^{1/3}M^{1/3}/8<p. Unknown coefficient count≥p^{4/3} S^{1/3} M^{1/3}/512.
For every target t and 0≤k<r, impose polynomial identity A_k(X,X,W_t(X))=0. Since Y-degree≤c, substituted X-degree≤a+b+cM+2kM. Hence number linear constraints≤S[r(a+b+cM+1)+M r(r-1)]. Using S²≤p gives b and cM each at most p^{2/3} S^{-1/3} M^{2/3}/8 (because ratio p^{-1/3}S^{2/3}M^{-1/3}≤1). Therefore a+b+cM+1≤p^{2/3} S^{-1/3} M^{2/3}/2 for large p and constraint total≤p^{4/3}S^{1/3}M^{1/3}(1/2048+1/1024²), below unknown count. Obtain nonzero Ψ(X)=A(X,X^p,P_0(X)), degree≤a+pb+Mp c≤(3/8)p^{4/3} S^{1/3} M^{1/3}, with multiplicity≥r simultaneously at the union of all target-root sets away from D=0. Since r≥p^{2/3} S^{-1/3} M^{-1/3}/2048, union size≤768 p^{2/3} S^{2/3} M^{2/3}. This is O(p^{2/3} m0² (H+1)^{4/3}).
Now the adjacent-gap argument sums over H² gap pairs but NOT target pairs, giving m≪ N/H+1+H^{10/3}p^{2/3}m0². Optimize as in section 4 with Z=N/(p^{2/3}m0²): if Z small, trivial N bound suffices, else H=floor Z^{3/13}≤p^{1/13} gives revised estimate. This is the scalar multiple-target variant of the classical Heath-Brown–Konyagin Stepanov improvement (cf. New bounds for Gauss sums derived from kth powers, and for Heilbronn's exponential sum), not a claim of a new general polynomial-method paradigm.

## Exact construction checks
Companion [exact checker](../checks/factorial-wild-digit-two-block-stepanov.py). Direct modular polynomial computations for 87 combinations of odd p≤37 and block lengths d1,d2≤3 with disjoint roots: PASS coefficientwise divisibility, exact derivative identity after multiplying D, nonzero C1 or C2, simultaneous-target identity P_t=P_0−W_t, and 90 physical prescribed-digit contact evaluations P_t(n)=0. Every tested lifted relation had K≠0, deliberately testing the subtraction term (random coefficient lifts and target scalars). This checks the algebraic construction, not the abstract Stepanov proof.
Primary antecedents: D. R. Heath-Brown, An estimate for Heilbronn's exponential sum (1996), https://ora.ox.ac.uk/objects/uuid%3A455db511-6d3c-433c-b391-7b7dc22b723c, and Mit'kin root bound acknowledged there; Heath-Brown–Konyagin multiple-target variant. Z. Chen and A. Winterhof, Interpolation of Fermat quotients, DOI https://doi.org/10.1137/130907951, bounds coincidence q_p(u)=P(u) for individual integer u. M.-C. Chang, Short character sums with Fermat quotients, Acta Arith.152 (2012) 23–38, DOI https://doi.org/10.4064/aa152-1-3, primary PDF https://www.impan.pl/shop/en/publication/transaction/download/product/83641, studies individual q_p(u), u q_p(u), primes. Garaev–Luca–Shparlinski, Exponential sums and congruences with factorials, arXiv:math/0403424, treats ordinary tame factorials. Focused searches found no direct prior bound for true prefix digit q_p(n!) of this form. State no priority claim.

 
For the multiple-target antecedent see D. R. Heath-Brown and S. Konyagin, *New bounds for Gauss sums derived from kth powers, and for Heilbronn's exponential sum*, Quart. J. Math. 51(2) (2000), 221–235, https://doi.org/10.1093/qjmath/51.2.221.

## 6. Extension to actual polynomial or rational shifts
Let C∈Q(X) be any fixed nonzero rational function, with numerator/denominator cleared to integer polynomials. For sufficiently large p (exclude finitely many bad coefficient/reduction primes), on physical n<p where C(n) is a p-unit, put F_{p,C}(n)=q_p(n!/C(n)), with q on rational p-units defined additively. Omit invalid n. The identical conclusion of section 5 holds with implied constant depending on C:
 #{n∈I:C(n) unit, F_{p,C}(n)∈T} ≪_C min(N,N^{10/13}p^{2/13}m0^{6/13}).
In particular actual p²|n!+C(n) (when the shift is integer or rational congruence makes sense) implies F_{p,C}(n)=0. No singleton conclusion follows.
Here are the necessary changes, including nonzero residue despite overlapping shift factors.
At a triple of hits n,n+d,n+d+e with gaps d,e≤H, define rational functions
 U_0(X)=prod_{j=1}^d(X+j) C(X)/C(X+d),
 V_0(X)=prod_{j=d+1}^{d+e}(X+j) C(X+d)/C(X+d+e).
Choose coprime integral numerator/denominator for C and exclude finitely many primes dividing their resultant, leading coefficients or contents. Thus at a valid physical row both numerator and denominator are p-units. The prescribed digits are endpoint differences as before. Valid physical starts make all numerator and denominator factors p-units. Numerator/denominator degrees ≤H+O_C(1), and after reduction modp degrees at infinity d and e. Choose a minimum-total-degree nonzero polynomial relation G(A,B) over F_p satisfied by (U_0,V_0). Its existence and degree O(H+deg C) follow from the resultant of their reduced numerator minus A/B times denominator as appropriate; it is nonzero by transcendence of independent A,B and absence of fixed common numerator/denominator roots. Both partial derivatives cannot vanish, since degree<p for H≤p^{1/13}, and any nonzero partial derivative has nonzero evaluation by minimality. As before C1(T)=U_0(T)G_A(U_0(T),V_0(T)), C2(T)=V_0(T)G_B(...).
Lift U_0,V_0 using the displayed exact rational functions over Q, and scale by 1+pt_i for prescribed digits. Define K=G̃(U,V)/p, P=[G̃(U^p,V^p)-G̃(U,V)]/p now rational. These have p-integral numerator after clearing denominators: both evaluated G numerators vanish coefficientwise modp by relation/Frobenius, and denominators are nonzero polynomials modp. Degrees of K numerator/denominator O((H+D_C)^2), and P numerator/denominator O(p(H+D_C)^2), where D_C is total numerator+denominator degree plus 1. At a physical valid digit pattern, denominators are units and P(n)=0 mod p.
After reduction the same differentiation gives
 R(X,T)=(U_0'(X)/U_0(X)) C1(T)+(V_0'(X)/V_0(X)) C2(T)-K'(X), P'=R(X,X^p).
The log derivatives still have simple poles, but may share roots from C. They are linearly independent as rational functions in X over any extension of F_p: if D=deg(numerator C)-deg(denominator C), the unit leading coefficients at infinity and first terms are
 U_0(X)=X^d(1+a/X+...), a=d(d+1)/2-Dd,
 V_0(X)=X^e(1+b/X+...), b=ed+e(e+1)/2-De.
So their logarithmic derivatives begin d/X-a/X² and e/X-b/X², with determinant e a-d b=-de(d+e)/2 nonzero mod p (d+e<p). A linear combination with all simple residues zero has no finite poles even over algebraic closure and tends to 0 at infinity, hence zero. Independence and nonzero C_i force at least one nonzero simple residue in the combination over F_p(T); K' has no simple-pole residue in any characteristic. This is the exact replacement for the disjoint-polynomial-root argument.
Clear R denominator D_*(X,T) (now may depend on T), numerator J. Their individual X,T degrees are ≤M where M=O((H+D_C)^2) with absolute implied constant, taking unreduced products of the original factor denominators to ensure D_*(n,n) unit at all valid physical starts. Over K0=F_p(T), the scalar nonvanishing proof is unchanged: deg_X(D_*δΦ)≤a+M, and a rational derivative cannot have nonzero simple residue even at an algebraic pole (pass to algebraic closure of K0 which consists of constants for ∂_X). The Stepanov recurrence becomes A_{k+1}=D_*∂_X A_k+J∂_Y A_k-k(∂_X D_*)A_k, since T is constant under δ. Identical separate degree bounds hold. Ψ=A(X,X^p,P(X)) is rational; its numerator after clearing denominator of P to power c has degree≤a+pb+Mpc, and denominator is unit at valid starts, so multiplicity argument applies equally well.
In section 5, scaling by 1+pt_i gives same target relation P_t=P_0-W_t modp as rational functions. W_t=t1 C1(X)+t2 C2(X); numerator and denominator degrees ≤M after enlarging constant M. In the condition A_k(X,X,W_t(X))=0 multiply by its denominator to power c; degree≤a+b+2kM+cM exactly as before. Therefore single and simultaneous target root counts O(p^{2/3}S^{2/3}M^{2/3}) follow by the same parameter choices; M≪_C (H+1)^2, and H≤p^{1/13} implies required inequalities for sufficiently large p. Finally ordered hit-gap combinatorics is unchanged even when omitting invalid rows (gaps between valid hits span≤N). This proves extension with constant depending on fixed C.
