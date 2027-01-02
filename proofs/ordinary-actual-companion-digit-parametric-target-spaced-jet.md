# Actual ordinary companion Fermat-digit tuples with moving input color
2 January 2027. New within-prime actual arithmetic application of independently checked joint spaced-jet and algebraic target Stepanov arguments. Unlike the native Wieferich case, the input color varies with the exponent; a one-parameter target line eliminates it without discarding the actual phase within the tame cycle. The across-prime distinguished ordinary squareowner phase remains unresolved.

## 1. Polynomially parametrized color targets
For fixed k distinct nonzero dilations a_i∈F_p, F_i(X)=f(a_iX), and a multiplicative coset S of order d, let the target color vector have the form Y_i=R_i(X,Z_1,...,Z_h), with each R_i a polynomial of fixed bounded degree, coefficients arbitrary in F_p, and 0<=h<k. Every x counted need only admit some Z∈F_p^h. Put s=k−h. Then the number of x∈S whose actual finite-log vector F_i(x) has this form is at most
    O_(k,deg)(min(d,max(d(p/d²)^(s/(k+s+1)), d^(1−s/(2k)))).
This is the same exponent as fixed-target Hilbert dimension h despite arbitrary bounded-complexity input-coordinate dependence.

Use the [joint spaced-jet auxiliary](joint-finite-logarithm-spaced-jet-coset-union.md) with degree cutoffs X<A,t<B,Y_i<C,W<(p−1)/d; specialization into t=X^p,Y_i=F_i(X),W=X^d nonzero for A C^k+(k+2)C^(2k)<=d, as proved in that note. For each derivative order j<J, evaluate t=X,W=a^d and Y_i=R_i(X,Z) in the polynomial-cleared auxiliary, and require the resulting polynomial in X,Z to vanish identically. The original iterates had individual Y_i degrees<C and X degree O_k(A+B+j). Substitution adds O_(k,deg)(C) to X degree and gives total Z degree O_(k,deg)(C), so the constraint count is
    O_(k,deg)(J(A+B+J+C) C^h).
Every matched point satisfies all such identities with its witnessing Z. There is no denominator issue. The specialized nonzero numerator has multiplicity >=J except at most k derivative poles whenever J<p. This is exactly the constraint and numerator bound of the independently checked algebraic-target spaced-jet theorem (codim s), with B=C and A>=const C. Its same parameter choice C≈small min((d²/p)^(1/(k+s+1)), d^(1/(2k))), A=floor(d/(2C^k)), B=C, J≈small min(√(p C^(1+s−k)), p C^(1+s−k)/A) proves the displayed estimate. If C is bounded the claimed scale is ≫d and the bound trivial. All constants are uniform in the actual polynomials.

## 2. Actual ordinary companion digits
Let p odd, q=Q_p(2) arbitrary (in particular nonzero at an ordinary prime), and D=ord_p2. Choose k>=2 distinct offsets t_i modulo D, and fix an exponent coset u=u_0+g j within one complete tame cycle, g|D, 0<=j<D/g, with d=D/g. Then x=2^u modp runs bijectively over a multiplicative coset of order d. The actual companion digits, on nonsingular positions, are
    W_i(u)=Q_p(1+2^(u+t_i)).
Use any literal integer representatives u and t_i for which exponentiation is defined (negative exponents interpreted as rational p-units if needed). Since Q_p(2^(u+t_i))=(u+t_i)q in F_p, the binomial quotient identity yields
    f(−2^t_i x)=(u+t_i)q 2^t_i x−(1+2^t_i x)W_i(u).
No assumption on the input Fermat color is made; the second term accounts for its variation.

For any prescribed tuple w_i∈F_p, all positions with W_i(u)=w_i have actual finite-log data on the parametric input-dependent line
    Y_i=2^t_i X · Z + t_i q 2^t_i X − (1+2^t_i X) w_i,
where the literal witness is Z=u q. The polynomial degrees are uniformly bounded independently of t_i, p and q. The dilations −2^t_i are distinct modulo p by the offset assumption. Apply §1 with h=1,s=k−1. Since p>=d, the first term dominates the second, yielding
    #{u in the specified tame cycle coset : W_i(u)=w_i for all i}
       <<_k d min(1,(p/d²)^((k−1)/(2k)))
apart from at most k nonsingular exceptions (they are omitted from the count). Thus for p=o(d²), the actual companion tuple distribution in any full tame exponent coset has at least ≫_k (d²/p)^((k−1)/(2k)) distinct values, also for ordinary q≠0. For q=0 the parameter is fixed rather than free; the prior sharper native exponent k/(2k+1) applies.

The statement does not assert periodicity of the literal W_i modulo the tame cycle when q!=0. It works for the specified full set of representatives, or any collection containing at most one representative per x, by the necessary parametric relation. It therefore provides a new actual local entropy restriction for ordinary companion vectors, without controlling which distinguished u is the first squareowner exponent across different primes.

## 3. Full lifted period at an ordinary prime
Assume q≠0. The literal companion vector is periodic modulo pD because the unit 2 has order pD modulo p² (the ordinary order lift). On every exponent coset u fixed modulo g|D in a complete lifted period pD, the domain has p d positions, d=D/g. Each residue x in the multiplicative coset has exactly p representatives, spaced by D. Since p∤D and q≠0, the parameters Z=u q at those representatives exhaust F_p exactly once. For a fixed nonsingular residue x, any prescribed tuple w_i forces at most one Z in the affine line relations (the first coefficient 2^t_1 x is a unit). Thus the fixed tuple bound from section 2 applies unchanged to the ENTIRE lifted period coset, not merely one choice of tame representatives:
    #{u mod pD : u fixed mod g, all W_i(u)=w_i}
      <<_k d min(1,(p/d²)^((k−1)/(2k))).
At most k residues x are singular; discard all their p representatives. When d grows the number of nonsingular positions is p(d−O(k)). Hence for d>=2k+1 the full lifted-cycle actual companion tuple entropy has at least
    >>_k p max(1,(d²/p)^((k−1)/(2k)))
distinct tuples. The corresponding frequency of any fixed tuple among nonsingular positions is O_k(p^(-1) min(1,(p/d²)^((k−1)/(2k)))). This includes the genuinely ordinary pD period rather than substituting the native tame period. No across-prime frequency conclusion is drawn.