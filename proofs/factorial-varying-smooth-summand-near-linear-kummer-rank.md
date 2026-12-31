# Large automatic Kummer banks from varying smooth summands at a genuine factorial square owner

31 December 2026. AI-assisted research note checked by a separate AI reviewer. Direct actual-owner constraints, not an exclusion of an arbitrary isolated square divisor. Extends the same-d power-transform family by using many different d. It gives near-linear rank for the linear p band and sqrt-scale rank throughout a larger polynomial band. Both signs of the shift, and every fixed prime Kummer exponent.

Fix nonzero integer c, s=sign(c), F=n!/|c|, and an actual prime p>n with p²|F+s. Let ell>=2 be a fixed prime. Given positive integers A,d with A≡−d² mod p² and p∤d, suppose A^ell|F. Define the actual transform
    M(A,d;ell)=[d^(2ell) F/A^ell + (−1)^ell s]/p².
It is an integer since d^(2ell) F/A^ell≡−(−1)^ell s mod p². All instances below have A,d of polynomial height and F enormous, so M>0.

## 1. General varying-transform rank lemma

Suppose we have K such pairs (A_i,d_i), all of polynomial height n^{O(1)}, with distinct positive ratios A_i/d_i². Put D0=lcm_i d_i. If
    K [log n + log D0] = o(n log n),
then their actual positive M(A_i,d_i;ell) have rank ≥K−1 in Q_{>0}^×/Q_{>0}^{×ell}. For ell=2 and c<0 there is full rank if each F/A_i² is divisible by 3.

Proof. Let e_i∈{0,...,ell−1} be a nonempty hypothetical relation with t=sum e_i≡0 mod ell. Set epsilon=(−1)^ell s and
    P(T)=product_i(d_i^(2ell) T+epsilon A_i^ell)^(e_i).
The identity P(F)=p^(2t) product_i A_i^(ell e_i) product_i M_i^(e_i) shows P(F) is a positive integer ell-th power. The polynomial has degree t, leading coefficient B^ell for B=product_i d_i^(2e_i), and distinct roots −epsilon(A_i/d_i²)^ell with multiplicities e_i in 1,...,ell−1. Thus it is not an ell-th power in Q[T].

For u_i=epsilon A_i^ell/d_i^(2ell), W=max(1,max|u_i|)=n^{O_ell(1)}, choose
    G(z)=product_i(1+u_i z)^(e_i/ell)=sum_j c_j z^j, G(0)=1,
    k=t/ell<=K.
Cauchy's estimate on |z|=1/(2W) yields |c_j|<=(3/2)^k(2W)^j. The binomial coefficient expansion gives a common denominator of ell^j j! D0^(2ell j) for c_j: denominators of each coefficient term divide ell^(sum j_i) product j_i! D0^(2ell sum j_i), and product j_i! divides j!. (Only indices e_i>0 need be considered.)

The truncated root Q(T)=B sum_{j=0}^k c_j T^(k−j) has common denominator L=ell^k k! D0^(2ell k), of logarithm O_ell(K(log K+log D0)). The assumed condition also controls K log K since K polynomial height in the applications; more generally the stated condition implies K=o(n), or K<=o(n logn/logn), so log K=O(log n). The cleared coefficient sum of LQ similarly has logarithm O_ell(K(log n+log D0))=o(log F). For large F, Taylor's tail gives
    |P(F)^(1/ell)−Q(F)| <= 2B (3/2)^k(2W)^(k+1)/F = F^(−1+o(1)) < 1/L,
using positivity of all factors at F. Thus an integer ell-th root forces equality. The nonzero integral polynomial L^ell(P−Q^ell) has coefficient height exp(O_ell(K(log n+log D0)))=F^o(1) by elementary product bounds; it cannot vanish at F by Cauchy's root bound. This contradiction excludes all nonzero relation vectors in the codimension-one hyperplane t≡0 mod ell. Hence relation space has dimension at most one. For ell=2,c<0, each M_i≡−1/p² mod3 if F/A_i² divisible by3. Odd subsets are nonsquare mod3 and the relation space is zero. No assumptions on factorization of the M_i themselves enter.

## 2. Near-linear ranks in the actual linear p band

Fix 0<beta<1 and suppose n<p<=2n−n^beta. Then at every such actual owner and for every fixed prime ell, the forced M_i inventory has rank >>_{c,beta,ell} n^beta. For ell=2,c<0 the selected family is fully independent. In particular for p<=(2−epsilon)n, each fixed beta<1 is permitted. This substantially strengthens the former logarithmic automatic-transform rank for this band.

Choose distinct fixed odd primes r1,r2>ell (also larger than all prime factors of fixed c if useful). Set H=floor(n^beta). Seek odd d with 1<=d<=H and
    a=(p−d)/2 ≡0 mod r1,   b=(p+d)/2 ≡0 mod r2.
CRT defines one residue class for d modulo L0=2r1r2, which is a unit class for large n because p is coprime to 2r1r2. Both a,b are positive <=n from H<=2n−p, and gcd(a,b)=1 since a+b=p prime. Set A_d=4ab=p²−d².

For each such d, A_d^ell divides F. Indeed if q divides ab but is not one of the fixed primes dividing 2r1r2c, it divides exactly one summand u (a or b). If e=v_q(u)>=1, then r_i q^e<=u<=n for that summand's fixed divisor r_i. Hence v_q(n!)>=floor(n/q)>=r_i q^(e−1)>=ell e (q^(e−1)>=e). At every prime dividing the fixed integer 2r1r2c, the factorial valuation is >>_q n, whereas removal of A_d^ell and |c| costs O_ell,c(log n). This proves divisibility and in particular preserves the 3-adic factor in F/A_d^ell for fixed ell. Also A_d≡−d² modp², and p∤d as 0<d<p.

Choose any fixed 0<gamma<min(beta,1−beta), and take only d with largest prime factor <=n^gamma. There are >>H such d in the required unit progression. To avoid needing a uniform AP smooth-count theorem, simply use classical Dickman smoothness for t<=H/L0 with P+(t)<=n^gamma and gcd(t,L0)=1. Ordinary fixed-ratio Dickman asymptotics plus finite Möbius inversion give a positive proportion of these t: for each fixed divisor v|L0, multiples of v correspond to Psi(H/(L0 v),n^gamma), and the Dickman parameter tends to beta/gamma independently of v. Some unit class u mod L0 has >>H such t. Multiplying that class by the fixed positive representative <=L0 of the desired class times u^(−1) sends it injectively to eligible d<=H, still n^gamma-smooth for large n. The constants are uniform over the finitely many p residue classes.

Let these eligible d index the family of K>>H transforms. Their ratios A_d/d²=p²/d²−1 are strictly decreasing in d, hence distinct. D0=lcm of their d has logarithm at most pi(n^gamma)log H=O(n^gamma logn), because every prime dividing any d is <=n^gamma and each maximal prime-power contribution is <=log H. Thus
    K(log n+log D0)=O(n^(beta+gamma)logn)=o(n logn).
Apply the general rank lemma. For ell=2,c<0 all F/A_d² contain 3, so full rank holds. Every transform here is forced by the actual prime-square owner, no additional profile restriction.

## 3. Square-root-scale ranks uniformly at higher polynomial p

Write alpha=4/(9 sqrt(e)), Balog's classical binary smooth-summand exponent. Fix
    C<1/alpha−1=9 sqrt(e)/4−1≈2.7096
(with C>=1 to have a nonempty p range), and suppose n<p<=n^C is actual. For each fixed eta>0 with eta<1/2 and every fixed prime ell, the automatic M_i inventory has rank >=floor(n^(1/2−eta))−1, with full rank for ell=2,c<0. This improves the previous same-d family rank bound when its smoothness exponent delta is below 1/2.

Choose fixed B with
    max(1/2, C alpha/(1−alpha)) < B < 1/alpha−C.
Such B exists by C<1/alpha−1 and the upper endpoint >1. Choose alpha'>alpha sufficiently close to it that alpha'(B+C)<min(B,1), with a strict margin delta>0 from 1. For each distinct auxiliary prime k in [n^B,2n^B], apply Balog's theorem to the integer kp, obtaining a+b=kp, positive a,b, with
    P+(ab) <= (kp)^alpha' <= n^(1−delta) < min(k,p)
for all large n, by the chosen strict inequalities (shrink delta to absorb the factor 2). The literature input is Balog 1989, DOI 10.1007/BF01952060 as identified in factorial-smooth-summand-power-transform-family-1000; exact theorem also restated in Dimitrov–Vigneri–Attias Theorem 4, https://arxiv.org/pdf/1912.11546. We use only the classical bound, not any newer unverified smooth-summand improvement.

Put d_k=|a−b|>0 (kp odd) and A_k=(kp)^2−d_k²=4ab. Since neither k nor p divides ab, gcd(a,b)=1 and neither divides d_k (otherwise dividing 2a contradicts smoothness). In particular p∤d_k and A_k≡−d_k² modp². By fixed polynomial height and the n^(1−delta) smoothness, v_q(A_k)=O_C,B(logn), whereas v_q(n!)>=n^delta−1 at each q|A_k. Hence A_k^ell divides F and F/A_k^ell retains every prime <=n for fixed ell, including 3. The quantities M_k are genuine positive transforms.

Distinct auxiliary primes k give distinct reduced fractions d_k/k, since gcd(d_k,k)=1. Thus the ratios A_k/d_k²=(p/(d_k/k))²−1 are distinct. PNT provides >>n^B/logn auxiliary primes, so select K=floor(n^(1/2−eta)) of them. Their d_k have polynomial height, hence log D0<=sum log d_k=O_{B,C}(K log n). Thus K(log n+logD0)=O(K²log n)=o(nlogn). Apply the rank lemma.

These results are compatible with arbitrary initial p² owners because the transformed integers are enormous and need not share their prime factors with the original cofactor q0. They supply much stronger intrinsic Kummer constraints, but no upper bound on the number of owner rows.
