# Smooth prime neighbors in either sign and every fixed reduced progression

Source-based supplement to the checked fixed-one progression adaptation of OpenAI's weighted-dilation smooth predecessor proof. This is a mathematical extension of that source, not part of the existing Lean formalization.

**Claim.** Fix sign eta∈{−1,+1}, positive integer M, reduced class a mod M, and any fixed delta>0. There is a fixed positive even A0 (depending only on a,M,eta) such that for all sufficiently large x there are x^(1−o(1)) primes p=A0 u+eta in (c x,C x], p≡a mod M, with P^+(p−eta)<=x^delta. More precisely x<=u<=2x and one may impose the exact fixed valuations at primes dividing M consistent with the residue choice below. Hence arbitrarily smooth p−1 and arbitrarily smooth p+1 occur on near-full-power prime subsets in every fixed reduced AP, separately for each sign (not simultaneously). No moving modulus or fixed nonabelian splitting assertion.

## 1. Reduction to a unit class for u

For each prime l|M, put e_l=min(v_l(a−eta),v_l(M)), interpreting v_l(0)=infinity. Choose A0 with these fixed l-adic exponents, and make it even if M odd by multiplying by 2. If M even then a and eta are odd, so e_2>=1, hence A0 is already even. Write g=gcd(A0,M), M'=M/g. Since g divides a−eta, gcd(A0/g,M')=1 and gcd((a−eta)/g,M')=1 by the min choice. Therefore p=A0 u+eta≡a mod M iff

    u≡v:= ((a−eta)/g)*(A0/g)^(-1) mod M',

a unit class. If M'=1 this is no restriction. Candidate u from the original smooth source has all prime factors >=(log x)^20, so for large x it is a unit modulo any fixed modulus used, including M'. For l|M, v_l(A0 u)=v_l(A0)=e_l exactly. Thus if a−eta≡0 modulo l^v_l(M), the construction realizes precisely that valuation, not arbitrary larger ones; larger specified valuation can be arranged by enlarging the fixed modulus and choosing a compatible reduced class. Any extra factor 2 when M odd is also fixed.

Notation A(u), Psi, X_A, L=log x, W=exp(sqrt L) and candidate geometry are exactly as in the prior fixed coefficient note and original source. Define

    X_v = sum_(u≡v mod M') A(u)Psi(u/x).

We use the same published source commit a2bbc6fd79ca59f967fa6599169d1e688ca75185; exact Type I/II/prime extraction source files and blobs are in the companion note. Only modifications beyond that note are detailed below.

## 2. Both signs in fixed-coefficient Type II

For N_u=A0u+eta the proof of fixed-coefficient Type II remains valid. Preliminary divisor moments use the injective values A0u+eta~x, with log N_u=L+O_A0(1). Diagonal uses divisors of (mn−eta)/A0, then v−eta in divisor moment sum. In the off diagonal:

    mn=A0eh+eta,   m'n=A0eh'+eta
    m'−m=A0e k,    h'−h=k n,
    z=m'h,         mh'=z+eta k.

Here n is a unit modulo A0e because eta=±1. Conversely positive e=(m'−m)/(A0k) integral via m'≡m mod A0|k|, and z=m'h,z+eta k=mh' imply

    m(h'−h)=k(A0eh+eta).

Roughness of m gives (m,k)=1, so n=(A0eh+eta)/m positive integral (A0>=2 and e,h>=1 even in eta=−1 case) and both equations recovered. Congruence imposed by characters mod A0|k|; shift is eta k, covered by the original lifted shift theorem for signed nonzero shifts. Pulled-back n is now (m'−m)z/(kmm')+eta/m, no derivative change beyond constants. The rest of Type II, including all coefficient exponents and late choice order, is unchanged.

Impose the extra progression on N_u=mn directly, via

    1_(mn≡a mod M) = (1/phi(M)) sum_(lambda mod M)
                            conjugate(lambda(a)) lambda(m)lambda(n).

The zero extension off units ensures both sides also zero when mn is not a unit. For each fixed lambda twist alpha_m by lambda(m), beta_n by lambda(n). The discrepancy condition of the original lifted shift theorem is stable under such fixed character multiplication (increase the prescribed character modulus exponent to absorb M). All roughness, support and coefficient bounds are unchanged. Thus arbitrary fixed AP is incorporated into the generalized Type II without placing a character on group-prime factors or violating endpoint invariance.

This same way of imposing progression is used explicitly in OpenAI's companion "Primitive roots for every admissible integer base", source preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/12-construction.tex, lemma label con:type-ii. That source applies it to its controlled-predecessor weight, not to arbitrary smooth predecessors. Its exact character expansion and discrepancy stability are nevertheless the same operation here.

## 3. Candidate mass in the unit class

The pointwise candidate upper bound and support geometry are unaffected. We have

    X_v = X_A/phi(M') + O_D(x L^(−D))

for every fixed D>0. To prove this, use the original Type I decomposition extracting a pure-prime slot in Q0:

    A(u)=sum_(p r0=u, p∈Q0) b(r0),  b(r0)>=0,
    b(r0)≪ L^O(1) tau(r0).

The notation r0 here is a residual integer, not the original fixed slot count. Every such r0 and p is coprime M' eventually. On each contributing dyad p~P, r0~R with PR~x and P≥x^c for fixed c>0, the condition u≡v prescribes p≡v r0^(-1) mod M'. PNT in fixed reduced AP (or the already imported Siegel-Walfisz theorem), with partial summation against Psi(p r0/x), gives the prime sum in that class equal to 1/phi(M') times its unrestricted sum plus O_A(P L^(−A)) for arbitrary fixed A, uniformly in r0 and admissible dyad/cutoff. This is standard partial summation because the cutoff has bounded variation at p scale, the endpoints of Q0 just restrict to an interval, and log P asymptotic to L. Sum over r0 with the stated divisor bound and the O(log^2 x) dyads; any log losses are absorbed by A. This proves the estimate. In particular X_v~X_A/phi(M')≫_M x L^(−C_A), with comparison constants independent of late rough-slot index as the original candidate comparison was uniform there.

## 4. Type I with two unit congruences

For squarefree d coprime A0M, count d|N_u in the restricted class u≡v mod M'. These specify independent unit classes u≡−eta A0^(-1) mod d and u≡v mod M'. Set

    r_v(d)=sum_(d|N_u,u≡v mod M') A(u)Psi(u/x)−X_v/phi(d).

For every fixed vartheta<1/2, D>0, the same bound as original holds:

    sum_(d<=x^vartheta, (d,A0M)=1) mu²(d)|r_v(d)|
                     ≪ x L^(−D)+X_A L^(−18).

Here is the explicit modification of source prop:typeI. Expand the two unit restrictions by Dirichlet orthogonality modulo M' and d, with normalization 1/(phi(M')phi(d)). The principal-principal term before subtracting is X_A/(phi(M')phi(d)) minus exactly the original coprime-mass error divided by phi(M'), bounded in total by X_A L^(−18). Replacing X_A/phi(M') by X_v incurs negligible sum by section 3 and sum_{d<=x}1/phi(d)≪L.

For nonprincipal pairs, fix the character lambda modulo M' (finitely many). Write each character chi modulo squarefree d as induced by primitive chi_f modulo f|d, f>=1, with d=hf and (h,f)=1. The factors lambda(p),lambda(r0) and restrictions (p,h)=(r0,h)=1 may be inserted into the p and r0 coefficients in the original conductor dyad estimate; their modulus is <=1. For f>L^C the original multiplicative large sieve over primitive chi_f therefore works verbatim, uniformly in the fixed lambda twist; phase factors specifying the unit classes are harmless under absolute bounds. For f<=2L^C (including f=1 when chi principal), lambda chi_f is a nonprincipal character of modulus <=M'2L^C unless both original characters are principal, already handled. Indeed (d,M')=1 and their conductors coprime. Apply Siegel-Walfisz to the pure Q0 prime slot with that product character, as original. The coprimality restriction from h omits only O(1) primes because Q0 primes >=x^c and h<=x^vartheta; source costs unchanged. This proves the same Type I bound after summing the finitely many lambda.

Since N_u≡a mod M and gcd(a,M)=1, and N_u≡eta mod A0, none of the primes dividing A0M can divide N_u. Omit these primes from the sieve. The local density of each remaining sieve prime is exactly 1/(l−1). Replace the fixed singular constant by

    S_A0M = [2 prod_(l>=3)(1−1/(l−1)²)]
                    *prod_(l|A0M,l>2)(1−1/(l−1))^(-1)>0,

and X_A by X_v in all lower sieve terms. Finite omissions preserve all original sieve-density bounds. Error term X_A L^-18 remains negligible compared with X_v times inverse fixed log powers because X_v~X_A/phi(M').

## 5. Composite extraction and upper bound

Ordinary rough/prime proxies are unchanged, as in the fixed coefficient proof. Type II in the progression from section 2 applies. In the unbalanced composites, p>W so p is coprime A0M eventually, and the inner preliminary rough-sieve uses d coprime A0M throughout. Generalized Type I (section 4) yields the same bin terms with V_(A0M)(W)=prod_(l<=W,l∤A0M)(1−1/(l−1))~S_A0M V(W). The ordinary roughness density integral is unchanged; dividing by V(W) gives singular factor S_A0M. The one-prime contribution after subtracting unbalanced composites remains at least S_A0M X_v/(2L), by the same choice order and sufficiently small b1.

For balanced composites, apply generalized Type II twice in N_u≡a mod M, then use the same positive upper bound. Drop this progression restriction in the positive count (enlargement). In each micro assignment D1|u now implies mn≡eta mod A0 D1; drop A0 and retain mn≡eta mod D1. For l∤A0 D1, u banned iff mn≡eta mod l, which has l−1 residue pairs since eta unit, disjoint from mn≡0's 2l−1 pairs. Omit primes l|A0 from the upper sieve as in the fixed coefficient note. Thus all balanced lattice and mask estimates are identical for eta=±1, giving O_(A0)(X_A V(W)²) per dyadic pair. Since X_A≪_M X_v, this is O_(A0,M)(X_v V(W)²) with constant independent of kappa,b1 and late choices. Combined balanced contribution <=C_bal,A0,M (kappa+1/L) X_v/L+o(X_v/L).

Choose fixed A0,M and candidate geometry first, then kappa small relative to S_A0M and this fixed balanced constant, then b1, rough slot, mesh and analytic precisions in the original order. Positive prime mass ≫X_v/L remains. The original exp(O(sqrt L)) pointwise weight and candidate mass imply x^(1−o(1)) distinct values p=A0u+eta. Since p−eta=A0u and A0 fixed, their neighbor smoothness is as claimed. The sign and progression adaptation is fully at the mathematical source level, not a claimed Lean verification of these extra statements.

## 6. Limits of the extension

For eta=+1, every fixed reduced progression now has arbitrary smooth predecessors; for eta=−1, every fixed reduced progression has arbitrary smooth successors. The assertions are separate. Neither proves p−1 and p+1 simultaneously smooth or smoothness of p^f−1 for all f>=2. Also this is still a fixed rational congruence condition. Complete splitting in a fixed nonabelian Galois extension is not generally determined by any such progression; there is no basis here to claim arbitrary smooth split primes in that setting. The alpha,delta and fixed modulus choices have no established uniform growth rate.
