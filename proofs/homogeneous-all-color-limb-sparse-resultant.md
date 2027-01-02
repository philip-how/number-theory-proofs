# All fixed dyadic colors and both signs: asymmetric sparse-resultant bounds on actual coprime limbs

2 January 2027. AI-assisted unconditional partial result, extending the moving rational-expression sparse resultants to every fixed dyadic color (previous homogeneous result required prime or sufficiently rough exponents). The relevant obstructions include actual squareowners and their cofactors. The fixed integer factorization is indispensable: an entire naturally sparse Aurifeuillian or cyclotomic limb cannot be ruled out by a purported generic divisor theorem.

Fix a nonnegative integer s, sign ε∈{+1,−1}, C>0, odd prime r→∞, n=2^s r, N=2^n+ε. Define a fixed-color set of pairwise coprime integer limbs ℒ(N) as follows:
* Plus sign: if s≠1, the only limb is N. If s=1, use the two Sophie Germain limbs N_±=2^r±2^((r+1)/2)+1.
* Minus sign: start with 2^r−1 and 2^(2^j r)+1 for 0≤j<s, and replace the j=1 plus limb (when present) by N_+, N_− above.
Their product is N. Pairwise coprimality follows successively from gcd(2^v−1,2^v+1)=1 for positive v, and the two Sophie limbs are odd with difference a power of 2. Every limb has logarithm comparable to n, with constants depending only on s, for large r.

**Theorem.** Let U be any actual divisor 1<U<N with a rational sparse representation
    U = [∑_(i=1)^(t_A) a_i 2^{e_i}] / [∑_(j=1)^(t_B) b_j 2^{f_j}],
where both sums are nonzero, e_i,f_j∈Z have |e_i|,|f_j|≤Cn, a_i,b_j are integers of absolute value ≤H, H≥2, t_A,t_B≥1, t=t_A+t_B. For any fixed limb Q∈ℒ(N), put
    L_Q=log_2 gcd(U,Q),     R_Q=log_2(Q/gcd(U,Q)).
If both are positive, define Z_A=ceil(8n/L_Q), Z_B=ceil(8n/R_Q). Then
    Z_A^(t_A−1) Z_B^(t_B−1) log_2(C_0 t H)
        ≥ c_s min(L_Q,R_Q),                                      (1)
where C_0≥2 depends only on C,s and c_s=2^(−s−1) suffices for all sufficiently large r. The result is trivial when one of L_Q,R_Q is zero. It applies to every limb separately, even when U meets several limbs.

Consequences for actual square owners:
1. If p²|N and U=p, choose its unique limb Q (p²|Q). Then L_Q=log_2 p and R_Q≥(1/2)log_2 Q≫_s n. For fixed t_A,t_B,
      (log p)^(t_A) ≪_{s,C,t_A,t_B} n^(t_A−1) log(2H).
   Only the NUMERATOR term count matters in the owner-height exponent.
2. If p^h|N, h≥2, U=N/p^h>1, and the actual owner-limb cofactor Q/p^h satisfies log_2(Q/p^h)≥δn for some fixed δ>0, then
      (h log p)^(t_B) ≪_{s,C,δ,t_A,t_B} n^(t_B−1) log(2H).
   Only the DENOMINATOR term count matters. This includes every h log p=o(n), even arbitrarily slowly growing p.
3. For a bounded-term moving-multiple representation A U=∑ a_i 2^{e_i}, |A|,|a_i|≤H, with |e_i|≤Cn, use t_B=1 and denominator A. Under consequence 2, this forces h log p≪log(2H). If also p^h∤A, the ordinary fractional-digit-run argument gives log H≫sqrt(n), as recorded in §5 below. No height-independent claim is made when the actual owner-limb cofactor is tiny, and none of these restrictions is an exclusion for arbitrary unstructured prime-square factors.

## 1. Algebraic blocks and complete scaled factorization

Use the classical Vahlen–Capelli binomial irreducibility criterion: X^m−a over Q is irreducible exactly when a is not a rational lth power for any prime l|m, and (if 4|m) a∉−4 Q^4. For a convenient published statement see Jones–Phillips, Bull. Austral. Math. Soc. (2017), Theorem 2.2, DOI https://doi.org/10.1017/S0004972717000648 (primary text).

Fix any 1≤m<r. Let θ=2^(1/m), K=Q(θ), B=θ^n, F(T)=T^m+ε. We factor F into monic integral blocks F_i(T) in O_K[T] such that each scaled normalized block (a rational scalar times F_i(θ^n S)) is irreducible over Q, and every F_i(B) is a positive integer that is a product of a subcollection of the fixed limbs ℒ(N). These evaluated subcollections partition ℒ(N).

For ε=+1 start with F itself; scaled monic polynomial is S^m+2^(−n).
For ε=−1 put g=2^min(s,v_2(m))=gcd(m,n) and use
    T^(m/g)−1, and T^(2^j m/g)+1 for 0≤j<log_2 g.
These are the usual iterated difference-of-squares factors. Their scaled monic rational polynomials are respectively S^(m')−2^(−n') and S^(m')+2^(−n'), with m' equal to the displayed degree and n'=n m'/m a positive integer of the form 2^v r. For the minus block gcd(m',n')=1, so the norm valuation at 2 directly gives irreducibility: if β^m'=2^(−n') and [Q(β):Q]=d, then m'|dn', hence m'|d, yielding d=m'. For a plus block (including the full original plus sign), a=−2^(−n') is not a negative rational lth power for any odd prime l|m' because n'=2^v r and m'≤m<r; nor is it a square because negative. By Capelli it is irreducible except exactly when v=1 and 4|m': the exceptional a∈−4Q^4 is equivalent to n'+2≡0 mod4, which occurs for n'=2r.

In the exception write m'=4l, n'=2r, a_0=2^(−(r+1)/2)>0. The scaled rational binomial factors as
    S^(4l)+4a_0^4
       = (S^(2l)+2a_0 S^l+2a_0²)(S^(2l)−2a_0 S^l+2a_0²).
Each factor is irreducible over Q. Indeed at a root β of either factor, β^l=a_0(±1±i), so Q(i)⊂Q(β). At the prime (1+i) of Q(i), the valuation of β^l is −(r+1)+1=−r. Taking relative norms, l divides r[Q(β):Q(i)]; since l<r is coprime to r, the relative degree is at least l, and at most l by the defining binomial over Q(i). Hence the total degree is 2l, proving irreducibility. Transforming back to T and making monic gives
    F_±(T)=T^(m'/2) ± sqrt(2) T^(m'/4) +1.
Indeed θ^(n m'/4)=2^(n'/4)=2^(r/2) yields the middle coefficient sqrt(2), and the constant is 1. Since 4|m'|m, sqrt(2)∈K is integral (θ^(m/2)); under every embedding its modulus is sqrt(2). The actual evaluations F_±(B)=2^r±2^((r+1)/2)+1 are exactly the fixed Sophie limbs.

All other actual block evaluations are 2^n+1 in the original unsplit plus case, or 2^(n/g)−1, 2^(2^j n/g)+1 in the minus case. They are products of the stated fixed limbs: the minus block contains all smaller colors through n/g; each remaining plus color is one fixed limb or its two Sophie limbs when the scaled binomial happens not to split. The same observation holds for unsplit s=1 in the original plus sign. Thus the F_i(B) form pairwise coprime positive odd integers N_i, their product N, and the coarsening property holds exactly. Every complex root of every F_i lies on the unit circle because F_i|T^m+ε. Every F_i is a polynomial of degree at most 2 in T^{h_i} with h_i≥m/(4·2^s), coefficients bounded in modulus by 2 under all embeddings. These properties are uniform in m,r.

## 2. Asymmetric encoding of a moving ratio

Choose the particular fixed limb Q of the theorem with L_Q,R_Q>0 and its subdivisions Z_A,Z_B. Set M_*=Z_A^(t_A−1) Z_B^(t_B−1). If M_*≥r, (1) already follows since log_2(C_0 t H)≥1 and min(L_Q,R_Q)≤n+1, so r≥2^(−s−1) min(L_Q,R_Q). Assume M_*<r.

Normalize the minimum exponent of each sum independently to zero. Let their original minima be e_A,e_B. Normalized exponents now range from 0 to 2Cn, so each side has one zero coordinate and unchanged coefficients. Simultaneously partition fractional parts of j times these exponent coordinates divided by n, using Z_A subdivisions for each numerator coordinate other than its fixed zero and Z_B for each denominator coordinate other than its zero. Comparing j=0,…,M_* gives an integer m∈[1,M_*] and nonnegative integers k_i such that
    |m e'_i/n−k_i|≤1/Z_A (numerator),
    |m f'_i/n−k_i|≤1/Z_B (denominator).
Both omitted coordinates take k_i=0. All k_i≤J m with J=ceil(2C+2). Put θ,B,F as in §1. The numerator deviations Δ_i=m e'_i−n k_i lie in [−n/Z_A,n/Z_A]; shift by u_A=−min Δ_i≥0. Likewise shift denominator deviations by u_B≥0. Form
    f(T)=∑ a_i θ^(u_A+Δ_i) T^{k_i},     g(T)=∑ b_i θ^(u_B+Δ_i) T^{k_i}.
These are nonzero integral polynomials of degree≤Jm. Both have special forms
    f(T)=θ^{u_A} P(θ^(−n)T),   g(T)=θ^{u_B} R(θ^(−n)T)
with P,R∈Z[S], because θ^(Δ_i)=2^{e'_i} θ^(−n k_i), and similarly for the denominator. On evaluating at B the exact ratio is
    f(B)/g(B)=θ^q U,   q=u_A−u_B+m(e_B−e_A)∈Z.
For any embedding of K, initial coefficient l1 norms satisfy the separate bounds
    ||f||_1≤t H 2^(2n/(m Z_A)),     ||g||_1≤t H 2^(2n/(m Z_B)).
These norms are bounded independently of degree because the original expressions have at most t terms.

## 3. All-roots-or-coprime on each block and controlled cancellation

If a special polynomial θ^u P_1(θ^(−n)T), P_1∈Q[S], vanishes at some root ζ of F_i, then P_1 vanishes at θ^(−n)ζ. By §1 the scaled normalized polynomial of this block is irreducible over Q and is its minimal polynomial. Thus P_1 vanishes at ALL those scaled roots; the special polynomial is divisible by F_i over K. Otherwise it is coprime to F_i. This dichotomy survives division by F_i: its scaled form is a nonzero constant scalar in K times a monic rational polynomial in θ^(−n)T. More precisely the scalar is θ^(n deg F_i)=2^(n deg F_i/m), which is rational for the ordinary ±1 blocks and for the Sophie blocks (degree m'/2, n'=2r gives 2^r). Hence dividing a special polynomial exactly by F_i produces another of the same form with the same u and a rational polynomial. Monic polynomial division preserves integrality.

Cancel every F_i that divides both f and g, repeating until no block divides both; this takes finitely many divisions because each drops degree by at least m/(4·2^s). At most 4J2^s divisions in either polynomial. The ratio f(B)/g(B)=θ^q U is unchanged since all N_i nonzero. No distinct-block issue: the F_i have disjoint roots and dividing exactly by one cannot create a new divisibility by a coprime block.

The coefficient l1 loss on each division is bounded uniformly by a constant depending only on J,s, even when m and t grow. Indeed F_i(T)=H_i(T^{h_i}) with deg H_i≤2, monic and coefficients bounded by 2 under all embeddings, h_i≥m/(4·2^s). For one input monomial T^v, v≤Jm, write v=a h_i+b, 0≤b<h_i. Its quotient is T^b times the quotient of X^a by H_i(X) evaluated at X=T^{h_i}; here a≤4J2^s. Ordinary monic long division on this bounded-degree polynomial produces bounded l1 norm, uniformly by the elementary bounded recurrence. By linearity the quotient l1 norm of any input polynomial is bounded by this constant times input l1 norm. Iterate the bounded number of divisions. Calling the final polynomials f_1,g_1, at every embedding their l1 norms remain at most
    C_1 t H 2^(2n/(m Z_A)),    C_1 t H 2^(2n/(m Z_B))
respectively, C_1 depending only on C,s. Root moduli of all F_i are 1, so these are also bounds on the evaluations at any root of the corresponding embedded F_i.

## 4. The actual branch argument

By the coarsening property of §1, the chosen fixed limb Q belongs to one actual block N_i=F_i(B). Put U_i=gcd(U,N_i), V_i=N_i/U_i and U'=U/U_i. Because U divides N and the actual blocks are pairwise coprime, gcd(U',V_i)=1. Moreover log_2 U_i≥L_Q, log_2 V_i≥R_Q, since Q|N_i.

If f_1 is coprime to F_i, then f_1(B)∈U_i O_K. To see this even for negative q, multiply the exact ratio equality by θ^v with v≥0 and v+q≥0, and use that θ^m=2 is a unit modulo every odd integer dividing N; thus θ^v is invertible modulo U_i. The nonzero resultant Res(F_i,f_1) is integral and lies in U_i O_K by integral Bézout evaluated at B. Its norm in absolute value is at least U_i^[K:Q].

If f_1 is divisible by F_i, then by cancellation g_1 is coprime to F_i. Write f_1=F_i f_2, f_2 integral. The ratio equality at B becomes, after clearing θ powers and dividing by U_i,
    V_i θ^v f_2(B)=θ^(v+q) U' g_1(B).
Both θ and U' are units modulo odd V_i, so g_1(B)∈V_i O_K. Use Res(F_i,g_1) instead, of absolute norm at least V_i^[K:Q].

In either case take the product of the appropriate root evaluations (monic resultant), multiply over embeddings, and divide logarithms by [K:Q]. Since deg F_i≤m, the bounds of §3 give respectively
    L_Q≤log_2 U_i≤2n/Z_A + m log_2(C_1 t H)
                      ≤L_Q/4 + M_* log_2(C_1 t H),
or
    R_Q≤log_2 V_i≤2n/Z_B + m log_2(C_1 t H)
                      ≤R_Q/4 + M_* log_2(C_1 t H).
Either implies (1) with C_0=max(2,C_1) (even with coefficient 3/4 on the right in the small-m regime). This proves the theorem and its asymmetric exponent corollaries by bounding the Z on the large-limb side by a constant. In particular the previous prime/rough exponent restriction is removed on all fixed dyadic colors and both signs.

## 5. Coefficient-height corollary for genuine small-multiple sparse cofactors

For U=N/p^h and a bounded term representation AU with t_B=1, if log_2(Q/p^h)≥δn and p^h∤A, consequence 2 gives R=h log_2 p≪log H. Also the elementary digit-run constraint directly gives n≪(t_A+1)(1+log H)(R+1): indeed
    floor(A 2^n/p^h)=AU−ceil(A ε/p^h)
(after changing all signs if A<0). Expanding the bounded integer coefficients into signed powers of 2 gives this floor a signed binary weight O_t(1+log H). Any such weight-w integer has O(w+1) constant digit runs, by adding/subtracting one 2-power at a time, which changes at most a bounded number of run boundaries. Its last n binary digits form the first n fractional digits of A/p^h. The reduced denominator p^h/gcd(A,p^h)>1 is odd; long division with nonzero remainder shows every constant zero or one run has length O(R+1). Combining gives the stated n bound. Therefore log H≫max(R,n/(R+1))≫sqrt(n), with constants depending on s,C,δ and the fixed term count.

This is a uniform subexponential complexity obstruction across actual owner heights in the stated large-LIMB-cofactor sector (not merely where U=N/p^h is globally large). If p^h|A the denominator cancels the actual removed factor and this digit argument is intentionally not asserted, though consequence 2 still bounds h log p by log H trivially. If Q/p^h is small, (1) still supplies its actual branch-relative bound but cannot guarantee this corollary. No arbitrary cofactor is assumed sparse. No conclusion on fixed-shift squarefree infinitude follows.
