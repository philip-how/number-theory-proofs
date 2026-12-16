# Richaud–Degert cofactors cannot support these square divisors

*AI-assisted proof note.* This applies continued fractions of [Richaud–Degert type](https://matwbn.icm.edu.pl/ksiazki/aa/aa69/aa6931.pdf) to actual square-divisor cofactors. It does not exclude unstructured square divisors. A broader small-regulator result is given below.

## Theorem

Fix an integer base b≥2 and a nonzero integer shift c having an odd prime divisor not dividing b. Then for all sufficiently large n, no integer Q≥1 with Q² | b^n+c has parity-adjusted cofactor M=b^e (b^n+c)/Q² of the form A²+j, where e=n mod 2, A is a positive integer, j is nonzero and j|4A. This includes fixed +3 and covers all ordinary and Wieferich squares in those slices. The threshold can be made effective; no count of arbitrary cofactors is asserted.

## Reduction and notation

Initially write x=b^ceil(n/2) and x²−M Q²=−b^e c. Divide x and Q by g=gcd(x,Q), and put c_0=b^e c/g². This gives the same equation x²−M Q²=−c_0 with a reduced ratio, denoting the divided variables again by x,Q. The possible g are drawn from a finite set, since each base prime has valuation v_p(c) in b^n+c for large n. Any odd prime dividing c but not b still divides c_0 and cannot divide M. When M is sufficiently large in terms of c_0, M cannot be a square: for M=T², (TQ−x)(TQ+x)=c_0, bounding x and n. For nonsquare large M,
|x/Q−√M|=|c_0|/[Q²(x/Q+√M)]<1/(2Q²).
Legendre's criterion makes x/Q a principal continued-fraction convergent. Let a_0=floor √M, P_0=0, D_0=1, and use the complete-quotient recurrence
P_{i+1}=a_i D_i−P_i, D_{i+1}=(M−P_{i+1}²)/D_i, a_{i+1}=floor((a_0+P_{i+1})/D_{i+1}).
For convergent p_i/q_i, p_i²−Mq_i²=(-1)^(i+1)D_{i+1}. Indeed expand √M=(p_i((P+√M)/D)+p_{i−1})/(q_i((P+√M)/D)+q_{i−1}) with P=P_{i+1}, D=D_{i+1}. Comparing the two rational coefficients gives p_i=q_iP+q_{i−1}D and Mq_i=p_iP+p_{i−1}D, so the norm is D times the unimodular convergent determinant. Every displayed repeat is even, so negative norms have magnitudes D_i at odd indices, positive norms at even indices.

A useful reflection shortcut for computing the table: if two adjacent P states satisfy P_{i+1}=P_i, then D_{i+1}=D_{i−1} by D_i D_{i−1}=M−P_i², and the subsequent recurrence retraces the prior D sequence by continued-fraction symmetry. More explicitly, the predecessor P_{i−1} is the largest integer at most a_0 congruent to −P_i mod D_{i−1}: the previously computed a_{i−1}=floor((a_0+P_{i−1})/D_{i−1}) and P_i=a_{i−1}D_{i−1}−P_{i−1}, with 0≤a_0−P_{i−1}<D_{i−1} along reduced states. Alternatively all reflected entries may be checked by direct substitution; in particular every last entry 1 comes with P=a_0. The displayed periods are valid after discarding finitely many bounded A.

## Denominator table

In the following, listing D_1,...,D_L gives one period including the final 1. If a listed initial quadratic expression has bounded A, move it to the finite-cofactor argument.

1. j>0 and j|2A. Floor A; D list (j,1), from P_1=P_2=A. Only negative norm −j. If j=c_0, any odd prime l|c with l∤b divides j, hence A (because j|2A), and hence M, impossible.

2. j=−d<0 with d|2A. If d=2A, replace A by A−1 and d by 1, since A²−2A=(A−1)²−1. Otherwise d≤A and floor A−1. Put q=2A/d. For q=2, list (A−1,1). For q≥3, list (H,d,H,1), H=2A−d−1; initial P states A−1,A−d,A−d,A−1 and partial quotients 1,q−2,1,2A−2. All odd-index values grow with A.

3. j>0 with j|4A but j∤2A. Write j=4s, A=(2k+1)s. For k≥1 the floor is A; D list starts (4s,1+2ks,H,4), with H=2(k+1)s−1. Four initial P values: A, A−2s, s+1, A−2. At the fourth state, a_4=floor((2A−2)/4). If A is even, the next P is A−2 again, and the full list is (4s,1+2ks,H,4,H,1+2ks,4s,1). If A is odd, the next P is A and the fifth denominator is s; a_5=2A/s, so the next P is again A and the full list is (4s,1+2ks,H,4,s,4,H,1+2ks,4s,1). The odd-index values are 4s,H, and possibly s. If H=c_0, A is bounded since H≥A−1. If 4s or s equals c_0, any odd prime dividing c and not b divides s, hence A and M, impossible.

4. j=−4s with j|4A but j∤2A. Again A=(2k+1)s; consider k≥1 and floor A−1. For k≥2, the initial D list is (2A−4s−1,4s,2ks−1,4), and initial P states are A−1,A−4s,A−2s,A−2. For k=1 and s≥2, the initial D list instead is (2s−1,4) and P states A−1,A−2. (k=s=1 is a fixed cofactor.) At the central state with P=A−2,D=4, use a=floor((2A−3)/4). If A is even, the next P is again A−2: reflect the entries before 4 and finish with 1. If A is odd, the next P is A−4 with denominator H=2A−s−4. Its next partial quotient is 1, giving P=A−s and denominator s. There the partial quotient is 2(A/s)−2, leaving P=A−s again, so reflect. Thus for k≥2 the lists are (2A−4s−1,4s,2ks−1,4,2ks−1,4s,2A−4s−1,1) or (2A−4s−1,4s,2ks−1,4,H,s,H,4,2ks−1,4s,2A−4s−1,1). For k=1 the analogous lists are (2s−1,4,2s−1,1) or (2s−1,4,H,s,H,4,2s−1,1). Every odd-index value grows ≍A. The potential small denominator s is at an even index and cannot furnish the negative norm.

5. Remaining k=0 in cases 3–4: re-center at T=A+2 for plus or T=A−2 for minus, to give M=T²−4. If T is even, case 2 handles it. If T is odd and ≥5, floor T−1 and D list (2T−5,4,T−2,4,2T−5,1), verified with P states T−1,T−4,T−2,T−2,T−4,T−1. Again all odd-index denominators grow with T.

For positive c the odd indices above show that norm −c_0 is impossible for all large admissible M. For negative c use even indices instead: the possible bounded entries are 1, 4, d in case 2, or 4s and s in case 4. A valid odd prime dividing c but not b rules out 1 and 4, and in each of the other possibilities would divide A and M, which is impossible. The even entry 1+2ks in case 3 grows with A. Thus negative shifts with such an odd prime divisor obey the same exclusion.

## Finite cofactors

For each fixed M (and fixed parity), eliminate square M by the factorization above. For nonsquare M in the finite set, use the norm-one positive Pell unit ε of Q(√M) and reduce x+Q√M=η ε^j with √|c_0|≤η<ε√|c_0|. All η are algebraic integers of norm −c_0; bounded embeddings leave finitely many. As |(x+Q√M)/(2x)−1| ≍_{b,c} b^(−n) is nonzero and x=b^ceil(n/2)/g, [Matveev's bound](https://www.mathnet.ru/links/5646f8921f46364ead641a660a874d86/im314_eng.pdf) in a real quadratic field on the three generators η, ε, b gives n≪_{b,c,M} log(2n); all n in this finite-cofactor branch are effectively bounded. No classification of finitely many small exceptions is needed.

Quick independent arithmetic check: scanning A<700, all j|4A, and c_0∈{3,6,5,10,9,18,7,14} revealed no forbidden negative-norm denominator when M>4c_0² and gcd(M,c_0)=1. This is a debugging check only, not proof.

## Binary shift +1 completes all positive odd shifts for square divisors Q>1

For b=2 the theorem extends to c=1 when Q>1, so now all fixed positive odd shifts c are covered subject to that nontriviality. Keep notation e and c_0=2^e. Negative j cases are unchanged (all negative norm magnitudes grow with A). In new positive case 3, 4s cannot equal 1 or 2, and H grows. The only residual odd-index value s arises when A and s are odd, so would require s=c_0=1 and n even. But then M=A²+4≡5 mod 8, whereas M=(2^n+1)/Q²≡1 mod 8 for n≥3 (Q odd), a contradiction.

In positive case 1 we must have j=c_0=1 or 2. The convergents with negative norm are the coefficient pairs in (A+√M)^(2h+1)/j^h for h≥0. To see this, a_1=2A/j and a_2=2A repeat. The two-step partial quotient matrix has determinant 1 and trace a_1a_2+2=4A²/j+2, so both numerator and denominator along the relevant even-index subsequence obey the scalar recurrence with this trace and determinant. Multiplication by ε=(A+√M)^2/j has exactly the same trace and determinant, and the first two pairs are (A,1) and (4A³/j+3A,4A²/j+1) by direct expansion or continued fraction. Thus the sequences agree.

For rational part x, the integer S=x/A is odd. When j=1, its binomial expression is the sum over i=0,...,h of binom(2h+1,2i) A^(2h−2i)M^i; if A is odd only i=0 contributes modulo 2 since M is even, and if A even only the last term contributes. When j=2, M=2(2^n+1)/Q²≡2 mod 4 forces even A, and the expression includes denominator 2^h. The term with i<h has 2-adic valuation at least (2h−2i)+i−h=h−i≥1, whereas i=h is odd since v_2(M)=1. For h≥1 we have x/A>1, so x cannot be a power of 2. The h=0 case has Q=1. Hence all substantive j|4A cases are excluded for b=2, c=1 too.

The table uses an even full repeat, not necessarily the minimal continued-fraction period. At j=1, for instance, its two entries repeat a one-entry period; likewise j=4,s=1,A odd has a doubled length-five period. This choice is intentional to preserve the odd-index norm signs. Exact recurrence comparison across all 13,300 nonsquare instances with A<500, j|4A and M>100 found no differences from the displayed lists.

## Broader small-regulator exclusions for the fixed shift +3

Write 2^n+3 = D y², D squarefree. Put e=n mod 2, E=2^e D, k=ceil(n/2), x=2^k, c=3·2^e. Then x²−E y²=−c. For n≥3, D≡3 mod 8 and 3∤D, so E>1. Let R be the logarithm of the smallest totally positive norm-one unit ε>1 of F=Q(√E); it is at most twice the standard regulator. Set α=x+y√E and choose j=floor(log(α/√c)/R), η=α ε^(−j). Then √c≤η<√c ε, η is integral, its conjugate is −c/η, and 2h(η)≤R+O(1). Also 2h(ε)=R. Since R is bounded below absolutely, j=O(n), and
0<η ε^j 2^(−k−1)−1 = c/(2xα) ≍2^(−n).
Apply Matveev over the real quadratic field to the at-most-three generators η, ε, 2, dropping zero exponents or generators equal to 1, to obtain n ≪ (R+1)² log(2n). The dependence is absolute for +3. Use the explicit real logarithm bound in [Matveev II](https://www.mathnet.ru/links/5646f8921f46364ead641a660a874d86/im314_eng.pdf). The elementary class formula gives h(F)R ≪ √D log(2D), so additionally n h(F)^2 ≪ D log²(2D) log(2n), but the unconditional magnitude D ≫ n/log³ n alone is weaker than the public result.

For any integer Q with Q² | 2^n+3, let m=(2^n+3)/Q² and M=2^e m. Its squarefree part is E, so if A²−M B²=l≠0 with A,B positive integers and l | 2AB and l | 2A², then (A+B√M)²/|l| is an integral norm-one unit (>1) in Q(√E). Thus R≪log(2+A+B√M) (for unit powers positivity follows from both squared embeddings). In particular, for either parity, if M=A²+j with nonzero j|2A, we have B=1, l=−j and R≪log(2M) provided A²≤2M, which holds for all sufficiently large A since |j|≤2A. Consequently all sufficiently large n have NO such m below exp(c_* √(n/log n)), with a suitable effective absolute c_*>0. This excludes actual ordinary and Wieferich square owners throughout these cofactor slices, well beyond the universal polynomial cofactor cutoff. The continued-fraction theorem above is stronger when j|4A. The logarithm bound also applies outside that family, to any displayed integral Pell certificate with log(2+A+B√M)=o(√(n/log n)). Note parity: m is odd, M=m for n even and M=2m for n odd. Degrees and generators do not depend on primality of Q; this is genuinely a pointwise structured tail restriction.

## In the published characteristic field, the dyadic class satisfies an exact congruence

Use K=Q(√(3D)), which differs from F. The fundamental discriminant is 3D≡1 mod 8, so 2 splits; 3 is ramified, 3∤D. With ξ=(3+y√(3D))/2, its absolute norm is 3·2^(n−2), its odd trace is 3, and exactly one dyadic ideal P divides it. It follows that (ξ)=Q_3 P^(n−2). In the ordinary class group, [P]^(n−2)=[Q_3] has order at most two, so t=ord([P]) | 2(n−2). If n is odd and t≤2, [P]=[Q_3]. The published reduced logarithm-lattice argument gives n≪tR_K; this is not a new use of the Baker estimate. Since any nontrivial norm ±1 real quadratic integral unit has R_K≫log(2D) (its two conjugates' difference has absolute value at least √(3D)), the formula h_K R_K ≪√D log(2D) gives t≤h_K≪√D.

For n−2 odd prime, or more generally P^−(n−2)>C√D with suitable absolute C, we therefore have t≤2. This includes every n−2 prime row with D=o(n²). On these rows R_K≫n and h_K≪ √D log(2D)/n. In particular near the uniform scale D≤A n²/log² n, the ordinary class number is O_A(1), and Q_3 equals P in the class group (both principal, or both the same nontrivial class of order 2). Genus theory also bounds omega(D), already known without the n−2 prime assumption through the published stronger inequality. For n−2 not rough, preserve exact relation t|2(n−2) and h_K≪t√D log(2D)/n. These conditions apply to a small actual cofactor m because D≤m. No known counting result for the surviving small-h, large-regulator fields is asserted.

## The particular near-identity S-unit is primitive in K×, not merely on an approximate ray

For η_K=−ξ/\bar ξ we have η_K=ξ²/(3·2^(n−2)), η_K>1 and |logη_K|≍2^(−n/2). It is not a square in K: this would require √(3·2^(n−2))∈K, hence D=1 (even n) or D=2 (odd n), contrary to D≡3 mod 8. Suppose η_K=θ^g with odd prime g≥3; after choosing the fixed positive embedding, θ>1 and N_{K/Q}θ=1. The ideal valuations of θ are ±u for u=(n−2)/g at P and its conjugate, zero elsewhere. Thus 2^u θ is integral and θ+θ^−1 is rational with denominator dividing 2^u. As it is >2, θ+θ^−1−2≥2^−u, yielding |log θ|≫2^(−u/2). But |log θ|=|logη_K|/g≪2^(−n/2)/g, a contradiction, since by the exact trace identity η_K+η_K^(−1)−2=3·2^(2−n), monotonicity gives 2^(−u)≤3·2^(2−n), impossible for n≥5 and u≤(n−2)/3. For n=3,4 no odd prime g divides n−2. Excluding squares and odd prime powers excludes every proper power. Hence its coordinates are primitive in every multiplicative lattice basis containing η_K (take the totally positive norm-one dyadic S-unit group for example). This is a true obstruction to counting proportional lattice vectors as independent phases, not a count of how many fields admit one primitive near-identity vector.


For primes p not dividing 6D, the quotient η_K satisfies v_𝔭(η_K+1)=v_p(y) at every prime above p, since η_K+1=(\bar ξ−ξ)/\bar ξ and √(3D) and \bar ξ are local units. This identifies the depth of the order-two specialization but gives no estimate for its frequency across primes or fields.
