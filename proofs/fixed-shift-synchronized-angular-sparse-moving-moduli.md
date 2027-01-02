# Actual synchronized angular congruences at fixed shifted powers and sparse moving moduli

2 January 2027. Supplement to the audited simultaneous base-adic angular note. The +3 depth-two coordinate-cone proof already treated special synchronized divisors of rotated coordinates and 2^m±1. Here the same actual ideal division works for every signed fixed b,c (including common factors), arbitrary ideal classes and even depths, an arbitrary fixed rational angular target, and a prime-norm count with SPARSE MOVING moduli. No generic occurrence of synchronizing divisors is assumed.

## 1. An arbitrary fixed target direction

Retain the exact setup of the general angular theorem: n=2m+eps, N=b^n+c, nonsplit fixed quadratic color E=Q(s), s²=−b^eps c, alpha=b^(m+eps)+s. For exterior p∤2bc with p^e|N at even e>=2 take oriented ideal P, fixed inverse-class J of norm kappa coprime b, balanced pi=A+B omega generating PJ, and f=C+D omega∈J. Put beta=alpha(f/pi)^e integral, Delta=AD−BC, Z=pi bar f/(bar pi f). For imaginary E let F=|Norm f|/kappa, for real use both embedding absolute values of f<=H; either field can use H. Norm beta=b^eps N(F/p)^e and |sigma_i pi|≍_b,c sqrt p.

Fix coprime integers u,v with v>=1 for which gamma=u+v s has nonzero norm (the angular target is r=u/v). Consider the integral rational coordinate
    I=(beta bar gamma−bar beta gamma)/(omega−bar omega).
This is an integer because beta bar gamma is integral, and in basis 1,omega its anti-conjugate difference is the integer second coordinate times omega−bar omega.

I cannot vanish on sufficiently large actual rows, even for moving p,f with e even. If I=0 then beta/gamma∈Q, so Norm beta/Norm gamma is a rational square. If Norm gamma<0 this contradicts Norm beta>0. Otherwise, as e even, N has the fixed rational squareclass T=Norm gamma/b^eps, say N=T y² with rational y. Such n are finite by the classical fixed S-unit equation: x=y sqrt(T) lies in a fixed number field, x²=N so is integral, and (x−sqrt c)(x+sqrt c)=b^n. Both factors are nonzero integral S-units above the fixed primes dividing b; their difference is 2sqrt c, fixed nonzero. Enlarge S by its fixed prime divisors and normalize the two factors by their difference. The S-unit theorem gives finitely many x, hence n. This works for signed c with the fixed field also containing sqrt(c). Thus fixed target nonvanishing does not require small cofactor, prime norm exact depth, or any class hypothesis beyond the oriented division.

## 2. Synchronized ordinary or high-depth congruences

Let M be any positive integer with
    gcd(M, 2bc·v·kappa·p·Norm f·Norm gamma·disc(E))=1,
    M | (v b^(m+eps)−u),      M | Delta.
Signs in the gcd may be replaced by absolute values. At any prime l|M, alpha and gamma are local units because v alpha≡gamma mod l and v is a unit and Norm gamma is prime to l. Pi and f are local units by the other coprimality assumptions, as is omega−bar omega. We have exact ratio identity
    (beta/bar beta)/(gamma/bar gamma)
        = ((alpha/bar alpha)/(gamma/bar gamma)) Z^(−e).
The first factor differs from 1 by 2s(u−v b^(m+eps))/(bar alpha gamma), and the angular factor Z−1 has numerator −Delta(omega−bar omega). All the denominators and fixed multipliers are local units. Therefore at every place above l the first difference has valuation v_l(v b^(m+eps)−u) and the second t_l=v_l(Delta)>=1. Since l odd, ordinary LTE gives v_l(Z^e−1)=t_l+v_l(e); it would suffice to assume these latter depths ≥v_l(M), even if Delta is divisible by less of an e-part. Consequently
    v_l(I)>=min(v_l(v b^(m+eps)−u), t_l+v_l(e))>=v_l(M),
with equality in the first bound whenever its two valuations differ. Thus M|I and |I|>=M.

The archimedean bound is |I|<<_(b,c,r,e) sqrt(N) H^e p^(−e/2) if f has both embedding absolute values <=H, using balanced pi. For imaginary E sharpen this to O_(b,c,r)(sqrt N (F/p)^(e/2)) by exact norms. This proves
    p^e M² <<_(b,c,r,e) N H^(2e)
or the corresponding imaginary p^e M² <<_(b,c,r) N F^e. Products of all synchronizing prime powers occur in ONE exact coordinate. This includes very large smooth or powerful angular divisors at arbitrary exterior primes, not just dyadic/base-adic contact. The target r is fixed (or a fixed finite menu); no moving-height uniform nonvanishing claim.

## 3. Actual moderate prime sector for sparse moving synchronized moduli

Let n∈[X,2X], ordinary actual p∈[P0,2P0], P0>X, so at most one row per p. Let fixed menu directions have archimedean bound H<=P0^theta, theta<1/2, and consider a modulus catalogue E=E_X with
    # {M∈E : M<=T} <= K_X T^tau       (1<=T<=C sqrt(P0) H), 0<=tau<1.
Restrict to M>=P0^sigma, satisfying the exact synchronized conditions above. The catalogue may depend on X but not the unknown p unless replaced by an explicit union of that size. Since F<<H²<p for sufficiently large P0 and p∤kappa, Delta cannot vanish by the norm-ratio square argument. The congruence thus automatically implies M<=|Delta|<<sqrt(P0)H.

For each fixed f,M, gcd(C,D,M)=1 because Norm f is prime to M; the angular condition puts (A,B) in an index-M lattice. The prime-norm lattice estimate of the companion theorem §5 gives O_(b,c)(1+P0/M) possible generators. This count uses the actual prime norm kappa p to remove the entire boundary square-root loss. Summing over M in the catalogue by dyadic decomposition gives, for each direction,
    O_(b,c,tau)( K_X (sqrt(P0) H)^tau + K_X P0·P0^(−sigma(1−tau)) ).
Indeed the first term counts the candidate moduli, and the reciprocal sum over M>=P0^sigma is O(K_X P0^(−sigma(1−tau))) for tau<1. Physical ordinary uniqueness then converts prime counts to actual row incidence counts. In particular taking ALL f of embedding size <=H costs only O_(b,c)(H²) directions across finitely many classes/colors.

For K_X=X^o(1), P0=X^a (a>1), this gives power-saving (and hence relative-density-zero among prime exponent rows) whenever
    a(2theta+(1/2+theta)tau)<1,
    a(1+2theta−sigma(1−tau))<1.
As a concrete sector, squarefull moduli have tau=1/2 by writing M=u²v³ with v squarefree (sum v^(−3/2) converges). Then for synchronized contacts with sigma close to the maximal possible 1/2+theta, a(3/4+3theta/2)<1 gives a strict nonempty range after taking sigma slightly below that maximum; the other inequality is weaker at theta<1/2. For fixed directions (theta=0) this covers every a<4/3 with sufficiently deep squarefull synchronization. A fixed finite prime support has tau=0 and K_X=X^o(1), reproducing the stronger fixed-base contact count. Neither class assumes any distribution of p in quadratic norm forms.

This is a further actual high ordinary structured singleton exclusion for synchronized moving moduli, not an estimate on arbitrary angular approximability or a proof of fixed-shift squarefree infinitude.
