# Projective power-image larger sieve for actual shifted-factorial cofactors

*AI-assisted unconditional density result for explicit bounded-degree rational-function representations. It does not assert that a general cofactor of an isolated square owner has any such representation.*

## Theorem

Fix c>=1, s in {-1,1}, C>=1, degree bounds d>=1 and J>=1, a coefficient-height cap A>0, and 0<=eta<1/3. On each dyadic interval X<=n<=2X consider a menu of at most O(X^eta) pairs of nonzero integer polynomials f(U,T),g(U,T). Their separate degrees are bounded uniformly, their T-degrees are at most d, and all coefficients have absolute values at most X^A. The pair may change with X, but the menu is fixed across this dyad.

Set

    D=max(deg_T f,deg_T g),
    P(U,T)=U^2 f(U,T)-s g(U,T).

Assume for each menu pair:

- P is nonzero, deg_U P<=J, and D>=1.
- Homogenize P to degree D in T, so P_h(U,Z,W)=W^D P(U,Z/W). As a list of homogeneous polynomials in (Z,W), the coefficients of U^j in P_h have **no common projective zero over an algebraic closure of Q**.

Consider genuine exterior square owners

    F=n!/c,    Q=(F+s)/p^2,    p prime, n<p<=n^C,   p^2|(F+s),

and representations

    Q=f(p,V^r)/g(p,V^r),                                 (1)

with V a nonzero rational different from ±1, r>=1 an integer, g(p,V^r)!=0, and the specialized rational function f(p,T)/g(p,T) nonconstant.

Let K be a positive integer satisfying

    K > JC/(1/3-eta).                                     (2)

Uniformly in all such menus, the set of rows admitting (1) with tau(r)>=K has size

    O(X^(2/3+eta+beta+o(1)))=o(X)

for any fixed beta satisfying JC/K<beta<1/3-eta. Here tau(r) counts positive divisors. In particular, for a single fixed coprime pair f(T),g(T) independent of p, J=2, eta=0, and the threshold is tau(r)>6C. Thus on a density-one set of physical rows every actual owner of polynomial height avoids the displayed representations with that many exponent divisors.

There is also a version with a **fixed divisor** R of r, tau(R)>=K, requiring no upper bound whatsoever on r: the same row bound holds uniformly for all representations whose exponent is a multiple of R. In that version, the nonconstant-specialization hypothesis is unnecessary provided the identity and other hypotheses hold, and the power-image argument applies even to V=0 or ±1 because the projective set includes those values (V=0 can be written with numerator zero). In the variable-exponent version these degenerate bases are excluded so the effective exponent cap can be used. In both versions the no-common-projective-zero hypothesis is essential for the stated proof.

## 1. Uniform exceptional-prime deletion

Write

    P_h(U,Z,W)=sum_{j=0}^J U^j A_j(Z,W),

where each A_j is a homogeneous integer polynomial of degree D, possibly zero. Their common zero condition means that both lists A_j(T,1) and A_j(1,T) have gcd 1 in Q[T]. For each chart there is therefore an integral polynomial combination of the list equal to a nonzero integer Delta_i. Moreover, log|Delta_i|=O(log X), uniformly in the menu.

Here is one way to check the size assertion without a quantitative algebraic geometry theorem. Apply the Euclidean algorithm successively to the nonzero polynomials in the list; since the number and degrees are bounded, it expresses the gcd 1 as a rational polynomial combination with degrees bounded solely by d,J (allow a fixed sufficiently generous degree bound). The coefficient equations of that identity form a consistent rational linear system of bounded dimensions, with integer entries of magnitude O(X^A) and right-hand side the constant coefficient vector for 1. Select independent columns spanning the right-hand side and an invertible square minor of those columns, and use Cramer's rule to solve on those columns, setting other unknowns to zero. The denominators divide that nonzero integer minor, whose absolute value is at most X^{O_{d,J,A}(1)} by the determinant bound. Multiplying the solution by the minor gives the required integral combination. This applies separately on each affine chart. Put Delta=Delta_1 Delta_2; then log|Delta|=O(log X).

For every prime ell not dividing Delta, the reductions of A_j have no common projective zero even over an algebraic closure of F_ell, as at least one chart of any projective pair satisfies the corresponding combination with unit constant. In particular for each projective z in P^1(F_ell), the polynomial P_h(U,z) is nonzero of U-degree at most J. This handles the bivariate coefficient functions and all possible projective values, including infinity. When f,g are coprime in Q[T] and independent of p, the no-common-projective-zero hypothesis for U^2 f_h-sg_h holds automatically: coprimality excludes common finite roots, and at least one has full degree D, excluding a common root at infinity.

## 2. Small power images bound candidate residue classes

For any actual pair n,p and rational V=a/b in lowest terms, b>0, the cofactor identity in (1) gives the integral homogeneous identity

    P_h(p,a^r,b^r)=F g_h(p,a^r,b^r),                    (3)

where g is homogenized to degree D. For each prime ell<=X^beta, one has ell|F for all sufficiently large X, uniformly on n in [X,2X]; c fixed is harmless by Legendre's formula. The projective point [a^r:b^r] modulo ell is well-defined by coprimality. Its possible values form the image of the rth-power map on P^1(F_ell), which consists of 0, infinity, and the subgroup of rth powers of F_ell^*, of size (ell-1)/gcd(r,ell-1).

Thus at every nonexceptional ell in that bank, p must lie in a set of at most

    nu_ell <= J( (ell-1)/gcd(r,ell-1) + 2 )               (4)

residue classes, purely by the root bound in U after fixing one of these projective values. The allowed set depends on the menu pair and exponent r, not on n, p, or V. If a fixed R divides r, replace the rth-power image by the containing Rth-power image and use (4) with R; the allowed set then depends only on the fixed R and the menu pair, not the potentially unbounded exponent r.

This step uses (3) on actual square-owner rows. It is not a heuristic random-cofactor restriction.

## 3. A uniform reciprocal-class estimate

First use the variable r version. The [endpoint-free rational-function logarithmic theorem](factorial-cofactor-rational-function-endpoint-removal.md) applies to the specialized polynomials f(p,T),g(p,T) and the actual square divisor p^2. Their integer coefficients have polynomial height in X because all U-degrees and p<= (2X)^C are bounded in this manner. Therefore H=O(log X) in that theorem, and r <= (log X)^M for some fixed M, uniformly in n, pair, p and V (enlarge M to absorb constants). No endpoint restrictions are necessary, and the nonconstant and V hypotheses here are exactly the ones needed there.

Let L=exp(sqrt(log X)) and Y=X^beta, and restrict the sieve to primes L<ell<=Y outside Delta. This discards only a subpolynomial initial segment. Put w=r in the variable version or w=R in the fixed-divisor version; in either case w<=(log X)^M' for some fixed M'. From (4) we have, uniformly on this restricted prime bank,

    log ell/nu_ell >= (1-o(1))/J * gcd(w,ell-1) * log ell/ell,

because the relative correction from the extra two classes is O(w/ell)=o(1). If there is any prime with no allowed class, no candidate prime survives and there is nothing to prove.

The identity gcd(w,ell-1)=sum_{k|w, k|(ell-1)} phi(k) gives the average. Uniformly for any k|w, Siegel–Walfisz applies throughout L<=t<=Y: k<=(log X)^M' <= (log t)^(2M'), and its standard prime-counting form is

    pi(t;k,1)=Li(t)/phi(k)+O_{M'}(t exp(-c_{M'} sqrt(log t))).

Partial summation with weight log t/t gives

    sum_{L<ell<=Y prime, ell=1 mod k} log ell/ell
          = (log Y-log L)/phi(k) + o(1)/(phi(k)),       (5)

uniformly for k<=(log X)^M'. For an explicit check of the error: the upper and lower boundary errors and the integral error are O_{M'}((log Y)^2 exp(-c_{M'}(log X)^{1/4})), after using the minimum L in the exponential and integrating dt/t over the interval. Multiplying by phi(k)<=polylog X still makes this o(1). Formula (5) then follows, with the integral of the Li main term equal to (log Y-log L)/phi(k).

It suffices to select any K distinct divisors of w, rather than sum the full (possibly growing) divisor count. On tau(w)>=K, all their contributions are nonnegative and each contributes log Y-log L+o(1) after multiplication by phi(k). Thus the full gcd-weighted sum is at least K beta log X-o(log X), uniformly. Removing exceptional primes dividing Delta costs at most

    sum_{ell|Delta, ell>L} w log ell/ell
        <= w log|Delta|/L = o(1)

since log|Delta|=O(log X). Accordingly

    A_sieve := sum_{L<ell<=Y prime, ell not dividing Delta}
                    log ell/nu_ell
           >= (K beta/J-o(1)) log X.                   (6)

For fixed R the argument can also use the ordinary prime number theorem in the finitely many progressions instead of Siegel–Walfisz; neither the exponent cap nor its specialization hypotheses are needed.

## 4. Larger sieve in the exterior prime variable

For a fixed menu pair and a fixed w, let S be the set of candidate integers p between 1 and P_max=(2X)^C obeying every residue condition of Section 2 in the restricted prime bank; bounding this superset bounds the candidate primes. Write M_0=|S|. If M_0<=1 the required bound is immediate. For each sieve prime ell, by Cauchy–Schwarz, at least M_0^2/nu_ell-M_0 ordered pairs of distinct elements of S are congruent modulo ell. For a distinct pair p,p', the sum of log ell over sieve primes dividing p-p' is at most log|p-p'|<=log P_max. Interchanging the sums gives

    M_0^2 A_sieve - M_0 B_sieve
        <= M_0(M_0-1) log P_max,
    B_sieve = sum_{ell in bank} log ell <= O(Y).

Hence

    M_0 (A_sieve-log P_max) <= B_sieve-log P_max <= O(Y).

Because K beta/J>C by hypothesis, (6) makes the left-hand factor at least a positive fixed multiple of log X for all sufficiently large X. Thus

    M_0 << Y/log X = X^beta/log X.                      (7)

This is the elementary product-of-differences proof of the larger sieve, included here so no distribution hypothesis for the exterior primes is required. In the variable version sum (7) over at most polylogarithmically many exponents r and the O(X^eta) menu pairs. In the fixed-divisor version only the O(X^eta) choices of pair are necessary, since all eligible r share the same residue tests. The total number of exterior candidate primes is O(X^(eta+beta+o(1))).

## 5. Transfer to genuine physical rows

For completeness the standard factorial-residue fibre bound here can be seen directly. Fix one candidate prime p and count rows n in [X,2X] with n<p, n! congruent to -s c modulo p; all actual square-depth rows at p satisfy this ordinary congruence. For large X the target is a unit and no factorial in the range of hits has p as a factor.

If there are M>=2 hits, at least (M-1)/2 consecutive gaps h are at most 2X/(M-1). At each gap start n, the product (n+1)...(n+h) is 1 modulo p, because the endpoint factorials agree with the same nonzero residue. For a fixed h the monic polynomial (T+1)...(T+h)-1 of degree h over F_p has at most h roots, and the physical starts are distinct modulo p since n<p. Summing over h<=2X/(M-1) gives M<<X^(2/3). This is the familiar argument of Garaev, Luca and Shparlinski (Theorem 12 of [“Character sums and congruences with n!”](https://arxiv.org/abs/math/0403422), *Trans. Amer. Math. Soc.* 356 (2004), 5089–5102); the complete elementary transfer is given here.

Multiplying the prime candidate count by O(X^(2/3)) proves the claimed row bound O(X^(2/3+eta+beta+o(1)))=o(X), since beta<1/3-eta. Summing dyads yields density zero. The strict inequality in (2) provides the needed choice of beta with both margins; no claim of equality at the threshold is made.

The uniform analytic input in the variable-exponent version is the classical Siegel–Walfisz theorem (Montgomery–Vaughan, *Multiplicative Number Theory I: Classical Theory*, Theorem/Corollary 11.21; see Vaughan's [chapter notes](https://personal.science.psu.edu/rcv4/568s20/568chapter11.pdf)). Its constants need not be effective. The fixed-divisor version requires only fixed-modulus prime number theorems, larger-sieve spacing, and genuine factorial contact fibres.

## Scope

This is an unconditional exclusion on density-one actual rows for bounded rational-function shapes with sufficiently many divisors of the exponent. It can apply even to fixed moderately composite exponents, not just the high-exponent region excluded by logarithmic forms. For instance, with fixed coprime f(T),g(T) and C=2, the bound excludes exponents with at least 13 positive divisors on density-one rows for **every** actual square owner n<p<=n^2. In particular every exponent divisible by 360 (which has 24 divisors) is excluded, with no height cap on V.

The requirement of a fixed menu, or bivariate dependence in the permitted bounded-degree family, matters: one cannot interchange the p-dependent coefficient choices arbitrarily between residue classes. Nor must a generic actual cofactor be representable by one of these functions of a rational power, or by an exponent with many divisors. This does not settle fixed-shift squarefree infinitude.


## 6. Halving the residue-image constant via a character sum

There is a sharper version for the important subclass in which the menu pairs f(T),g(T) are independent of the exterior prime variable U and coprime in Q[T]. Assume in addition that f(T)g(T) has a nonzero geometric root of odd multiplicity, equivalently g/f has an odd-order zero or pole away from T=0,infinity. This condition may hold uniformly for a moving menu of polynomial coefficient height as above; no fixed choice of the root or factor across menu pairs is needed.

Then in the preceding theorem replace J=2 by **1 in the numerical threshold**:

    K > C/(1/3-eta),      C/K < beta < 1/3-eta.          (8)

For a single such fixed rational function, density-one exclusion therefore holds for tau(r)>3C, as well as for all r divisible by a fixed R with tau(R)>3C.

### Preserving the odd nonzero root modulo good primes

The previous exceptional-prime set may be enlarged by an integer of logarithmic height O(log X). To see this, factor the polynomial f g over Q into its distinct primitive integer irreducible factors, with integral multiplicities and a content factor. All these factors have coefficients of polynomial height, uniformly in bounded degree: this follows, for example, from the multiplicativity of Mahler measure, each nonzero integer factor having measure at least one, and the standard elementary coefficient bound for a fixed-degree polynomial in terms of its Mahler measure. Remove primes dividing the nonzero integer content, leading coefficients, discriminants of the distinct factors, pairwise resultants, and constant coefficients of factors other than the possible factor T itself. Since their number and degrees are bounded, their total logarithmic size is O(log X) by the resultant determinant. At any remaining prime ell, the reductions are separable individually and disjoint, and every originally nonzero factor's roots remain nonzero. An originally odd-multiplicity nonzero factor therefore retains at least one geometric nonzero root of odd multiplicity in fg mod ell. As before deleting these exceptional primes above L=exp(sqrt(log X)) has negligible cost in the weighted sieve.

### The square equation on a power subgroup

Use w=r in the variable-exponent version and w=R in the fixed-divisor version. For a good odd prime ell in the sieve bank let h=gcd(w,ell-1) and H_ell be the subgroup of wth powers of F_ell^*, of cardinality (ell-1)/h. Write chi for the quadratic character modulo ell, extended by zero at zero.

For t in H_ell with f(t)g(t)!=0, the number of p residues satisfying p^2 f(t)=s g(t) is 1+chi(s f(t)g(t)). Roots of f or g account for at most O_d(1) additional pairs with a solution (coprimality modulo ell is preserved, and g(t)=0 with f(t)!=0 has the single solution p=0). The two projective endpoints add at most four classes, again using the no-common-projective-zero property. Thus the total number of allowed p classes is at most

    |H_ell| + sum_{t in H_ell} chi(s f(t)g(t)) + O_d(1). (9)

We bound the sum by O_d(sqrt(ell)). The indicator of H_ell on F_ell^* is the average of the h multiplicative characters psi with psi^h=1. Choose a primitive character omega of F_ell^*, so psi=omega^u for some 0<=u<ell-1 and chi=omega^((ell-1)/2). The mixed character sum over nonzero t becomes a sum of omega on the polynomial

    T^u (s f(T)g(T))^((ell-1)/2).

At the retained nonzero odd-multiplicity geometric root, its multiplicity is congruent to (ell-1)/2 modulo ell-1, hence the polynomial is not an (ell-1)st power up to a scalar. It has at most 2d+1 distinct roots over the algebraic closure, independently of u and ell. The classical Weil bound for a character of order m on a polynomial not a scalar times an mth power bounds the complete sum by (N-1)sqrt(ell) with N distinct geometric roots; see, for example, Lidl–Niederreiter, *Finite Fields*, Theorem 5.41, or the application to mixed characters in [the character-sum section of this paper](https://pure.mpg.de/rest/items/item_3120450_1/component/file_3120452/content), which has the same distinct-root form of the bound (rather than a bound on total polynomial degree). Restricting to nonzero t changes the sum by at most one. Averaging over the h characters therefore preserves the O_d(sqrt(ell)) bound, with no dependence on h.

Substituting this into (9), we improve (4) to

    nu_ell <= (ell-1)/gcd(w,ell-1)+O_d(sqrt(ell)).

On the restricted bank ell>L and w polylogarithmic (or fixed R), the relative error is O_d(w/sqrt(ell))=o(1) uniformly. Hence

    log ell/nu_ell >= (1-o(1)) gcd(w,ell-1) log ell/ell,

and Section 3 gives A_sieve >= (K beta-o(1))log X. The rest of the larger sieve and actual physical row transfer is identical, now with the condition K beta>C yielding (8). This proof demonstrates why the additional odd geometric root hypothesis is important: if the rational ratio is a square up to a monomial and scalar, the mixed character sums can be of main-term size on some power subgroups, and the unrestricted J=2 bound rather than (8) is the valid general assertion.

A minor extension handles the monomial parity special case directly. If s g/f=lambda T R(T)^2 over Q(T), with lambda a nonzero rational and R nonzero rational function, and w is odd, then gcd(w,ell-1) is odd. Thus H_ell contains equally many squares and nonsquares at each good odd prime ell, since the restriction of the quadratic character is nonprincipal (the subgroup has even order). The squareclass identity is equivalently sfg=lambda T (f R)^2. It reduces at good primes outside the same content, leading, constant, discriminant and resultant bank (the square part can be written using the reduced primitive factors, and lambda's squareclass is determined by their contents). Away from the O_d(1) zeros/poles of the reduced square part, the summand chi(sfg) equals chi(lambda t), giving the same O_d(1) sum over H_ell and hence the improved threshold (8) for these odd exponents. For even w no such balance is automatic. All scope and menu restrictions of the theorem still apply.


## 7. Geometrically generic bivariate Kummer refinement

Use the theorem above, including all its menu, polynomial-height, specialization and actual-row hypotheses. Its numerical threshold can be improved from K>JC/(1/3-eta) to **K>C/(1/3-eta)** for general bivariate pairs (not merely the independent-of-p case) under these additional geometric hypotheses on P(U,T)=U^2 f-sg:

1. P is absolutely irreducible over Q, depends on both U,T, and has its stated bounded total degree.
2. At least one of the polynomials P(U,0) and the degree-D leading coefficient in T (where D=max(deg_T f,deg_T g) as in the base theorem) has a simple geometric root in U (so it is nonzero and nonconstant).

The earlier no-common-projective-zero condition is retained. In particular the degree-D coefficient of P in T is nonzero, even if one uses the first alternative in 2. These hypotheses mean that T has a simple zero or simple pole on the normalized geometric curve, in a form that is easy to preserve uniformly in characteristic.

## Uniform good reduction

For bounded total degree, Noether's irreducibility forms are finitely many integer polynomials in the coefficient vector of P, with degrees and integer coefficients depending only on that total degree and number of variables. They vanish simultaneously exactly when the polynomial becomes geometrically reducible or drops in degree. A primary source is E. Kaltofen, [“Effective Noether irreducibility forms and applications”](https://kaltofen.math.ncsu.edu/bibliography/95/Ka95_jcss.pdf), *J. Comput. System Sci.* 50 (1995), 274–295, Theorem 7 (PDF page 25; introduction PDF page 2 explicitly identifies the characteristic-independent forms). For a geometrically irreducible polynomial of actual total degree d_0, choose a form nonzero on its coefficients; this integer value is of logarithmic size O(log X) because d_0 and the coefficient-height exponent are bounded. Outside its prime support the polynomial's reduction is absolutely irreducible of the same degree. If total degree varies, choose forms for the actual degree, which belongs to a fixed finite set. For degree one, reduction is ensured by retaining any nonzero leading linear coefficient; no Noether form needed. Also retain the actual degree in T by excluding primes dividing one nonzero coefficient of its leading-in-T polynomial.

For the simple-root condition, choose one primitive irreducible integer factor of multiplicity exactly one in the nonzero polynomial P(U,0) (or the leading-in-T polynomial in the second alternative). It has bounded degree and polynomial coefficient height by the elementary Mahler measure bound for fixed-degree factors, as in the published Weil addendum. Exclude primes dividing the content, leading coefficients, discriminant of the chosen factor, and resultants with the other distinct factors. The total logarithmic size of these exceptional integers is O(log X). For each remaining prime the chosen factor reduces to a nonconstant separable polynomial with no root in common with the others, so there exists a simple root over the algebraic closure of F_ell. In the first alternative, at a point (u_0,0) with simple root u_0 the U-derivative of the reduced P is nonzero, hence the plane curve is smooth there and T is a local parameter. In the second alternative use P^*(U,W)=W^D P(U,1/W). This remains geometrically irreducible after reduction (inversion identifies the domain localized at W, and W is not a factor because the degree-D coefficient is retained); at (u_0,0) the U-derivative is nonzero and W=1/T is a local parameter. Thus T or 1/T has valuation exactly one in the function field of the reduced geometric curve.

Combine these exceptional-prime integers with the earlier homogeneous-coefficient Bézout certificate. The resulting total bad support weight is O(log X) uniformly in the moving menu; deletion for primes ell>L=exp(sqrt(log X)) costs o(1) in the weighted sieve exactly as before.

## Kummer pullback is absolutely irreducible

At a good prime ell, let k=algebraic closure of F_ell, A=k[U,T]/(Pbar), and K_0=Frac(A), a function field of one variable. Let h=gcd(w,ell-1) where w=r or fixed divisor R as in the base theorem. In the first simple-root alternative, T has valuation one in a discrete valuation ring of K_0. Then Y^h-T is Eisenstein there, hence irreducible over K_0 (for h=1 this is immediate). In the second alternative, the reciprocal polynomial Y'^h-1/T is Eisenstein at the simple pole. Since reciprocation preserves irreducibility and T is nonzero in K_0, the original polynomial is irreducible as well. Thus A[Y]/(Y^h-T) embeds into the field K_0[Y]/(Y^h-T) because the polynomial is monic, and is a domain. It identifies exactly with k[U,Y]/(Pbar(U,Y^h)). This proves that Pbar(U,Y^h) is absolutely irreducible. The key is not merely that the generic P is irreducible: the simple-zero or pole condition forces the Kummer extension to have full degree h.

## Improved point-count residue bound

Write H_ell for the subgroup of wth powers in F_ell^*, equivalently hth powers, of index h. Every t in H_ell has exactly h preimages y in F_ell^* under y↦y^h. The absolutely irreducible affine plane curve Pbar(U,Y^h)=0 has total degree at most J+d h. Its projective closure is geometrically irreducible. The ordinary arithmetic genus formula for a plane curve and the singular-curve Weil bound of Aubry–Perret give

    #projective points <= ell+1+2 pi_ar sqrt(ell),
    pi_ar=(D'-1)(D'-2)/2,  D'<=J+dh.

A primary reference is Y. Aubry and M. Perret, [“Coverings of singular curves over finite fields”](https://www.i2m.univ-amu.fr/perso/yves.aubry/ManuscriptaMathematica1995.pdf), opening paragraph p. 2, recalling their proved extension of Weil from geometric to arithmetic genus; see also “A Weil theorem for singular curves,” Arithmetic, Geometry and Coding Theory (Luminy 1993), 1996, Cor. 2.4. Consequently the number of affine pairs (u,t) with t in H_ell on Pbar(U,t)=0 is bounded by

    #points on Pbar(U,Y^h)=0 with y!=0 / h
        <= (ell+1+O((J+dh)^2 sqrt(ell)))/h.

Each allowed residue u is counted by at least one such pair unless it arises at the projective endpoints t=0 or infinity. The base no-common-projective-zero property bounds those contributions by 2J. Therefore

    nu_ell <= ell/h + O((J+dh)^2 sqrt(ell)/h + J + 1).

The relative correction is O((J+dh)^2/sqrt(ell)+Jh/ell), uniformly o(1) since in the variable-exponent version h<=w<=polylog X by the earlier endpoint-free cap, and in the fixed-divisor version h<=R is fixed. We have thus replaced the base bound J ell/h by (1+o(1))ell/h for the bivariate generic family.

The rest of the published sieve is verbatim: reciprocal-class sum >=(K beta-o(1))log X via gcd divisor identity and SW (fixed AP theorem for fixed R), larger sieve in p for K beta>C, candidate p≪X^beta/log X per pair and exponent, and actual factorial residue row fibre O(X^(2/3)). With O(X^eta) menu pairs and at most polylog exponents, rows O(X^(2/3+eta+beta+o(1)))=o(X) for C/K<beta<1/3-eta. This gives the advertised sharpened threshold for generic bivariate families, independently of their U-degree J. No general cofactor has been shown to obey the representation or the two geometric conditions, so this remains a partial structured-owner restriction.

