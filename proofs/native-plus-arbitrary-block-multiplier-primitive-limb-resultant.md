# Native plus rows: remove the small-block-multiplier restriction by exact seed/primitive splitting

2 January 2027. AI-assisted unconditional companion to the growing-color asymmetric sparse-resultant note. It removes the multiplier m<r restriction for genuine native *plus* owners, at an explicit extra coefficient cost. The integer seed and primitive limbs can share the rank prime r, but never share a genuine native prime p, which is what is needed here. No general singleton rarity conclusion.

Let n=2^s r for odd prime r→∞ and arbitrary s≥0, N=2^n+1. Fix a genuine native odd prime p with ord_p(2)=2^(s+1)r and p^h|N for some h≥2. In particular p≠r and p∤2^(2^s)+1. Let U be either p or the genuine cofactor N/p^h>1. Consider the same rational sparse expression for U as in the growing-color note, with integer coefficients of height≤H, bounded exponent absolute values≤Cn, positive term counts t_A,t_B, t=t_A+t_B, J=ceil(2C+2).

Define an actual positive primitive limb Q containing the full depth of p. For s≠1 take Q=N/(2^(2^s)+1). For s=1, let N_±=2^r±2^((r+1)/2)+1, the two coprime Sophie factors; choose the one containing p and divide it by its actual factor gcd(N_±,5), which is 1 or 5. (Take r>5; exactly one branch contains the seed prime 5 at depth one by LTE.) In either case Q is comparable to N in logarithmic height uniformly in s, and p^h|Q. Put
    L=log_2 gcd(U,Q)>0,  R=log_2(Q/gcd(U,Q))>0,
    Z_A=ceil(8n/L), Z_B=ceil(8n/R), M_*=Z_A^(t_A−1)Z_B^(t_B−1).
Then there is no longer a large-multiplier alternative: unconditionally
    M_* [log_2(tH)+4J min(r,M_*)] ≥ 3 min(L,R)/4.             (1)
The statement is void if one of L,R vanishes.

## 1. Scaled binomial factors for all m

The asymmetric encoding gives an integer 1≤m≤M_*, θ=2^(1/m), B=θ^n, F=T^m+1, integral special polynomials and their exact ratio as before. If r∤m, the earlier Vahlen–Capelli argument works even when m≥r: for every odd prime dividing m the valuation −n is not divisible by that prime, negative sign precludes squares, and the sole exceptional −4Q^4 case is n=2r with 4|m. Thus the whole scaled binomial S^m+2^(-n) is irreducible, except the two Sophie factors whose transformed blocks are T^(m/2)±sqrt(2)T^(m/4)+1 (relative norm proof over Q(i) uses gcd(m/4,r)=1). Actual evaluated blocks are the whole original row or its two Sophie branches.

If r|m, write u=min(s,v_2(m)), g=2^u r, a=m/g, b=n/g. Then gcd(a,b)=1 and b is a power of two. Put X=2^b S^a. Up to the common nonzero rational factor, the scaled polynomial S^m+2^(-n) is X^g+1, whose cyclotomic factors are Φ_d(X) for exactly d=2^(u+1),2^(u+1)r. These two parts are the seed and primitive components. For a root β of either normalized component, β^a=2^(-b) ζ_d with ζ_d primitive dth root. The field K_d=Q(ζ_d) is contained in Q(β); at every prime above 2 its ramification index is 2^u. Over K_d, consider the binomial X^a−2^(-b)ζ_d.

If a is odd, every prime l|a is odd and the valuation −2^u b of its constant term is not divisible by l, so this binomial is irreducible by Vahlen–Capelli (the 4 exception is irrelevant).
If a is even, necessarily u=s and b=1. The odd-prime conditions remain unchanged. If s=0, the valuation is −1, excluding squares and the exceptional −4K_d^4 (valuation 2 mod 4 at 2). If s≥2, K_d contains both i and sqrt(2), and ζ_d is not a square in K_d: a square root would be primitive 2dth root, impossible since [Q(ζ_{2d}):Q(ζ_d)]=2 for even d. Hence 2^(-1)ζ_d is not a square, and cannot belong to −4 K_d^4 either since −4 is itself a square in K_d. So the binomial is again irreducible.

In the only exception, s=1 and a even (equivalently s=1 and 4|m), d=4 or 4r. Write ζ_d as ±i times an odd-order root of unity. That odd-order root has a square root inside K_d. Hence 2^(-1)ζ_d=γ² where γ is (1±i)/2 times an odd root of unity; its normalized valuation at any prime above 2 is −1. Each binomial X^(a/2)±γ has degree a/2 and is irreducible over K_d by the norm valuation −1 argument (the norm of a root to K_d implies a/2 divides the relative degree). Thus Q(β)/Q has degree (a/2)φ(d). In the nonexceptional cases it has degree a φ(d). This proves exactly the scaled component irreducibility claimed below; no classification of general composite-exponent bins beyond the stated two cyclotomic parts is assumed.

## 2. Transformed blocks, including the Sophie split

In the nonexceptional r|m case, the monic integral blocks in T are
    F_seed=T^(m/r)+1,
    F_prim=(T^m+1)/(T^(m/r)+1).
Their scaled normalized polynomials are, respectively, the d=2^(u+1) and d=2^(u+1)r components of §1; they are irreducible over Q by the degree computations. Their evaluated integer factors are 2^(2^s)+1 and Q, respectively; their gcd divides r (the prime-r geometric alternating quotient is congruent to r modulo the seed).

In the exceptional case let m_0=m/r, divisible by 4. The full blocks
    F_±=T^(m/2)±sqrt(2) T^(m/4)+1
are monic integral; so are the two seed blocks
    E_±=T^(m_0/2)±sqrt(2) T^(m_0/4)+1.
Here sqrt(2)=θ^(m/2). At a root of E_± the value Y=T^(m_0/4) is one of a conjugate pair of primitive eighth roots. As r odd, raising Y to r permutes the two conjugate primitive-eighth-root pairs. Thus each E block divides exactly one full F block; pair them accordingly. The quotients F/E are monic integral and their scaled forms remain rational (the leading scaling constants are powers of 2 with integer exponents since n=2r and seed/primitive degrees are m_0/2 and (m−m_0)/2). They give the two primitive components of degrees (a/2)φ(4r), and each is irreducible after scaling by §1. Likewise the two E seed components have degrees (a/2)φ(4), hence scaled irreducible. Evaluated at B, E_± are 2±2+1, namely 1 and 5; F_± evaluate to N_±. Accordingly the primitive blocks evaluate to N_± divided by their corresponding seed value, exactly the fixed primitive limbs defined in the statement.

In either case all blocks have unit-modulus roots under every embedding because they divide T^m+1. If r|m, all blocks lie in K[T^{h_0}] for an integer h_0≥m/(4r): take h_0=m/r in the nonsplit case and m/(4r) in the Sophie case (monic division stays in the subring). If r∤m, the old one or two blocks lie in K[T^{h_0}] with h_0≥m/4. For true native p, its entire power depth is in precisely one primitive block, as it is not a seed divisor and the two Sophie branches are coprime. The scaled normalized irreducibility ensures the all-roots-or-coprime dichotomy per block for every special polynomial θ^v P(θ^(-n)T), and survives exact division by the block because the monic scaling scalar is rational (n deg F_i/m integral in each listed case).

## 3. Uniform one-shot cancellation and branch transfer

Cancel all common full blocks from numerator and denominator as before. The one-shot product-division coefficient bound of the growing-color lemma applies with g_0=1 if r∤m and g_0=r if r|m, because h_0≥m/(4g_0). Specifically in X=T^{h_0} the canceled monic factor has degree≤4Jg_0 and all roots unit modulus; its reciprocal coefficients bounded by weak-composition binomials give quotient l1 loss at most 2^(4Jg_0). This is independent of the number of divisions. Thus embedded root evaluations for final numerator and denominator have bounds tH·2^(4Jg_0+2n/(mZ_A)) and tH·2^(4Jg_0+2n/(mZ_B)) respectively.

Choose the block N_i=F_i(B) containing the native p; Q|N_i. Set U_i=gcd(U,N_i), V_i=N_i/U_i, U'=U/U_i. If U=p then U'=1. If U=N/p^h then V_i=p^h, and p divides no other block, so gcd(U',V_i)=1. Thus even if seed and primitive share r, the required coprimality holds for these actual U. Apply the exact ratio and θ-unit integral resultant argument: if final numerator coprime to F_i, resultant norm ≥U_i^[K:Q]; otherwise final denominator coprime and norm ≥V_i^[K:Q]. The log lower bounds are at least L or R, respectively. Degree≤m and the two root evaluation bounds imply
    L≤2n/Z_A + m[log_2(tH)+4Jg_0]
or
    R≤2n/Z_B + m[log_2(tH)+4Jg_0].
Since g_0≤min(r,M_*) always, and m≤M_*, this proves (1) with no alternative.

## 4. Uniform rational-cofactor digit seam corollary

Suppose U=N/p^h, the true primitive limb Q/p^h has log_2 size≥δn for fixed δ>0, and the denominator B_0 of the original rational sparse expression does not contain p^h in Z[1/2]. For fixed term counts let k=t_B≥2, u_0=1+log H, R=h log_2 p. The cyclic denominator-seam digit lemma gives n≪u_0(R+u_0) (it is independent of n's arithmetic shape and applies here). Also Z_A=O_δ(1), Z_B≪n/R, min(L,R)≫_δ R. Thus M_*≪(n/R)^(k−1), and (1) implies either R^k≪n^(k−1)u_0, or simultaneously
    R^k≪r n^(k−1),    R^(2k−1)≪n^(2k−2),
using min(r,M_*).
If u_0≥R, the seam already gives u_0≫sqrt(n). Otherwise u_0≫n/R, and the first inequality alternative gives u_0≫n^(1/(k+1)); the second gives both u_0≫(n/r)^(1/k)=2^(s/k) and u_0≫n^(1/(2k−1)). Hence uniformly in s,
    log H ≫ min( n^(1/(k+1)), max(2^(s/k), n^(1/(2k−1))) ).
For k=2 this is the uniform n^(1/3) logarithmic coefficient lower bound across all colors; for every fixed k≥2 it gives at least n^(1/(2k−1)). Constants depend only on C,δ and fixed term counts; subtracting 1 from u_0 is harmless as n→∞. For k=1 the earlier growing-color monomial-denominator sqrt(n) seam consequence remains stronger and unchanged.

These statements apply to native p on actual homogeneous plus rows, not every divisor sharing a seed. They do not imply that the actual cofactors of arbitrary high Wieferich owners admit a bounded rational sparse expression, nor a fixed-shift squarefree-infinitude theorem.
