# Least common multiples of all fixed integer shifts: independent and dependent dichotomy

Fix integer b>=2 and nonzero integer c. Define L_N=lcm of the nonzero numbers |b^n+c| for 1<=n<=N (omit a possible isolated zero). The independently GREEN prime-power inventory proves the independent case

    log L_N = (log b) N²/2 + O_{b,c}(N^(3/2))

when b,|c| are multiplicatively independent. Here is a self-contained explicit formula for every remaining case, including the familiar homogeneous signed shifts. This is an elementary completion of the LCM classification, not of the squarefree problem or a claim of priority for the dependent formula.

## 1. Reduction and exact layer sums

If b,|c| are multiplicatively dependent, write b=g^B, |c|=g^C for a fixed integer g>=2 not a proper power and integers B>=1,C>=0. For |c|=1 take C=0. For |c|>1 this representation follows from proportional prime exponent vectors, dividing the vector for b by its gcd; proportionality and primitive gcd 1 force the exponents for |c| to be an integer multiple of that primitive vector. For all sufficiently large n, m=Bn−C>0 and b^n+c=g^C(g^m+sigma) with sigma=sgn(c)∈{+1,-1}. The fixed factor and finitely many initial nonzero rows change the log LCM by only O_{b,c}(1). Thus use exponents 0<m<=Y:=BN−C with m≡r:=-C mod B.

For any prime-power layer q^j with q not dividing g let d=ord_(q^j)g. Exact layer weights summed over d are log Phi_d(g), by Möbius inversion of log(g^k−1)=sum_{d|k} sum_{order d layers}log q. Here all layer weights include q=2 if g odd. In the minus case g^m−1 the layer is present in the LCM iff d divides some m from the progression (each prime-power layer contributes once). This yields an exact log LCM sum over eligible d.

In the plus case and q odd, the layer occurs iff d is even and m≡d/2 mod d, since the unique element of order 2 in the group of units modulo an odd prime power is −1. Thus writing d=2e, eligibility is precisely m=e k for some positive odd k. At q=2 the equivalence with even-order can fail, but its effect is O_g(log Y): the actual 2-adic LCM valuation is bounded by elementary LTE, and the total weight of the possible 2-adic layers of order<=2Y is O_g(log Y), since for odd g their orders eventually grow by successive factors 2 (from LTE on g^(2u)−1). If g even these layers are absent. Hence in plus case summing log Phi_{2e}(g) over eligible e has error O_g(log Y).

Finally, uniformly d>=1,

    log Phi_d(g)=φ(d)log g+O_g(1),

by the cyclotomic Möbius formula and the convergent sum over k>=1 of |log(1−g^(−k))|. Thus each eligible sum can instead use φ(d) with total error O_g(Y).

## 2. Explicit totient progression constant

For integers M>=1 and t mod M put

    A(M,t) = (1/(2M)) sum_{k>=1, gcd(k,M)|t} μ(k) gcd(k,M)/k².

The series converges absolutely and

    sum_{d<=X, d≡t mod M} φ(d)= A(M,t) X² + O_M(X log(2X)).

Indeed φ(d)=sum_{k|d} μ(k)d/k. Set d=k m; the congruence k m≡t mod M is possible iff j=gcd(k,M) divides t, and then m is one residue class modulo M/j. Its m-weighted sum up to X/k is j/(2M)(X/k)²+O_M(X/k+1). Summing errors for k<=X gives O_M(X log(2X)); extending main summation to infinity gives O_M(X). Euler product yields the explicit positive constant

    A(M,t) = 1/(2M ζ(2)) times
             prod_{p|M,p|t} (1-1/p)/(1-1/p²)
             prod_{p|M,p not dividing t} 1/(1-1/p²).

This uses μ squarefree, so gcd(k,M) contributes p only once for p|M.

## 3. Minus and plus formulas

For each t mod B for which t k≡r mod B has a positive integer solution, let κ_-(t) be its least positive solution. If no solution omit that t. For d≡t mod B, the minus-case eligibility is exactly d κ_-(t)<=Y. Therefore

    log L_N = B² log g * sum_{t mod B eligible} A(B,t)/κ_-(t)² * N²
                      + O_{b,c}(N log(2N))       (c<0).

This follows by replacing Y² with B²N²+O(N) in the AP sums.

For plus let M=lcm(B,2). For each t mod M let κ_+(t) be the least positive ODD k solving t k≡r mod B, omitting unsolvable t. Then e≡t mod M is eligible precisely e κ_+(t)<=Y. Since φ(2e)=w(t)φ(e) where w(t)=1 if t odd and 2 if t even, the formula is

    log L_N = B² log g * sum_{t mod M eligible} w(t) A(M,t)/κ_+(t)² * N²
                      + O_{b,c}(N log(2N))       (c>0).

Both constants are explicit rational multiples of log g/ζ(2), positive because the progression has actual exponents. For illustration B=1,C=0 gives minus log coefficient 3 log g/π² and plus 4 log g/π², consistent with the homogeneous formulas. More generally these dependent formulas complete the numerical leading constant for every fixed signed integer shift, while the independent case has coefficient (log b)/2.

Reference context: Sanna's On the least common multiple of shifted powers, J. Integer Seq. 24 (2021), arXiv:2103.07967, covers periodic and random signs ±1; no priority or novelty claim for this AP cyclotomic specialization. It is included to make the independent-versus-dependent LCM classification complete. Neither LCM statement establishes squarefree infinitude.