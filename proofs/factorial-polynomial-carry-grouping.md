# An elementary carry proof of additive-constant grouping in polynomial factorial identities

22 December 2026.

**Theorem.** Let \(r\ge2\), \(w_1,\ldots,w_k\in\mathbb Z\), and let \(F_1,\ldots,F_k\) be rational polynomials taking positive integer values at every sufficiently large integer parameter \(t\). Suppose
\[
                        \prod_{i=1}^k(F_i(t)!)^{w_i}
                                   \ \in\ \mathbb Q^{\,r}
\]
for every sufficiently large integer \(t\). Partition the nonconstant polynomials into equivalence classes \(F_i-F_j\in\mathbb Q\) (difference constant). Then the sum of the weights in **each** class is divisible by \(r\).

In fact for any integer-coefficient parameterization obtained from this identity, and any sufficiently large positive integral shift, the total weight of each positive coefficient value at each positive coefficient index is divisible by \(r\). The grouping statement recovers the polynomial application of our [pointwise support theorem](factorial-short-blocks-yudin-question-8-2.md) by a separate **elementary** argument requiring only elementary cyclotomic prime infinitude and Legendre's factorial valuation formula (Dirichlet suffices as well). It does not recover the full pointwise support theorem for arbitrary integer endpoints.

Together with the explicit [six-factor cubic identity](factorial-polynomial-sharp-six-cubes.md) and its elementary derivative step, this gives an independent elementary route to sharpness of the polynomial-template minimum six. It also gives a general obstruction for positive or negative weighted polynomial factorial identities. Independently checked by AI mathematical reasoning; no priority claim or human/Lean verification is asserted. This is separate from the unresolved fixed-shift squarefreeness cases of Erdős #1102.

## 1. Rational carry identity

Precompose the original parameter by \(t=Cz+B_0\) for fixed positive integral \(C\) and sufficiently large integral \(B_0\), making all the resulting polynomials integral-coefficient. Their constants are integral since \(F_i(B_0)\) is integral, and choosing a common multiple \(C\) clears the higher coefficient denominators. Take \(B_0\) still larger, if necessary, so every coefficient through the degree of each nonconstant polynomial is positive. This is possible because each such polynomial has positive leading coefficient and its derivatives are eventually positive. Write the resulting polynomials again as \(F_i\).

Consider any rational polynomial \(Q(z)\) with positive leading coefficient, \(Q(1)\) an integer, and all coefficient denominators dividing an integer coprime to \(r\). For primes \(p\) congruent to 1 modulo a common multiple \(rD_0\) of \(r\) and all relevant denominators, and \(B=p^h\), the value \(Q(B)\) is integral because \(B\equiv1\bmod D_0\). It tends to positive infinity with \(h\), so the original factorial identity applies. Put \(G_i(z)=F_i(Q(z))\), again rational polynomials with denominators dividing some fixed integer \(D_0\) coprime to \(r\) and integral values at 1.

Fix one such polynomial \(G(z)=\sum_{j=0}^d c_j z^j\), with positive leading coefficient (or an integral nonnegative constant). Write
\[
 S_j=\sum_{v=j}^d c_v,\qquad
 \eta_j=\begin{cases}
        \{S_j\},& S_j\notin\mathbb Z,\\
        1,& S_j\in\mathbb Z\text{ and the highest nonzero coefficient below }j
                                  \text{ is negative},\\
        0,&\text{otherwise}.
       \end{cases}
\]
Here fractional parts lie in \([0,1)\), and \(\eta_0=\eta_{d+1}=0\). For all sufficiently large \(B=p^h\),
\[
 \left\lfloor G(B)/B^j\right\rfloor
                  =\sum_{v\ge j}c_v B^{v-j}-\eta_j.
\]
Indeed the high-power sum has fractional part \(\{S_j\}\) because \(B\equiv1\bmod D_0\); the lower-power contribution tends to zero, with sign given by its highest nonzero coefficient. This proves the rule, including the tie at an integer.

The \(j\)-th digit of \(G(B)\) in base \(B\) is consequently
\[
 (B-1)\eta_{j+1}+\kappa_j,\qquad
             \kappa_j=c_j-\eta_j+\eta_{j+1}\in\mathbb Z .
\]
The term \((B-1)\eta_{j+1}\) has \(h\) copies of the base-\(p\) digit \((p-1)\eta_{j+1}\), an integer because \(p\equiv1\bmod D_0\). Choose the fixed prime \(p\) large enough relative to all the coefficients and denominators. If \(0<\eta_{j+1}<1\), the bounded integer \(\kappa_j\) changes just the lowest base-\(p\) digit without crossing an endpoint. If \(\eta=0\), the digit bound forces \(\kappa_j\ge0\); if \(\eta=1\), it forces \(\kappa_j\le0\). The same digit-sum formula is valid in both boundary cases. Summing and using \(\sum_j\kappa_j=G(1)\) gives the exact base-\(p\) digit sum
\[
                 s_p(G(B))=G(1)+h(p-1)\sum_{j=1}^d\eta_j.
\]
Legendre's formula now yields
\[
 \begin{aligned}
 v_p(G(B)!)
   &=\frac{G(B)-G(1)}{p-1}-h\sum_j\eta_j\\
   &\equiv h\left(G'(1)-\sum_{j\ge1}\eta_j\right)
       =h\sum_{j\ge1}(S_j-\eta_j)\pmod r .
 \end{aligned}
\]
The reduction of rationals is legitimate because their denominators are coprime to \(r\); \((p^{hj}-1)/(p-1)\equiv hj\bmod r\). Dirichlet's theorem provides such arbitrarily large primes \(p\), and we may take arbitrarily large \(h\equiv1\bmod r\). Applying the factorial identity to the whole list proves
\[
                     \sum_i w_i\sum_{j\ge1}(S_{i,j}-\eta_{i,j})
                                    \equiv0\pmod r.          \tag{1}
\]
The integer \(S_j-\eta_j\) is the ordinary floor of \(S_j\), except at an integer tie with negative lower tail, when it is one less. This adjusted-floor identity is what will separate the coefficient values.

## 2. Isolating coefficient values by a composition

Write \(F_i(z)=\sum_k c_{i,k}z^k\) with nonnegative integer coefficients, and let \(D=\max_i\deg F_i\). Fix an integer \(M>D\), and use the rational polynomial substitution
\[
                  Q_a(z)=z^M(az+1-a),\qquad a>1,
\]
with \(a\) rational and denominator coprime to \(r\). It has \(Q_a(1)=1\), so all these substitutions are admissible. In \(F_i(Q_a)\) the powers with exponents \(k\) occupy disjoint bands of coefficient indices \(Mk,\ldots,Mk+k\).

Within the band \(k\), each tail sum at an interior cutoff \(Mk+j\) for \(1\le j\le k\) equals an integer independent of \(a\), from higher complete bands, plus
\[
                 c_{i,k} B_{k,j}(a),\qquad
 B_{k,j}(a)=\sum_{u=j}^k\binom ku a^u(1-a)^{k-u}.
\]
The other tail sums are integers independent of \(a\). Their tie adjustments in (1) do not change as \(a\) varies over \(a>1\): the nonzero coefficients in every occupied band have fixed signs there, by the displayed binomial expansion, and no coefficient inside an occupied band vanishes. For the nonconstant tail polynomials observe
\[
 B_{k,j}'(a)=k\binom{k-1}{j-1}a^{j-1}(1-a)^{k-j}.
\]
Consequently \(B_{k,j}\) has a nonzero coefficient at every degree from \(j\) through \(k\), and derivative of fixed nonzero sign on \(a>1\).

We show, descending on \(d=D,D-1,\ldots,1\), that for each positive integer \(m\)
\[
                         \sum_{i:c_{i,d}=m} w_i\equiv0\bmod r. \tag{2}
\]
Within a degree \(d\), descend from the largest positive coefficient value to the smallest. Choose a prime \(q>m\), \(q\nmid m\), and the real threshold \(a_*=(q/m)^{1/d}>1\). Its algebraic degree is exactly \(d\) by the Eisenstein polynomial \(mZ^d-q\); the prime \(q\) need not be the prime \(p\) used in the carry formula. Choose rational \(a_-<a_*<a_+\) with denominators coprime to \(r\), sufficiently close to \(a_*\) that no other relevant tail sum crosses an integer between them. This is possible because there are finitely many nonconstant tail polynomials, and rationals with such denominators are dense. Choose the two endpoints to avoid any nonconstant tail's exact integer ties.

For bands \(k<d\), no nonzero coefficient times any \(B_{k,j}(a_*)\) is rational, by degree. Thus there is no crossing there. In band \(d\), for \(j<d\), the polynomial \(B_{d,j}\) has at least one nonzero intermediate coefficient below degree \(d\), so its value at \(a_*\) cannot be rational either: otherwise subtracting that rational value would give a multiple of the minimal polynomial \(mZ^d-q\). For \(j=d\) we have \(B_{d,d}(a)=a^d\). Its tail crosses an integer exactly for the positive coefficients \(c_{i,d}\) divisible by \(m\), each contributing an upward floor jump of one. For the bands \(k>d\), the corresponding weighted contributions cancel modulo \(r\) by the induction hypothesis: for a fixed coefficient value \(c_{i,k}\), the floor jump depends only on that value and \(B_{k,j}\), not on the sum of higher complete bands (which just adds an integer). All unoccupied bands and integer tie adjustments remain unchanged.

Subtract (1) at \(a_+\) and \(a_-\). The result is
\[
                         \sum_{i:m\mid c_{i,d},\,c_{i,d}>0}
                                                w_i\equiv0\bmod r.
\]
By descent amongst the positive coefficient values, all larger multiples of \(m\) have already been handled. Removing their contributions yields (2). This proves the whole induction, including \(d=1\), where there are no lower bands or nonleading tails in band one.

## 3. Additive-constant grouping

We can apply (2) after any sufficiently large integral shift of the parameter, which again ensures positive coefficients. Choose a large integer \(x\) so that the values \(F_i'(x)\) and \(F_j'(x)\) differ whenever the derivative polynomials differ: each nonzero difference polynomial has only finitely many roots, and the list is finite. The positive coefficient of degree one in \(F_i(z+x)\) is exactly \(F_i'(x)>0\) for each nonconstant argument. Equation (2) at degree one therefore gives the stated divisibility of the weight sum for each group of identical derivative polynomials. In characteristic zero these groups are precisely the polynomials differing by an additive constant.

This elementary argument is specific to polynomial parameterizations whose identities hold at every sufficiently large integer parameter. Sparse arbitrary integer solutions need not intersect the substituted arguments \(Q(p^h)\), and no analogous grouping of arbitrary solutions is inferred.


## 4. An exact algebraic decision criterion

This also gives a complete finite criterion for the polynomial-template identity. Group the nonconstant \(F_i\)'s by additive constant as above. In each group choose one representative \(G(t)\). All offsets \(F_i(t)-G(t)\) within that group are constant integers, since the polynomials take integer values at the same sufficiently large arguments.

* First require that the sum of signed weights in each nonconstant class be divisible by \(r\).
* Remove the resulting powers of \(G(t)!\). Each remaining quotient \((G(t)+a)!/G(t)!\) is a finite product, or reciprocal product, of polynomials \(G(t)+j\) at fixed integer shifts. Multiply these rational functions with their signed weights, and multiply in the fixed constant factorial terms. Call the resulting rational function \(R(t)\in\mathbb Q(t)^\times\).
* Require that \(R(t)\) itself be an \(r\)-th power in \(\mathbb Q(t)\).

These conditions are necessary and sufficient for the original factorial ratio to be a rational \(r\)-th power for every sufficiently large integer parameter. Sufficiency is immediate by reversing the cancellation. For necessity of the final condition, factor \(R(t)\) in the rational function field. If a nonconstant irreducible factor had valuation not divisible by \(r\), choose by Schur's theorem a prime dividing some value of its numerator polynomial, outside the finitely many primes dividing its discriminant, denominators, leading coefficient, or any pairwise resultant with the other factors. There is a simple root modulo that prime. Lift to an integer residue modulo its square which is not a root at the second digit; all other factors are units. On arbitrarily large integers in that residue class, the valuation of \(R(t)\) is then the unwanted nonzero class modulo \(r\), contradiction. Thus every nonconstant irreducible exponent is divisible by \(r\). The residual rational constant must be a rational \(r\)-th power as well, by evaluating at any sufficiently large integer where the factors are nonzero.

Polynomial factorization and the rational constant check are finite, effective operations on the input coefficients, so this is a decision procedure without searching factorial values. It applies also to signed weighted factorial quotients, and constants need no grouping restriction beyond the final rational factor check.


Only the infinitude of primes \(p\equiv1\bmod m\) for a fixed \(m\ge2\) was needed in the proof, not the full Dirichlet theorem. For completeness it follows elementarily: choose a large integer \(A\) divisible by \(m\) and every prime below a desired cutoff. Any prime divisor of \(\Phi_m(A)>1\) is coprime to \(Am\) because the constant coefficient of \(\Phi_m\) is one. Reduction of the factorization of \(X^m-1\), which is squarefree modulo that prime, shows the multiplicative order of \(A\) is \(m\). Thus the prime is \(1\bmod m\) and above the cutoff. The Schur step in the algebraic criterion is also elementary. Consequently the polynomial-template grouping and decision theorem does not depend on analytic prime equidistribution or abc.

## 5. Several polynomial parameters

The statement and the algebraic decision criterion hold just as well for rational polynomials in any fixed number of variables, taking positive integer values for all sufficiently large integer tuples, with the factorial identity required on all those tuples.

For grouping, choose a strictly positive integral direction vector \(U\) such that the leading nonzero homogeneous part of each nonconstant polynomial and of each nonconstant pairwise difference is nonzero at \(U\). Such directions exist because a finite union of proper polynomial zero loci cannot contain every positive integer tuple. Restrict the multivariate identity to a line \(B+Ut\) with fixed sufficiently large integer offset tuple \(B\). Every nonconstant argument or pairwise difference stays nonconstant on this line. The one-variable grouping theorem therefore forces exactly the additive-constant classes of the original multivariate polynomials to have total signed weights divisible by \(r\).

After grouping and cancelling the base factorial powers, the residual rational function lies in \(\mathbb Q(t_1,\ldots,t_d)\), and it must itself be an \(r\)-th power there. Indeed, suppose a nonconstant irreducible factor had exponent not divisible by \(r\). Choose a variable in which it has positive degree, and view it as a polynomial over the rational function field of the other variables. It is separable in characteristic zero and is coprime to all the other irreducible factors depending on that variable. Specialize the other variables to sufficiently large integer values avoiding the finitely many nonzero leading-coefficient, discriminant, resultant, denominator and constant-factor polynomials that occur here. Then the selected polynomial remains nonconstant, squarefree and coprime to the other specialized factors. Even if it splits into several factors after specialization, each of those has the offending exponent. The one-variable Schur/lifting argument in §4 contradicts the required rational-power values along the specialized integer line. Hence every nonconstant irreducible factor has exponent divisible by \(r\); one evaluation gives the analogous statement about the constant. Sufficiency is again immediate.

Thus the exact decision procedure extends to genuinely multivariate polynomial parameterizations, even for signed factorial ratios.
