# S-unit multiplicity removes the second-base ratio restriction in binary exponential power-kernel sieve

2 January 2027. Companion to the actual smooth-predecessor large-sieve kernel theorem. The earlier elementary common-row normalization needed d<b^(1−1/m) for fixed depth m. A two-root S-unit argument replaces it and removes this restriction for any fixed distinct positive integer bases.

## Statement
Fix integers b>d>=1, a>0, c!=0, and fixed m>=2. For every fixed δ<(1−β0)/(1+β0), β0=15/(32 sqrt(e)), the integer and prime exponent density-one m-power-free-kernel lower bound >n^(1+δ) and the power-saving exceptional prime-root count in the existing binary exponential theorem hold for u_n=a b^n+c d^n, with NO base-ratio restriction. The same conclusions hold for squares. As before this does not assert full m-power-freeness or squarefreeness.

## Uniform multiplicity lemma
For any fixed positive integer A, count solutions u_n=A x^m with positive integer x and n>=1. Partition by r=n mod m, n=mk+r with 0<=r<m. Let alpha=(A^(m−1) a b^r)^(1/m), choose a primitive mth root of unity zeta, and set K=Q(alpha,zeta). Its degree is bounded solely in terms of m, at most m phi(m). For 0<=j<m put
    U_j=A x−zeta^j alpha b^k.
All are algebraic integers. Their product is
    prod_j U_j=A^m x^m−A^(m−1)a b^n=A^(m−1)c d^n !=0.
Thus they are S-units in K, where S consists of the archimedean places and primes above the rational primes dividing Aabcdm. Their differences U_1−U_0=(1−zeta)alpha b^k are also S-units: alpha has support on Aab, and the norm of 1−zeta is supported on m. The cardinality of S is O_m(1+omega(Aabcdm)). Consequently
    U_1/(U_1−U_0) + (−U_0)/(U_1−U_0)=1
is a solution of the two-variable S-unit equation in a field of bounded degree and with |S| bounded as stated. Use the uniform Evertse bound for two-variable unit equations (or Evertse–Schlickewei–Schmidt for the nondegenerate equation in a multiplicative subgroup of bounded rank): the number of solutions is at most exp(O_m(|S|+1)), independent of the choice of A or field discriminant. There are no degenerate solutions since both terms are nonzero and sum to 1.

Each solution determines the ratio U_0/(U_1−U_0), hence determines x/b^k exactly by the displayed definitions and fixed alpha,zeta,A. Substituting into u_n=A x^m and dividing by b^(mk) then determines (d/b)^(mk) uniquely:
    A (x/b^k)^m−a b^r = c d^r (d/b)^(mk).
The right side is nonzero and the map k to (d/b)^(mk) is injective because b>d. Hence at most one k per S-unit solution. Summing over m residues gives exp(O_{a,b,c,d,m}(1+omega(A))) possible integer exponents n, even without an upper bound on n. For A<=X^C, the elementary maximal order omega(A)=O(log X/loglog X) makes this X^o(1) uniformly; bounded A is included.

## Sieve application
Use exactly the dyadic palette and common exponent modulus of the previous binary exponential large-sieve theorem: fixed α>1, β>β0 with αβ<1 and δ<(α−1)/(α+1), Q=(log X)^α, palette q in (Q,2Q] with Q^β-smooth predecessor and q≡1 mod m from the fixed-modulus smooth-shifted-prime theorem (ordinary Lichtman for m=2). Discard q|abcd. The modulus M formed by all prime powers up to 2Q supported on primes <=Q^β has log M=o(log X). Each exponent residue class fixes u_n mod q. For prime roots with A<= (2X)^(1+δ), p>2Q; cofactor residues allowed at each palette q are either the zero class, or one coset of the subgroup of mth powers. The arithmetic large sieve gives at most X^((1+δ)(α+1)/(2α)+o(1)) possible A per exponent residue. The lemma just proved bounds every A by X^o(1) exponents (indeed globally), so the same count after sum over M remains power-saving. No near-root normalization or small second-base assumption is used. For arbitrary roots discard bad-zero exponents sharing >=3t/4 palette zeros. Two bad-zero exponents share >=t/2 genuine primes dividing b^gap−d^gap, so their gap exceeds t log Q/(2 log b). They number O(X/(log X)^(α−o(1)))=o(X/log X). On retained exponents the nonzero subpalette gives automatic unit roots and the same sieve with t/4 primes. Thus arbitrary integer and prime exponent density-one kernel lower bounds follow.

The new multiplicity lemma is a standard S-unit method; no priority claim is made. The earlier narrow-window proof is elementary apart from the sieve inputs; this removes its base-ratio restriction using the additional named uniform S-unit theorem. The full fixed-shift Erdős problem remains unresolved.

Named uniform input: Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals of Mathematics 155 (2002), 807–836, Theorem 1.1, https://annals.math.princeton.edu/2002/155-3/p04 (also https://arxiv.org/abs/math/0409604). In the application the subgroup is the square of the S-unit group, rank at most 2|S|; the theorem's bound is exponential in the rank for two variables, giving exactly the uniformity used above.
