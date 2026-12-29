# Pure integer 45/7 square-owner radix depth and factorial corollary

AI-assisted unconditional partial result, 29 December 2026. This removes the exponential-base assumption from the [positive-shift 45/7 theorem](shifted-power-pointwise-owner-depth-positive-shifts.md) when the actual numerator has an integer sixth radix-power divisor. It therefore applies also to factorial shifts. There is no fixed-shift squarefree-infinitude claim.

**Theorem.** Fix a positive integer C and 0<η<3/7. For all sufficiently large integers X and every positive integer M with X⁶|M, and every integer k≥1,

    (1+kX)² | M+C  implies  M>X^(6+η).

There is no primality assumption on 1+kX, nor any smoothness or size assumption on its cofactor.

## Proof

Suppose X→∞, M≤X^(6+η), and D²|M+C for D=1+kX. Normalize Q=(M+C)/(C D²)>0, N=M/C+1=D²Q, P=M/(C X⁶) and B=3P. Since X⁶ divides M, P,B have fixed denominators dividing C and P=O_C(X^η). For every 1≤l≤6, the inverse residue is

    Q−Σ_{i=0}^{l−1}(−1)^i(i+1)k^iX^i ∈ (X^l/C)Z,

by reducing the integer equality D²(CQ)=M+C modulo X^l. This is exactly the normalized inverse-residue hypothesis in the positive-shift theorem.

There are only three places in the main proof of that theorem (its §§3–4, not the preliminary sixth bound) where the specific exponential numerator b^n was used beyond inverse residues, bounded denominator of P, positivity of Q, and the size bound N=O_C(X^(6+η)). We verify each place here; all the remaining exact carry equations are polynomial identities in X,k,Q,P and depend only on the listed hypotheses.

**1. Q≠1.** If Q=1 then M=CkX(kX+2), so X⁵ divides Ck(kX+2). All odd primes of X are coprime to kX+2; if v_2(X)≥2 its 2-adic valuation is exactly 1, while if v_2(X)=1 the common 2-part with X⁵ is at most 32. Thus gcd(X⁵,kX+2)≤32. It follows from X⁵|Ck(kX+2) that Ck≥X⁵/32. But D²≤M+C≤X^(6+η)+C gives k=O(X^(2+η/2)), impossible for large X. Hence indeed Q≠1. Since Q>0, Q−1∈(X/C)Z and X>C, we have Q≥1+X/C.

**2. Tiny cube-residue branch.** In §3a of the positive-shift proof, for k<X/(4C), 3k²<X/(2C) and 4k³<X/(2C), the least positive inverse residue gives Q>X⁴/(2C) and k²=O_C(X^η). As X⁶|M, write A=M/X⁶∈Z_{>0}. Since (kX)^6=(D−1)^6≡1−6D modulo D², the actual square divisibility gives

    D² | A(1−6D)+Ck^6.

Here the signed integer is o(D²): A=O(X^η), A/D=O(X^(η−1)/k), and k⁶/D²≤k⁴/X²=O(X^(2η−2)). Thus it vanishes, forcing Ck^6=A(6kX+5). The positive integer 6kX+5 divides Ck^6, so each of its prime factors ℓ≠5 is a prime of C not dividing k (any ℓ≠5 dividing k cannot divide 6kX+5), with valuation at most v_ℓ(C). If v_5(k)≥2 then v_5(6kX+5)=1, while otherwise its valuation is at most v_5(C)+6 by the divisibility. Therefore 6kX+5 is bounded in terms of C, contradiction.

**3. Nonzero first carry a.** In §3b of the positive-shift proof write Q=1−2kX+tX² and 3k²=aX+t. There we require a≠0. If a=0, the exact product expansion gives M=C k³X³(4+3kX). Since X⁶|M, X³ divides C k³ (4+3kX). No odd prime of X divides 4+3kX. If v_2(X)≥3 then v_2(4+3kX)=2; if v_2(X)≤2 the common 2-part with X³ is at most 2⁶=64. Thus gcd(X³,4+3kX)≤64, and C k³≥X³/64. Consequently k≫_C X, contradicting the stipulated small-index range k<X^(1−δ) for fixed δ>0.

Now apply the main carry proof of the positive-shift theorem, §§3–4, with its substitutions b^n/C→M/C and b^j/C→P=M/(C X⁶). For completeness, the logic of the remaining branches is:

- If k<X^(1−δ), the inverse residue modulo X²/C gives Q>X²/(2C). In the other small-cube branch k≳_C X^(1/3), the exact residues yield positive fixed-lattice A1=(4k³+w)/X and J=(4A1+5kw)/X, with the product identity (4kJ−20P)X=kA1−5J. The bound J≥1/C forces k=O(X^η), yielding kA1=o(X), J=o(k); fixed-denominator discreteness forces kA1=5J, impossible.
- In the remaining small-index branch put Q=1−2kX+tX² and use 3k²=aX+t, 4kt=3a+rX, 2ak=t²+r+dX, at−d=B X. These all have fixed denominators and r>0, a≠0 by item 3. Exact identities (with L=8a²−3rt−12dk) give XL=at+12rk and 2ak+t²+17r=(17B−L)X². If k>X^(1/2+η/2+δ) the latter positive fixed-denominator quotient is o(1), impossible. Otherwise z=t/X, U=17B−L, z0=(B−U)/a satisfy z²−U=−(2ak+17r)/X² and az−(B−U)=(4ak+16r)/X². The fixed-denominator norm a²(z0²−U) is O(X^(−3/2+7(η+2δ)/2))=o(1) for δ>0 with η+2δ<3/7, so it vanishes. If a>0, 0<z0<z contradicts z²−U<0; if a<0, the fixed-lattice remainder gives z=z0, then the exact product gives 2k(t−k²)=a≠0 with |a|=o(k), impossible.
- For k≥X^(1−δ), decompose Q=1+wX+vX², w∈C^(-1)Z∩[0,X/C), v∈C^(-1)Z≥0; 2k+w=rX, r>0. The normalized estimates prove r=O(X^(η+δ)) and h=r+v=O(X^(η+2δ)), h²=o(X). Let z=w/X, u=r−z. The exact remainder calculation gives g(z)=12h/X² for g(T)=9T²−(10r−8v)T+E with E of fixed denominator, and az+b0=(3a+12h²)/X² with a,b0 fixed denominator. This forces a=−4h² and z=−b0/a. Then u/h→(4+2√5)/9, h bounded if v=0, and h=O(X^(η/2)) if v>0. The latter also holds when r<2 because then h is bounded. As nonzero rational g(z) has denominator O_C(h⁴), its exact value forces h⁵≫_C X², contrary to η<3/7.

These are exactly the algebraic identities and inequalities of the cited theorem; neither an exponential nor any restriction on prime support is used in these branches. All preliminary requirements were supplied above, so each branch is impossible. ∎

## Factorial application

Let

    R_6(n)=∏_{ℓ≤n prime} ℓ^floor(v_ℓ(n!)/6).

For fixed C≥1, any actual prime-square owner p²|n!+C (indeed any integer D≥2 with D²|n!+C) has

    X=gcd(p−1,R_6(n)),

and X⁶|n!, p=1+kX with k≥1. Applying the theorem whenever X→∞ along a sequence of owners and n→∞ gives

    limsup log gcd(p−1,R_6(n)) / log(n!) ≤ 7/45.

The same bound holds uniformly in actual owners in the asymptotic sense: for each fixed ε>0, all sufficiently large n and all such p satisfy gcd(p−1,R_6(n)) ≤(n!)^(7/45+ε). Indeed otherwise choose a violating sequence, with X necessarily unbounded, and use η sufficiently close to 3/7.

Also log R_6(n)= (1/6)log(n!)+O(n), because the difference is at most Σ_{ℓ≤n}log ℓ=O(n) by Chebyshev's bound. Thus the logarithmic mass of the maximal integer sixth root of n! missing from p−1 is at least (1/90−o(1))log(n!) (since 1/6−7/45=1/90). In particular actual factorial square owners whose minus-one is divisible by nearly the entire sixth-root modulus are excluded, with no assumption on the residual index.

The pure integer hypothesis X⁶|M is stronger than merely X⁵|M; the latter was enough for the earlier explicit coefficient-six bound but not for the fixed-denominator P and norm identity in this argument. No stronger claim is made. The factorial corollary controls this common modulus, not an arbitrary exterior owner p, and is not a resolution of Erdős #1102.


## Subpower-lattice strengthening: approximate sixth-root modulus

The same conclusion holds along an unbounded sequence of integer X if, instead of X⁶|M, there is a positive integer L=L(X) such that

    X⁶ | L M,    log L = o(log X).

In particular, for each fixed 0<η<3/7 and C≥1 there exist ε>0 and X0 such that, for all integers X≥X0 and M>0 with M≤X^(6+η), every actual divisor (1+kX)²|M+C satisfies

    X⁶ / gcd(X⁶,M) ≥ X^ε.                                 (D)

We prove this strengthening explicitly, since the lattices are no longer fixed.

Suppose on a sequence X→∞ that X⁶|LM with L=X^{o(1)}, M≤X^(6+η), and D²|M+C. Let s=CL=X^{o(1)}, Q=(M+C)/(CD²), N=M/C+1, P=M/(CX⁶), B=3P. Then P,B∈s^(-1)Z. Multiplying the integer equality by L and inverting D modulo X^l proves

    Q−Σ_{i=0}^{l−1}(−1)^i(i+1)k^iX^i ∈ (X^l/s)Z         (l≤6).

Every carry variable in the polynomial expansions of the positive-shift theorem now has denominator dividing s to a fixed bounded power, hence X^{o(1)}. Explicitly, w,v,t,a,A1,H,J and the large-index r=(2k+w)/X have denominators dividing s; the near-square r=(4kt−3a)/X and the next carries obtained from the quadratic and cubic products have denominators dividing s² or s³, and the polynomial remainders use at most a fixed further power. Whenever positivity of a nonzero lattice quantity is used, its lower bound is X^(−o(1)), replacing the fixed positive constant. All estimates below are along the sequence; multiplicative X^{o(1)} factors can be combined because only finitely many operations occur.

If Q=1 then X⁵|LCk(kX+2), hence k≥X⁵/(32CL)=X^(5−o(1)), contradicting k=O(X^(2+η/2)). Thus Q≥1+X/s.

Fix δ>0 with θ=η+2δ<3/7.

**Small index k<X^(1−δ).** Then k<X/(4s) eventually; the least residue gives Q>X²/(2s).

- If 3k²<X/(2s), the residue R=1−2kX+3k²X² lies in (0,X³/s) and Q≥R≥k²X². If 4k³<X/(2s), then Q>X⁴/(2s) and k²≤X^(η+o(1)). The square-modulus computation with A=LM/X⁶∈Z gives D²|A(1−6D)+CL k⁶; this integer is o(D²), since A≤X^(η+o(1)), CL=X^{o(1)} and k²≤X^(η+o(1)). Thus CL k⁶=A(6kX+5). Every prime other than 5 of the positive factor 6kX+5 must divide CL but not k, with valuation ≤v_ℓ(CL). Its 5-adic valuation is at most v_5(CL)+6, as in the fixed integer case. It follows 6kX+5≤5^6 CL=X^{o(1)}, contradiction.
- Otherwise k≥(X/(8s))^(1/3)=X^(1/3−o(1)) and k≤X^(1/2+o(1)). Write Q=R+wX³, w∈s^(-1)Z≥0. Then A1=(4k³+w)/X∈s^(-1)Z positive, H=(A1+3k⁴+2kw)/X∈s^(-1)Z, J=(4A1+5kw)/X=4H−3kA1∈s^(-1)Z positive, and exact (4kJ−20P)X=kA1−5J. Bounds kw=O(X^(1+η)/k) and A1=O(k³/X+X^η/k²)≤X^(1/2+o(1)) imply J≥1/s forces kw≥X^(1−o(1)), hence k≤X^(η+o(1)). Thus kA1≤X^(4η−1+o(1))+X^(η−1/3+o(1))=O(X^(1−γ)) for some fixed γ>0, and J≤X^(η−1/3+o(1))+X^(−1/2+o(1)). Since the left coefficient has denominator dividing s, discreteness forces kA1=5J, contrary to A1≥1/s and J/k≤X^(η−2/3+o(1)).
- If 3k²≥X/(2s), write Q=1−2kX+tX², t∈s^(-1)Z≥1/s, t≤2Q/X². Hence k²t=O(X^(2+η)). The carries 3k²=aX+t, 4kt=3a+rX, 2ak=t²+r+dX, at−d=BX are as before (a∈s^(-1)Z, r,d∈s^(-2)Z). Here r>0 because 4kt≥4k/s and 3a≤9k²/X≤9k X^(−δ). If a=0, then M=Ck³X³(4+3kX) implies X³|LCk³(4+3kX), so k≥X/(64CL)^(1/3)=X^(1−o(1)), impossible. Put ℒ=8a²−3rt−12dk. The exact identities Xℒ=at+12rk, 2ak+t²+17r=(17B−ℒ)X² hold without change.

In the middle range X^(1/2+η/2+δ)<k<X^(1−δ), we have t=O(X^(1−2δ)), which is o(X/s), so a>0. As before 0<17B−ℒ=O(X^(−3δ)+X^(−4δ)+X^(−1+η)/k) with a fixed negative power bound. Its denominator divides s^3, so impossible.

In the remaining near-square range k≥X^(1/2−o(1)) and k≤X^(1/2+θ/2). Put z=t/X, U=17B−ℒ, z0=(B−U)/a and Δ=a(z−z0). Exact identities remain

    z²−U=−(2ak+17r)/X²,    Δ=(4ak+16r)/X².

Now z≤X^(η+o(1)), |a|≤X^(θ+o(1)), and |ak|,r≤X^(1/2+3θ/2+o(1)), so the rational a²(z0²−U)=(B−U)²−a²U is bounded by X^(−3/2+7θ/2+o(1)) and has denominator dividing a fixed power of s. Therefore it vanishes. Furthermore kz≤O(X^(1+η)/k)=X^(1/2+η+o(1)), hence r=4kz−3a/X=o(X) with a fixed power margin; k also has a fixed power margin below X. If a>0 then a≥1/s, so 0<z−z0=(4k+16r/a)/X²≤X^(−1−γ+o(1)) for some γ>0. This is smaller than z≥1/(sX), giving 0<z0<z contrary to z²−U<0. If a<0, |a|<z and |ak|≤kz=X^(1/2+η+o(1)), so Δ has magnitude ≤X^(−1−γ+o(1)) and denominator dividing Xs^K for fixed K. Thus Δ=0, z=z0, z²+az=B. The full product then forces 2k(t−k²)=a≠0; its left has magnitude at least 2k/s=X^(1/2−o(1)), but |a|<z≤X^(η+o(1)), impossible.

**Large index k≥X^(1−δ).** Here Q=O(X^(2+θ)). Write Q=1+wX+vX² with w∈s^(-1)Z∩[0,X/s), v∈s^(-1)Z≥0 and v=O(X^θ), then r=(2k+w)/X∈s^(-1)Z positive. If v>0 and r≥2, then r²v=O(X^η) because k≥rX/4, and v≥1/s implies r≤X^(η/2+o(1)). If r<2 trivial. If v=0, w≥1/s and for r≥2 the same bound gives r²w=O(X^(1+η)), hence r≤X^((1+η)/2+o(1)). If r≥X^(η+δ) along a subsequence, then rw=O(X^(1−δ)), w=O(X^(1−η−2δ)). The exact carry d=(3w²−4r)/X∈s^(-3)Z must be nonnegative for large X, since otherwise 0>d≥−4r/X has magnitude bounded by a fixed negative power, smaller than 1/s³. Also 10rw−3d∈Xs^(-3)Z, and |10rw−3d|≤O(rw+w²/X)≤X^(1−γ) for some fixed γ>0. Thus it vanishes, giving 10r≤9w/X, impossible since r≥X^(η+δ). Hence r≤X^(η+δ+o(1)) in every branch.

Set h=r+v, z=w/X and u=r−z. We have 1/s≤h≤X^(θ+o(1)). The exact remainder identity (4) of the general positive-shift theorem is purely polynomial, so again

    g(z)=12h/X²,
    az+b0=(3a+12h²)/X²,
    a=81u²−72hu−8h²−108h/X²,

with rational coefficients of denominators dividing s^K for a fixed K. Since 0<u≤h and h≥X^(−o(1)), |a|=O(h²); the second right-hand quantity is ≤X^(−2+2θ+o(1)) and its left denominator divides Xs^K. As θ<1/2 it must vanish, giving a=−4h²≠0 and z=−b0/a. Thus u/h→ρ as before (108/(hX²)→0). If v=0, h=r is bounded since z<1 and 1−ρ>0. If v>0, h=O(r) and either r bounded or r²v=O(X^η), so h≤X^(η/2+o(1)) (allowing bounded values). The denominator of z is ≤h² X^{o(1)} because a=−4h² and numerators/denominators of a,b0 have lattice denominators s^K; explicitly write a=A/s^K and b0=B'/s^K with integers, then z=−B'/A and |A|=4h²s^K. Consequently nonzero g(z) has denominator ≤h⁴ X^{o(1)} and 12h/X²≥h^(−4)X^(−o(1)), so h⁵≥X^(2−o(1)). This contradicts h⁵≤X^(5η/2+o(1)) since η<3/7. This completes the proof with subpower defect.

For (D), if no ε and X0 existed, choose violating X_j≥j with missing multiplier L_j=X_j⁶/gcd(X_j⁶,M_j)<X_j^(1/j); this produces exactly a forbidden subpower sequence.

### Approximate factorial modulus

For actual D²|n!+C, let X be any divisor of D−1, not necessarily a divisor of R_6(n), and define the missing multiplier

    L(X,n)=X⁶/gcd(X⁶,n!).

If along a sequence X→∞ we have log L=o(log X), then the same limsup bound log X/log(n!)≤7/45 follows. More quantitatively for fixed η<3/7, whenever n!≤X^(6+η) the missing multiplier has a fixed positive power lower bound L(X,n)≥X^ε(C,η) for large X. This also controls approximate smooth sixth-root moduli, not just exact divisors. It still imposes a modulus condition and does not count unrestricted exterior factorial owners.
