# Repeated-prime composite divisors of shifted factorials

This is an unconditional count for actual nonsquarefree composite moduli in the setting of Erdős #1073, with signed polynomial shifts. It is not a count of the number of indices n for which n!+c has a square divisor. In particular, the bound is weaker than the trivial bound for moduli d=p² alone; fixed-shift squarefree infinitude remains open.

## Theorem

Fix a nonzero integer polynomial f, degree D. For k>=2 fixed let R_{f,k}(x) count integers d<=x for which some integer n>=1 satisfies n!+f(n) != 0, P^-(d)>n, d | n!+f(n), and q^k | d for some prime q. Then, with S(x)=sqrt(log x loglog x),

R_{f,k}(x) <= x exp(-(C_k-o(1)) S(x)),

where C_2=sqrt(3/2), and C_k=2 sqrt(k-5/3) for k>=3. The implied asymptotic threshold may depend on f,k and the positive error in the exponent.

For a fixed signed nonzero integer c, this applies in particular to d coprime to c dividing n!+c (zero rows excluded), since such d cannot have a prime factor <=n. For c=1 this counts all nonsquarefree moduli in #1073.

## 1. Actual ordinary witness count

Fix p and let g_f(p) count n with 1<=n<p and n!+f(n)=0 mod p. If f is identically zero mod p, this set is empty. Otherwise let its reduced degree be d0<=D. Consecutive hits n,n+h imply

f(n) P_h(n) - f(n+h)=0 mod p,
P_h(X)=product_{j=1}^h(X+j).

The polynomial on the left is nonzero of degree d0+h because P_h is monic and h>=1. For each h<=H, at most D+h starting rows occur. The number of gaps h>H is at most p/H. Hence g_f(p)<=1+p/H+DH+H(H+1)/2, and H=floor(p^(1/3)) gives g_f(p)=O_D(p^(2/3)). This is the usual Stewart gap argument, extended to fixed polynomial shifts.

## 2. Exact rough divisor bound for one row

Fix n, F=|n!+f(n)| nonzero. Its primes greater than n have count at most O_f(n), since log F<= n log n+O_f(1) for large n. Let 0<delta<=1/10, s=1-delta. If d=q^k e divides F and P^-(d)>n, then e is a rough divisor of F, permitting repeated factors. By Rankin,

# {such e<=x/q^k} <= (x/q^k)^s product_{p|F,p>n}(1-p^{-s})^{-1}.

The product may overcount allowable p-exponents, which is harmless. The logarithm is at most O(sum_{p|F,p>n} p^{-s}). Uniformly for n<=Z with delta loglog Z=o(1), it satisfies

log product <= O_f(1 + Z^delta loglog(3Z)/log(3Z)).

Proof: for n<=exp(1/delta), crude O(n) prime count gives O(n^delta)=O(1), with finite n absorbed in the constant. Otherwise split p in (n,n log n] and p>n log n. Chebyshev pi(u)<<u/logu and partial summation imply
sum_{n<p<=n log n} 1/p << loglog n/log n.
Multiplying by (n log n)^delta << n^delta, as delta loglog n=o(1), bounds the first contribution. The second is O(n)*(n log n)^(-s) << n^delta/log n. For log n>=1/delta, the function e^(delta t)/t increases in t and log t increases, so take n=Z. This proves the uniform claim.

## 3. Repeated prime q in logarithmic range

Let L=log x, S=sqrt(L log L), and eta>0 small fixed. First take q in [exp(t),exp(t+1)) with eta S<=t<=A S, where A>eta is any fixed constant. Use
delta=(1-epsilon) log L/t, s=1-delta,
with fixed small 0<epsilon<1. Here delta<1/10 and delta loglog Z=o(1) uniformly for Z=exp(t+1). Also
Z^delta loglog(3Z)/log(3Z) = O(L^(1-epsilon) log L/S) = o(S).
Since q>n, the total for this log stratum, allowing repetitions of d and overcounted witnesses, is

<= O_f( exp(t) exp(2t/3) x^s exp(-ks t) exp(o(S)) )
= x exp(-[(1-epsilon)/a+(k-5/3)a-o(1)]S),

where a=t/S; the O(k delta t)=O_k(log L) factor is within o(S). The q-count used here is merely <=exp(t+1), no PNT required. Number of t-strata O(S) costs exp(o(S)).

For q<exp(eta S), take delta=(1-epsilon)log L/(eta S), Z=exp(eta S). The same Euler bound is exp(o(S)); exact sum over q with g_f(q) gives sum_q q^(2/3-ks)=O_k(1), since eventually s>9/10. Thus this small-q contribution is at most x exp(-((1-epsilon)/eta-o(1))S).

For q>=exp(A S), forget all factorial restrictions: sum_{q>=Y} floor(x/q^k) <= x sum_{j>=Y} j^(-k) <<_k x exp(-(k-1) A S). For floor endpoints assume Y>=2.

## 4. Optimization

For k=2, choose A=sqrt(3/2). For sufficiently small epsilon the function (1-epsilon)/a+a/3 is decreasing for eta<=a<=A (derivative -(1-epsilon)/a²+1/3<0). Its value at A is A-epsilon/A. The large-q exponent is A, and eta sufficiently small handles small q. Let epsilon->0.

For k>=3, AM-GM gives (1-epsilon)/a+(k-5/3)a >=2 sqrt((1-epsilon)(k-5/3)) for all a>0. Choose A>=2sqrt(k-5/3)/(k-1), eta sufficiently small. Let epsilon->0. This proves the theorem.

## 5. Attribution and limits

The ordinary mod-p witness bound is Stewart's gap bound, cited in https://erdosproblemaday.com/submission/xwnxwp and Garaev–Luca–Shparlinski (Trans. Amer. Math. Soc. 356 (2004), Theorem 12). The author submission by Juan Rusakiewicz (Dec 21, 2026; AI-assisted, not peer-reviewed) gives A(x)<= (0.592551...+o(1)) x/log x for all composite moduli of n!+1. Its counting lemma pivots on the least prime and a fixed number of prime factors. The present bound isolates repeated primes and applies a Rankin estimate to the remaining actual rough-divisor inventory; its stretched-exponential improvement applies only to this subfamily. The weaker earlier x/sqrt(log x loglog x) bound for all composite moduli was already obtained by B. Jain (Zenodo 25141004, Dec 12, 2026), so not novel here.

This theorem provides no nontrivial bound on the prime square moduli d=q² alone, and does not imply a rarity estimate for true square owners among polynomial ranges q between n and n^K. Neither the fixed-shift question of #1102 nor the subpolynomial bound requested by #1073 follows.

## 6. Weighted reciprocal thinness

For every real b<C_k, the sum of exp(b√(log d loglog d))/d over the moduli counted by R_{f,k} converges (ignore d≤e). Indeed, choose b<c<C_k and use partial summation with the proven bound R(t)≤t exp(−c√(log t loglog t)) for sufficiently large t. The derivative of the weight is O(exp(b√(log t loglog t))/t²) in absolute value; the integral reduces by u=log t to an integrable exp(−(c−b)√(u log u)). In particular all logarithmic-power reciprocal moments converge. The bound remains only for moduli with a repeated prime.

## 7. A power saving when the number of distinct prime factors is fixed

Fix j≥2 distinct prime factors and k≥2. For repeated prime q≤Y, there are O_D(q^(2/3)) possible witness rows n<q, each has O_f(q) eligible rough prime factors, and the other j−1 primes can be chosen in O_f(q^(j−1)) ways. Each exponent is O(log x), so for all exponent patterns the total is O_{f,j}((log x)^j Y^(j+2/3)). If the total number of prime factors counted with multiplicity is bounded, the logarithmic factor can be removed. For q>Y the unrestricted multiple count is O_k(x/Y^(k−1)). Taking Y=x^(1/(j+k−1/3)) gives O_{f,j,k,ε}(x^((j+2/3)/(j+k−1/3)+ε)), with ε removable for bounded total multiplicity. For instance the actual moduli of shape q²q' with distinct primes admit O_f(x^(8/11)). For a single prime power the trivial count is stronger. This argument does not give a power saving uniform in j.
