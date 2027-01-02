# Odd cyclotomic Pell-unit class tower splitting every actual factor, with a fixed quadratic cubic quotient

Companion to the [even tower](factorial-canonical-Pell-unit-source-split-cyclotomic-2power-tower.md). New feature is that every ACTUAL exterior prime of the normalized shifted factorial splits, at ALL depths, in the odd tower. At the prime r=3 its first quotient is over a fixed quadratic degree. This does not exclude any owner.

Fix positive c and s=±1, F=n!/c=D A², F+s=T z², D,T>1 squarefree and coprime, so all primes of T,z are exterior and all primes of D,A literal. Put E=Q(sqrt M), M=DT, and beta=2F+s+2Az sqrt M, u=s beta, a unit of norm1. Let r be any fixed odd prime and assume u is not an r-th power in E. This holds on every primitive canonical Pell row: u=s beta, s itself an r-th power, and beta a fundamental unit. Prior primitive theorems give this on all but O_c(X^(33/34)) rows in [X,2X], or pointwise for small full square erasure, or on all large rows with the named Ma valuation input as previously established. In particular for r>=5 the earlier elementary trace-polynomial exclusion of prime index>=5 suffices; no unproved primitivity assumption is silently removed for r=3.

## 1. Local roots: both literal AND actual exterior primes

For every literal q<=n, u−1=2sF+2sAz sqrt M has positive valuation at every place above q. At any literal q≠r, the local r^k-th root near1 exists uniquely by Hensel for every k, since the exponent is prime to residual characteristic. At r, write a_r=v_r(A), d_r=v_r(D)∈{0,1}. The two terms in the display for u−1 have distinct valuations, so its exact rational-normalized valuation is a_r+d_r/2. For 1<=k<=a_r−1, log u/r^k has valuation >=1+d_r/2>1/(r−1), and exp gives a local root in E itself. All these specified roots are equivariant under local E conjugation, taking u to its inverse and the given root to its inverse.

Now crucially at ANY actual exterior p|F+s, at every completion of E, u≡−1 modulo its maximal ideal: F≡−s, while Az sqrt M has positive valuation since p divides z or T. Here p>n>=r, so Hensel gives a unique local r^k-th root congruent to −1, because r^k is ODD. This root is again equivariant under inversion, since the inverse of a residue −1 element is residue −1. No distinction between simple, even-depth or odd-depth owners is required.

## 2. Exact Kummer degrees and diagonal descent

For 1<=k<=a_r−1 set K_k=E(zeta_(r^k)), L_k=K_k(alpha) with alpha^(r^k)=u. E and the cyclotomic field are disjoint, since E has odd ramified primes besides r. The assumption u not an r-th power in E implies it is not an r-th power in K_k: otherwise a root of X^r−u would give a degree-r subextension of the abelian K_k/E, hence Galois over E and containing zeta_r, impossible since [E(zeta_r):E] is >1 and divides r−1. For completeness, a root of X^r−u has degree r: if of degree d<r, taking its norm gives u^d an r-th power in E, and gcd(d,r)=1 gives u an r-th power, contradiction. Thus Kummer theory gives Gal(L_k/K_k)=C_(r^k).

As u is a global unit, the extension L_k/K_k is unramified at every place of residual characteristic different from r; at r it splits by the local root. It is totally imaginary for r odd, so unramified everywhere. By §1 every literal q<=n and every exterior p|F+s splits completely in L_k/K_k.

As in the even tower, Gal(L_k/Q) has the canonical semidirect product C_(r^k)⋊(C2 x (Z/r^k)^*), with lift (epsilon,b) sending alpha→alpha^epsilon and action r-generator→its epsilon b-th power. For 1<=j<=k define H_j in Gal(K_k/Q) by
    b≡epsilon mod r^j,
and let F_j=K_k^(H_j). Its degree is phi(r^j), independent of k>=j. Equivalently at k=j, F_j is the fixed field of simultaneous conjugation of real E and complex conjugation on the cyclotomic field, a CM field. When r≡3 mod4, one may identify
    F_j=Q(sqrt(−r M)) · Q(zeta_(r^j)+zeta_(r^j)^(-1)),
since the unique quadratic cyclotomic subfield is Q(sqrt(−r)), and complex conjugation acts nontrivially on it. For r≡1 mod4 use the diagonal fixed-field definition (the displayed compositum with an imaginary quadratic twist would be incorrect).

In Gal(L_k/F_j)=C_(r^k)⋊H_j, the normal closure of the complement H_j consists of H_j together with r^j C_(r^k), since all epsilon b−1 divisible by r^j and for k>j take b=1+r^j, epsilon=1 to obtain exact valuation j. Its fixed field M_j gives
    Gal(M_j/F_j)=C_(r^j).
This descends compatibly from k=j or any higher available k.

Unramifiedness at primes q≠r follows because K_k/F_j is unramified there: inertia over Q in K_k at q≠r can only be the nontrivial E conjugation with b=1, which does not belong to H_j. L_k/K_k is unramified there. At r the local equivariant root in E identifies the local decomposition group in L_k/F_j with a subgroup of the canonical complement H_j, so the quotient is split. The same local-root argument at every literal q<=n and every actual exterior p|F+s shows that their decomposition groups are killed by the quotient: choose the prime of L_k whose root is the indicated near-one or near-minus-one local root. All other conjugate primes also split because the quotient is Galois. Thus M_j/F_j is everywhere unramified, with EVERY prime above EVERY rational prime dividing F(F+s) split completely. In fact every q<=n splits, not just the prime divisors of a given normalization.

By ordinary Artin reciprocity this gives a cyclic quotient of exact order r^j of the class group of F_j after quotienting by all ideal classes over literal primes and over the actual shifted-value prime factors. No bound on owner height, count or depth is imposed. The base degree grows with j, so this is not a class-number contradiction.

## 3. The fixed imaginary quadratic cubic quotient and a joint class quotient

Specialize r=3,j=1. Then F_1=Q(sqrt(−3DT)), with square factors of 3DT removed as usual. This is an imaginary quadratic field (D,T>1 independent and containing odd primes besides3), and M_1/F_1 is an unramified cyclic cubic extension splitting every prime above every rational prime dividing n!(F+s). It follows that the marked class group of this fixed quadratic degree has order divisible by3. This is an explicit source/cofactor-split special case of the odd cyclic class phenomenon, consistent with classical Scholz reflection; no priority claim.

One can combine it with the separately audited natural unramified cyclic4 over E'=Q(sqrt(−DT)). Put J=E' F_1=Q(sqrt(−DT),sqrt3), biquadratic over Q. Base-changing M_1/F_1 to J retains cyclic degree3 because the base change degree is2, and remains unramified and source/cofactor split. Base-changing the natural Rédei extension L/E' to J retains degree4: its unique quadratic intermediate field was K/E'=E'(sqrt B) with B=−sD, not E'(sqrt3), because D contains odd primes besides3 and T>1 is independent. (A relation differing by the squareclass −DT would also introduce a rough T-prime.) Thus the two extensions over J have coprime degrees3 and4, intersect trivially, and their compositum is everywhere unramified cyclic12 over J. All literal primes split completely in both factors; actual exterior primes split in the cyclic3 factor, while their cyclic4 readouts remain as previously computed. This is a fixed-degree-four class quotient of order12; not a growing class-number bound.

## Limits

The odd tower splits all actual factor primes because −1 has an odd root, so it gives no nontrivial Artin image at an individual squareowner. It shows precisely that a large source-split class character can coexist with all actual cofactor primes also split; merely killing those classes cannot contradict class capacity. The corresponding class number lower bounds (fixed quadratic 3, degree-four 12, or r^j over growing degree phi(r^j)) are fully compatible with available discriminant/class-number estimates, even in high square-erasure sectors. No actual owner occurrence, exclusion, or fixed-shift squarefree-infinitude theorem follows.


AI-generated proof note with independent internal checks; no claim of peer-reviewed priority or fixed-shift squarefree-infinitude closure.
