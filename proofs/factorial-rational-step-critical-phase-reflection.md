# Critical-gap phase count for actual rational-step trajectories and rational-shift factorial reflection

2 January 2027. AI-assisted partial proof. Extends the harmonic critical-gap discriminant method to fixed rational recurrence steps with a growth or decay imbalance. The new actual factorial application is reflection under an arbitrary fixed rational shift; its correct reciprocal-square phase is H_n minus the logarithmic derivative of the shift, not just H_n. This is a structured actual-contact result, not closure of fixed-shift squarefree infinitude.

## 1. General rational-step theorem

Let R(T) be a fixed nonconstant rational function in Q(T), with numerator/denominator degrees differing, or with equal degrees but absolute leading-coefficient ratio not equal to 1. Let G(n) be any rational sequence, nonzero and finite over Q on all sufficiently large integer n, with

    G(n)/G(n-1)=R(n).

A fixed nonzero starting factor is permitted. Let A be a fixed finite menu of nonzero rational target values. For primes P<p<=2P, discard the finitely many primes making the rational polynomials or the fixed menu coefficients degenerate, and consider physical rows 0<=n<p in the range of the sequence. Break each prime's row interval into consecutive runs whenever a step R(j) is not a p-unit or its displayed numerator or denominator vanishes modulo p. There are O_R(1) runs, because the fixed numerator and denominator polynomials have bounded degrees and there are at most p physical residues. Within each such run define a derivative phase L_p(n), up to an arbitrary additive constant, by

    L_p(n)-L_p(n-1)=R'(n)/R(n) mod p.

Prescribe an arbitrary target phase w for each prime and run, and arbitrary windows (at most K, total span <=T, with T>=1,T=O(P) per prime). Count actual hits n in these windows with G(n)=a modp² for some a in A and L_p(n)=w. The count M satisfies

    M <<_(R,A) (K+1)P/log P + (PT)^(3/4) (log(2T+2))^(1/4)/log P.       (1)

In particular K=o(log P), T=o(P^(1/3)log P) imply M=o(P). Ordinary instead of square contacts obey the same bound. The aggregate form for K_total windows of sum span S<=P^{O(1)} across the primes is

    M <<_(R,A) K_total+P/log P+S/L+L³log(L+2)/log P                     (2)
      <<_(R,A) K_total+P/log P+(1+S)^(3/4),

with the first bound for any integer L>=1 (after multiplying K_total by an O_R(1) run-splitting constant) and the second with L comparable to (1+S)^(1/4).

The new algebraic ingredient is eventual simplicity at *every fixed nonzero target level* of the transfer rational function

    T_h(X)=prod_(i=1 to h) R(X+i).

This is proved next including cancellations and clustered repeated roots of the numerator.

## 2. Eventual simplicity of the transfer level markers

Invert R and the target values if necessary. Replacing the phase by its negative also preserves the setting. Thus either d=deg(num R)-deg(den R)>0, or d=0 and the leading-coefficient ratio lambda has |lambda|>1. Write R=A_0/B_0 in coprime integer polynomials, and let U_h,V_h denote the reduced integer numerator/denominator of T_h obtained by canceling the common primitive polynomial factor from prod A_0(X+i), prod B_0(X+i), with any common scalar content canceled if desired. Their leading coefficients in absolute value are at most the corresponding original products, hence exp(O_R(h)), and all their complex roots belong to the original translates alpha-i with alpha a root of A_0 or B_0. All roots have |alpha-i|<=h+O_R(1). Therefore coefficient heights are exp(O_R(h log(h+2))) by the elementary symmetric polynomial bound. The same bound holds for the fixed rational-level marker

    F_h(X)=c U_h(X)-d_1 V_h(X),   d_1/c in the fixed nonzero ratio menu A/A.

Distinct root/pole locations of T_h are uniformly separated in the complex plane, independently of h. Indeed any difference between candidate locations belongs to one of finitely many sets alpha-beta+Z; the nonzero distances from zero within each such set have a positive minimum. Choose rho>0 smaller than one quarter of this separation, and rho<=1/4. Each location has multiplicity at most a fixed constant m_0 depending only on R: each original root contributes at most once for a given translate location, even if there are integer differences between roots. Cancellation only decreases multiplicity.

For each actual zero z_0 of U_h take the circle |z-z_0|=rho. On this circle all factors R(z+i) are evaluated at distance >=rho from every original root and pole of R. Moreover z_0 is alpha-j for some fixed alpha and 1<=j<=h, so z+i ranges over a unit-spaced horizontal progression lying within O_R(1) of the real line and with its imaginary part bounded. Uniformly on the circle, the number of indices with |z+i|<=V is at most 2V+2, and only O_R(1) indices have bounded absolute value. For these bounded indices the magnitude of R(z+i) is bounded above and away from zero by compactness away from its roots/poles.

For all larger |z+i|, the expansion at infinity gives R(z+i)=lambda (z+i)^d(1+O_R(1/|z+i|)). Sorting the absolute values of z+i, the j-th smallest is at least (j-2)/2 for j>=3. Consequently

    sum of logs of the large |z+i| >= h log h-O_R(h),
    sum over large indices 1/|z+i| = O_R(log(h+2)).

In the d>0 case we get log|T_h(z)|>=d h log h-O_R(h). In the d=0 case we get log|T_h(z)|>= h log|lambda|-O_R(log(h+2)). In either case there is a uniform lower bound L_h for |T_h(z)| on every zero circle, with L_h>=exp(epsilon_R h) for all sufficiently large h.

There are no poles inside these disjoint disks because U_h,V_h were reduced and all distinct locations are uniformly separated. For any fixed level b=d_1/c !=0, Rouche applied locally to T_h and T_h-b shows exactly m roots of T_h-b, counting multiplicity, in a disk around a zero of multiplicity m. The numerator of T_h-b has degree exactly deg U_h for all sufficiently large h: if d>0 then deg U_h-deg V_h=dh>0; if d=0 then their leading coefficient ratio is lambda^h, whose absolute value eventually exceeds |b|. Thus the total counts m summed over all disks account for all roots.

For simplicity, write T_h(z)=(z-z_0)^m Q(z) in a disk about z_0. The function Q is holomorphic and nonvanishing on a neighborhood of the closed disk. On the boundary |Q|>=L_h/rho^m, so the minimum-modulus principle gives the same lower bound inside. At any root alpha of T_h-b in the disk,

    |alpha-z_0| <= rho (|b|/L_h)^(1/m),

exponentially small uniformly since m<=m_0. The logarithmic derivative decomposes as

    T_h'(alpha)/T_h(alpha)=m/(alpha-z_0)+O_R(h),

the bound on the other terms following from uniform separation and the O_R(h) total number of numerator and denominator roots counted with multiplicity. The first term has exponentially large magnitude and cannot be canceled. All these roots are therefore simple. This is eventual squarefreeness of F_h for every fixed nonzero ratio in A/A. For h where the transfer would be constant, T_h(X+1)/T_h(X)=R(X+h+1)/R(X+1) would force nonconstant rational R to have period h, impossible: a rational function with a pole would have infinitely many translates of it, and a nonconstant polynomial cannot be periodic in characteristic zero. So no level-marker is identically zero. Finitely many small h where a level-marker is a nonzero constant can be discarded by removing finitely many primes, and finitely many small h where it has repeated roots are resonant.

For nonresonant h of positive-degree F_h, the integer resultant

    D_h=Res(F_h,F_h')

is nonzero. Its logarithmic size is O_(R,A)(h² log(h+2)): both degrees are O_R(h), and the coefficient height bound above also holds for the derivative, up to a factor O_R(h); the Sylvester determinant Hadamard bound gives the assertion. This uses an ordinary resultant rather than discriminant to avoid a unit-leading-coefficient assumption when d=0 and lambda^h-b is divisible by p.

## 3. Pair valuation and count

For a pair of hits n,n+h in a common run, G(n)=a, G(n+h)=b modp² and the equal derivative phase imply

    T_h(n)=b/a modp²,
    T_h'(n)/T_h(n)=sum_(i=1 to h) R'(n+i)/R(n+i)=0 modp.

All factors' numerators/denominators are p-units along the run. Canceling integer common factors preserves unit evaluations of U_h,V_h at n, since each original product evaluates to a unit. Consequently F_h(n)=0 modp² and F_h'(n)=0 modp. The same ordinary modp statements suffice for the count.

For a fixed nonresonant marker with s distinct physical starts at p, its resultant valuation is at least s. Indeed in the Sylvester map from pairs of polynomials of the prescribed degree caps into polynomials of degree less than deg F_h+deg F_h', evaluation at the s distinct residues is a surjective Z_p-linear map by a Vandermonde minor, and the Sylvester image evaluates to pZ_p^s. The dimension bound s<=deg F_h follows from the usual root count if the reduction is not identically zero. If the reduction is identically zero, the physical s might exceed the degree, but that cannot happen here in an uncontrolled way: use instead the following direct rank fallback. A nonzero integer coefficient of F_h is divisible by p if its reduction vanishes identically; however the number of physical starts could then be as large as p, exceeding resultant valuation. To avoid that issue, note that for all h<p the transfer reduction can be constant in characteristic p only if the numerator and denominator of R split into a complete additive orbit of cancellation. Since T_h(X+1)/T_h(X)=R(X+h+1)/R(X+1), constancy forces R(X+h)=R(X) in F_p(X). Translation by nonzero h has order p. Any pole/zero orbit of a nonconstant rational function invariant under this translation has p distinct points, impossible for p larger than the fixed numerator/denominator degrees. A rational function with no finite poles is polynomial; a nonconstant polynomial of degree <p invariant under nonzero translation is likewise impossible by its leading difference coefficient. Thus T_h cannot be constant, including reduction zero or infinity (its numerator and denominator before cancellation are nonzero polynomials, hence represent a nonzero finite rational function). Product cancellation over Q and reduction give the same rational function since original integer polynomials and the canceled primitive factor have nonzero reductions, the last fact following from primitiveness. Therefore F_h modp is not identically zero for any physical h<p and sufficiently large p. It follows s<=deg F_h. If deg F_h=1 then the derivative is a constant; for s>0 its integer derivative may be divisible by p and the Sylvester map degenerates modp, but the dimension and determinant valuation argument still applies. This establishes the desired v_p(D_h)>=s uniformly.

Across all primes in the band, the number of pair starts per marker is O_(R,A)(h²log(h+2)/log P). Sum over all h<=L and fixed target ratios to get O_(R,A)(L³ log(L+2)/logP). Each of the finitely many resonant markers has only O_(R,A)(1) physical roots per prime by the preceding nonconstant-reduction argument, or by excluding a finite set of primes for the fixed marker.

Assign actual hits to disjoint assigned sets in their windows, split at the O_R(1) run boundaries, and order each. The number of adjacent pairs is at least total hits minus O_R(K+1) per prime. Their gaps telescope to <=T. At most T/L of them have h>L. Remove those and the O_(R,A)(1) resonant pairs per prime; the remaining pairs have the resultant count just proved. Optimizing L exactly as in the harmonic critical-gap note gives (1) and (2), with no p-adic distribution conjecture.

## 4. Actual rational-shift factorial reflection

Fix any nonzero rational function C(X) in Q(X). Consider physical rows n<p with C(n) a p-unit and n! = a C(n) modp² for a fixed nonzero rational a (or a finite menu). This is the normalized recurrence G(n)=n!/C(n), with step R(X)=X C(X-1)/C(X) of degree difference 1, hence within the preceding theorem. Its derivative phase is naturally

    L_p(n)=H_n-C'(n)/C(n),   H_n=sum_(i=1 to n)1/i modp.

Indeed for two valid endpoints n,n+h the exact rational transfer

    T_h(X)=prod_(i=1 to h)(X+i) C(X)/C(X+h)

has logarithmic derivative equal to L_p(n+h)-L_p(n). This direct identity even removes the need to split at intermediate singular evaluations of C, though splitting would not affect the conclusion. At endpoints with C(n),C(n+h) p-units, both displayed rational numerator/denominator products are units, so the pair proof applies.

For t=p-1-n and odd p, define a fixed rational reflected target, with parity sign,

    B(t)=(-1)^(n+1)/(a C(-1-t)).

The dependence on n in the sign is equivalently dependence on t since their parities agree. The argument -1-t is congruent to n modulo p, so C(-1-t) is a p-unit too. Wilson reflection gives

    n! t! = (-1)^(n+1) [1+p(H_n-W_p)] modp²,

where W_p=((p-1)!+1)/p modp. The first-order rational Taylor expansion, valid at p-unit denominators, gives

    C(n)=C(-1-t+p)
        =C(-1-t)+p C'(-1-t) modp².

Substitute the actual square contact n!=a C(n) modp² (where the factorial notation is an equality) to obtain

    t! = B(t) [1+p(H_n-W_p-C'(n)/C(n))] modp².                          (3)

Thus the reflected rational target B(t) is ALWAYS an ordinary contact, and is a square contact if and only if L_p(n)=W_p. Otherwise v_p(t!-B(t))=1 exactly. Applying (1) with w_p=W_p gives density-zero count of simultaneous actual original and fixed rational reciprocal-reflected square contacts in arbitrary windows of total span o(P^(1/3)log P) and K=o(logP). This includes constant shifts, polynomial shifts and arbitrary fixed rational moving shifts with unit endpoints. It is an unconditional exact phase restriction, not a claim that every square owner meets it.

Low-complexity semialgebraic area corollary: for these phase-class contacts in [X,2X]×[X,2C0X] the previously checked projection-bin argument applies with B=X^beta, 0<beta<1/3, total polynomial degree d_graph<=logX, area A_graph. Summed windows and spans obey K_total<< (d_graph² B+d_graph X)/logX and S<< (A_graph+d_graph X B)/logX. Inserting (2) bounds actual row coverage by

    << (d_graph² B+d_graph X)/logX + X/logX
       +(1+(A_graph+d_graph X B)/logX)^(3/4).

Hence d_graph=o(logX), A_graph=o(X^(4/3)logX) imply o(X) coverage of the simultaneous original/reflected-square phase class. All original arbitrary scattered single square contacts outside that phase class remain possible.
