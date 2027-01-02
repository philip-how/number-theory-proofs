# Entirely elementary actual higher-depth moving cofactor power-gap by diagonal Padé approximants

2 January 2027. This extends the square-root Vieta gap in a substantially different direction: for EVERY fixed integer exponent e≥3, no exact resonance exceptions are needed, irrespective of base, shift signs, residue classes, squarefree status, or support of either actual cofactor. The proof uses elementary positive beta moments and rational separation. It is a direct joint actual higher-power-owner exclusion, not an individual squareowner theorem.

## 1. Statement

Fix e≥3, 0<δ<1, and 0≤rho<δ. Let F→∞ and take any two positive integers N_1,N_2=(1+o(1))F, with |N_1−N_2|=O(F^rho). This allows N_1=N_2. Suppose there are distinct positive integers x,y>1 giving literal actual power divisors
    N_1=A x^e,     N_2=B y^e,      min(A,B)≥F^δ.
Then for every sufficiently large F,
    |A−B|>F^η,                                                  (1)
where η=(δ−rho)/[100(2K+1)] and K=ceil(3/δ)+3 are one choice of explicit constants. The threshold can depend on the fixed comparison constants, e,δ,rho. This excludes ANY subpower-close pair of actual higher-depth cofactors at polynomial height, at moving additive distances N_1−N_2 as large as F^rho with rho<δ. No underlying smooth leading value or Diophantine finiteness theorem is required. In particular, unlike the e=2 Vieta case, there is no reciprocal-trace or perfect-power reduced-difference exceptional branch.

Equal chosen roots x=y are necessarily excluded: then A−B=(N_1−N_2)/x^e, a literal common divisor exception. If N_1=N_2 and roots distinct, the theorem asserts an actual spacing of two different e-th-power cofactors of the SAME integer.

## 2. Elementary rational diagonal approximation lemma

For fixed integer e≥3, put ν=1/e and f(z)=(1+z)^ν for real z near zero, using positive value. For every fixed integer k≥1 there is a rational function R_k(z) of numerator and denominator degrees at most k, with rational coefficients and denominator nonzero at z=0, such that
    f(z)−R_k(z)=c_k z^(2k+1)+O_(e,k)(z^(2k+2)),    c_k≠0.        (2)
In particular R_k and R_(k+1) are distinct for every sufficiently small nonzero real z. At a rational z=q/B, integer B>0, their rational value has reduced denominator ≤C_(e,k) B^k uniformly when |z|≤1/2 and near zero.

Here is a direct construction avoiding any imported Padé normality theorem. The function g(z)=(f(z)−1)/z has Taylor coefficients
    g(z)=sum_{m≥0} (−z)^m c_m',    c_m'=ν (1−ν)_m/(2)_m,
where (a)_m is the rising factorial. These coefficients are the moments of the positive measure μ on (0,1) with density proportional to t^(−ν)(1−t)^ν and total mass ν. This follows from the beta integral recurrence by integration by parts; hence g(z)=integral (1+zt)^−1 dμ(t) near zero by the convergent geometric series. All moments are rational.

Let p_k(t) be the monic orthogonal polynomial of degree k for μ, orthogonal to 1,t,...,t^(k−1). The finite moment system is positive definite (the integral of a nonzero real polynomial squared is positive), so the polynomial exists uniquely and has rational coefficients. Set q_k(z)=(−z)^k p_k(−1/z), a polynomial of degree at most k with constant term one. Writing p_k(t)=sum_(i=0)^k p_i t^i, the coefficient of (−z)^(k+ell) in q_k(z)g(z), for integer ell≥0, is
    sum_(i=0)^k p_i c_(ell+i)' = integral t^ell p_k(t) dμ(t).
For 0≤ell<k it vanishes. At ell=k it equals integral p_k(t)^2 dμ(t)>0, since t^k−p_k(t) has degree at most k−1. Let a_(k−1)(z) be the polynomial retaining coefficients of degrees 0,...,k−1 of q_k(z)g(z). Then
    q_k(z)g(z)−a_(k−1)(z)
has first nonzero term at degree 2k, exactly as established above. Define
    R_k(z)=1+z a_(k−1)(z)/q_k(z).
The numerator and denominator have the asserted degree bounds, q_k(0)=1, and multiplication by z gives (2). Comparing the different exact orders of error in (2) proves distinctness of consecutive approximants near zero. At z=q/B, clear the bounded (e,k)-dependent rational coefficient denominators and multiply by B^k; the integral denominator has modulus ≤C B^k since z stays bounded. Reduction can only decrease it. This proves every assertion of the approximation lemma.

## 3. Two approximants force a contradiction for actual distinct roots

Suppose for contradiction Q=|A−B|≤F^η with the fixed exponent in §1. Write h=N_1−N_2 (signed or zero). Since A,B≥F^δ and η<δ, A/B→1. Also Y/X:=y/x→1 from the literal identity
    (y/x)^e=A/B−h/(B x^e),
using N_1,N_2=(1+o(1))F. If Q=0 then B|h (exact equation A(x^e−y^e)=h); since |h|=O(F^rho)=o(B), h=0 and x=y, contradiction. Thus Q>0. Put ε=sgn(A−B), z=εQ/B, so z≠0 tends to zero.

The actual integer root difference implies |y^e−x^e|≫_e x^(e−1), because comparable distinct positive integers differ by at least one. By the exact row difference,
    B |y^e−x^e| ≤ Q x^e+|h|.
As |h|=o(B), it follows x≫_e B/Q. Also x≪F^(1/e), from the actual row and A≥1. Put λ=log x/log B. We have
    1−η/δ−o(1) ≤ λ ≤ 1/(eδ)+o(1).
Let σ=1−rho/δ>0 and M=σ/8. Our choice η/δ=σ/[100(2K+1)] is much smaller than M. The open interval
    (λ−1+M, (e−1)λ+σ−M)
has length (e−2)λ+1+σ−2M>2 for sufficiently large F (use e≥3 and λ≥1−η/δ−o(1)). Its lower endpoint is positive, and its upper endpoint <K. Thus it contains two consecutive positive integers k,k+1, perhaps depending on the row. The entire possible set of k is bounded in terms of δ, so all constants and local approximation neighborhoods from §2 are uniform over the finite list.

For either integer l from this pair we have
    l+1−λ>M,
    (e−1)λ+σ−l>M.
Since B≥F^δ, |z|≤B^(−1+η/δ). The Padé error (2) therefore obeys
    |R_l(z)−f(z)| << B^(−(2l+1)+(2l+1)η/δ)
                       = o(1/(x B^l))
because l+1−λ>M and (2l+1)η/δ ≤(2K+1)η/δ=σ/100<M/2. The true actual root ratio differs from f by at most
    |y/x−f(z)| << |h|/(B x^e)
               << B^(rho/δ−1−e λ)
                = o(1/(x B^l)),
using (e−1)λ+σ−l>M and the bounded comparison constants; both positive e-th root arguments tend to one, allowing a uniformly bounded derivative. Thus
    |y/x−R_l(z)| = o(1/(x B^l)).
But y/x is rational with denominator before reduction x, and R_l(z) is rational of reduced denominator at most C B^l. If unequal their difference has magnitude at least 1/(C x B^l), by the nonzero integer cross numerator. Hence y/x=R_l(z) for both l=k,k+1. This contradicts the exact nonzero difference of these consecutive approximants for sufficiently small nonzero z. The theorem (1) follows. All constants can be made effective by the finite linear systems and Taylor bounds in §2, if effective initial comparison constants N_i∼F and |h|=O(F^rho) are given.

## 4. Actual moving fixed-shift powerowners with original cofactors modulo the power of the distance

Fix integer b≥2, integer c≠0 and fixed e≥3. For exponent distance r≥1 write
    b^n+c=A x^e,       b^(n+r)+c=B y^e,
where x,y>1 are actual integer roots and the true cofactors satisfy min(A,B)≥F^δ, F=b^(n+r). Write b^r=f w^e with f its e-free part (from prime exponents modulo e). This f belongs to a finite set indexed by r modulo e, independent of the size of r. Normalize:
    F+b^r c=(f A)(w x)^e,     F+c=B y^e.
If r/(n+r)≤rho<δ, the two rows are (1+o(1))F and differ by h=c(b^r−1)=O(F^rho). Unless the chosen normalized roots w x and y coincide, (1) therefore gives
    |f A−B|>F^η.                                              (3)
If b even and c odd, original x,y are odd; w even for r≥e, so the off-diagonal condition then holds AUTOMATICALLY. For odd b or small r explicitly retain the common-root case (when equal, the common e-th power divides the literal row difference). In particular at e=3 and b=2, (3) compares 2^(r mod 3) A to B, not an exponentially reweighted cofactor, uniformly throughout the whole moving relative-distance window ρ<δ. No conditions on v_2(p±1), native type, ordinary lift or shifts' common prime support are needed.

Similarly for actual normalized roots X=w x,Y=y, P=min(X,Y), in any sector of (3) one has
    Q=|f A−B|
      ≤ F |X^e−Y^e|/(X^e Y^e) + |c|(b^r+1)/P^e.
If P≥F^γ, γ>rho/e, the final term is o(F^η). With X,Y comparable within factor 2, first term is O_e(F|X−Y|/P^(e+1)); otherwise |X−Y|≥P and P^e≪F^(1−δ) makes the resulting lower bound automatic. Thus
    |y−w x| >> F^(η−1) P^(e+1).
In particular for P≥F^(1/(e+1)+ε) and γ>rho/e the actual scaled root gap is exponentially large F^(η+(e+1)ε). This is a literal joint exclusion on actual high prime-power roots and cofactors, not a generic individual owner count.

**Scope.** The theorem allows arbitrary polynomial-size actual cofactors and arbitrary moving differences with exponent strictly smaller than their lower height exponent. For e=2 the same Padé separation argument cannot force two rational approximants uniformly because the margin interval may have length less than two; the separate square-root Vieta theorem and its exact resonance classification remain necessary. Neither result implies arbitrary singleton exclusion or fixed-shift squarefree infinitude.


## 5. Uniform over arbitrary growing depths

The exponent and threshold in (1) can in fact be taken uniformly over ALL integers e≥3, not just each fixed e. Suppose Q≤F^η in a counterexample, where e is now permitted to vary with F. The exact argument for Q=0 still applies, so Q>0. For distinct integer roots x,y>1, one has |y^e−x^e|≥x^(e−1) for every e≥1: when y>x use the binomial expansion, and when y<x use (1−1/x)^e≤1−1/x. In the exact row-difference bound
    B x^(e−1)≤Q x^e+|h|
the last term is o(B), uniformly because rho<δ. Consequently x≥B/(2Q)≥F^(δ−η)/2 for sufficiently large F. But x^e=N_1/A≤F^(1−δ+o(1)). It follows that
    e≤(1−δ+o(1))/(δ−η−o(1)).
This bounds e in a fixed finite menu depending only on δ and eta. Apply §§2–3 uniformly across that menu, proving the stronger statement. In particular, any pair of actual roots at different depths e_1,e_2 with gcd(e_1,e_2)≥3 can be compared by replacing the roots with the corresponding integer powers and using their common depth, as long as the resulting roots are distinct. All other hypotheses, including the common-root exception, remain essential. No new analytic or finiteness input is needed.
