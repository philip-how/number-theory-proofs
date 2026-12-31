# Unrestricted polynomial cofactor exclusion on short exponent intervals by a smooth-predecessor quadratic-residue bank

31 December 2026. AI-assisted research on Erdős #1102. Partial result, no fixed-shift squarefree-infinitude closure.

## 1. Main theorem

Let b>=2 be a fixed integer and c!=0 a fixed integer. Put A_n=b^n+c for sufficiently large n, and write A_n=D_n y_n^2 with D_n positive squarefree (the parity kernel, not the radical). Let U_0=32 sqrt(e)/15 = 3.517... . For every fixed 0<τ<U_0, and every real θ with τ/U_0<θ<=1, there is, for every sufficiently large real N, an integer L=L(N)=N^{o(1)} and a fixed integer a>=0 (depending only on b,c) such that all but O(N^{θ-δ}) indices
 n∈[N,N+N^θ], n≡a mod L
satisfy D_n>N^τ, for some δ>0 depending only on the fixed parameters. In particular the good rows have relative density tending to 1 within this designed progression and interval, and there is at least one such row in every sufficiently late interval of this length. The modulus L is allowed to vary with N; no positive global natural density is claimed.

For every such good row, EVERY actual square divisor z^2|A_n has cofactor C=A_n/z^2>=D_n>N^τ, with no assumed sparsity, balancing, smoothness, or bounded degree profile for C. In particular for b=2,c=3, for every fixed τ<32 sqrt(e)/15 there are arbitrarily late rows, in fact rows with power-saving exponent gaps when τ<U_0, on which every actual prime-square owner satisfies p<sqrt((2^n+3)/N^τ). By allowing an arbitrarily small strict margin in τ the same bound can be expressed as p << 2^{n/2}/n^{τ/2}. This is an unrestricted top-end cofactor lower bound of polynomial degree >3, not an exclusion of all arbitrary singleton owners (intermediate or smaller p remain).

The analytic input is the quantitative theorem of Lichtman on shifted primes without large factors plus Heath-Brown's quadratic large sieve. Both are unconditional. Details and constants checked below.

## 2. Shifted-prime supply and the progression modulus

Choose real u<U_0 and α<1 with αu>τ/θ and αu>1. This is possible because τ/θ<U_0, and U_0>1. Let y=(log N)^α and X=y^u=(log N)^{αu}. Use Lichtman, Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors, arXiv:2211.09641, Theorem 1.1 (https://arxiv.org/abs/2211.09641). Its exact quantitative statement, for fixed nonzero a_0 and β>15/(32 sqrt(e)), is that there exists C>=1 with
 #{q prime: X<q<=2X, P^+(q-a_0)<=X^β} >> X/(log X)^C
for all sufficiently large X. Take a_0=1 and β=1/u>15/(32 sqrt(e)). Thus there is a bank of s>>X/(log X)^C odd primes q∈(X,2X] whose q-1 is y-smooth. (At this point a_0=1 is the shifted-prime theorem parameter, unrelated to the index residue a below.) In particular s=X^{1+o(1)} in the logarithmic sense log s=(1+o(1))log X; upper bound s<=2X suffices.

Set
 L=∏_{r<=y, r prime} r^{floor(log(2X)/log r)}.
Since q-1<=2X and all its prime factors <=y, every bank q has q-1|L. Also
 log L <= π(y) log(2X) << y (log X/log y) = O_u((log N)^α)=o(log N),
so L=N^{o(1)}. Choose any fixed a>=0 with K=b^a+c!=0 (can take a large fixed a making K positive). For n≡a mod L, Fermat gives A_n=b^n+c≡K mod each bank q, as q∤b for large N. Also q∤K and q odd for sufficiently large N, because K fixed nonzero and q→infinity. Thus q∤A_n, hence q∤D_n y_n, and
 (D_n/q)=(K/q)
for each bank prime q. Here symbols are Legendre symbols; both sides ±1. For plus3 choose a=0,K=4, so every D_n is a quadratic residue at every bank prime. The general K merely prescribes fixed signs and causes no loss in the character sum.

## 3. Quadratic large sieve estimates all admissible small parity kernels

Let Y=N^τ. Put t=floor(log Y/log(2X)), and let M be the set of products of t DISTINCT bank primes. For large N, t≥1 and t=o(s), since
 t=(τ/(αu)+o(1)) log N/loglog N,
 s=(log N)^{αu+o(1)}, αu>1.
By unique factorization, M consists of H=binom(s,t) distinct odd squarefree integers, all <=(2X)^t<=Y. The lower and upper binomial estimates (s/t)^t<=binom(s,t)<=(e s/t)^t give
 log H = t(log s-log t+O(1))
       = (τ(1-1/(αu))+o(1)) log N.
Indeed log s=(αu+o(1))loglog N and log t=(1+o(1))loglog N. Thus
 H=N^{τ(1-1/(αu))+o(1)}.
No multiplicity of products or growing-field constant is hidden in this estimate.

For every squarefree positive D<=Y satisfying all the prescribed bank signs above,
 S(D)=∑_{m∈M} (K/m)(D/m)=H
exactly, since symbols are multiplicative in the denominator and each factor sign matches. Jacobi symbol used for odd squarefree m. Apply quadratic reciprocity and Heath-Brown's quadratic large sieve, in the standard form
 ∑_{d<=D_0, d odd squarefree} |∑_{m<=M_0, m odd squarefree} a_m (m/d)|²
    <<_ε (D_0 M_0)^ε (D_0+M_0) ∑|a_m|²,
for every fixed ε>0. Primary reference: D.R. Heath-Brown, A mean value estimate for real character sums, Acta Arithmetica 72 (1995), 235-275, Theorem 1. A directly readable formulation is (1.1) in Gao and Zhao, Mean values of some Hecke characters, Acta Arith. 187.2 (2019), 125-140 (https://doi.org/10.4064/aa170827-9-3).

Details of reciprocity and even D: write D=2^e d with e∈{0,1} and d odd squarefree. Split d into its residue classes 1,3 mod4. Then for each of the at most four groups,
 (D/m)=(2/m)^e (-1)^{((d-1)/2)((m-1)/2)} (m/d).
For a fixed group the two extra factors depend only on m and are ±1; absorb them and the factor (K/m) into a_m, supported on M, with |a_m|=1 there. d<=Y and m<=Y, so D_0=M_0=Y in the inequality. Dropping the d mod4 restriction only enlarges the positive square sum. Summing over groups and dividing by H² gives
 # {D<=Y squarefree satisfying all bank signs} <<_ε Y^{1+2ε}/H
 = N^{τ/(αu)+2τε+o(1)}.
Since τ/(αu)<θ, choose fixed ε and δ>0 small such that τ/(αu)+2τε<θ-2δ. Then for all sufficiently large N this count is O(N^{θ-δ}). This is the key polynomial improvement over a mere count of multiplicative prime-support possibilities.

## 4. Transfer to actual rows: a uniform multiplicity bound

For fixed c,b, a common parity kernel can occur at most O_{b,c}(1) times among indices in [N,2N], for all sufficiently large N. Elementary proof: if two indices n<m of the same parity, with m=n+2h, satisfy A_n=D y² and A_m=D z², then
 D((b^h y)^2-z^2)=c(b^{2h}-1) ≠0.
For distinct positive integer u,v, |u²-v²|>=max(u,v), so the left side magnitude >=D z=sqrt(D A_m)>>sqrt D b^{m/2}. Right side <=|c| b^{m-n}. Therefore
 m > 2n+log_b D-O_{b,c}(1).
In particular same-parity repeats with n,m in [N,2N] are separated by at least N-O(1), giving <=2 occurrences for large N per parity, hence <=4 overall. In [N,N+N^θ] for θ<=1 the same estimate holds.

Every actual n in our progression with D_n<=Y yields one of the admissible small parity kernels counted in section 3. The per-kernel multiplicity bound gives O(N^{θ-δ}) exceptional rows. The progression contributes N^θ/L+O(1)=N^{θ-o(1)} rows, so the exceptional proportion tends to zero. This proves the theorem, including existence in every sufficiently large interval. For actual square divisor z²|A_n the maximal parity kernel divides its cofactor A_n/z², so the unrestricted cofactor exclusion follows immediately.

## 5. Scope and checks

The lower bound exponent can approach 32 sqrt(e)/15 using all currently invoked primary results, but the constant is inherited from the shifted-smooth-prime theorem; no conjectural improvement is used. A smaller exponent follows with the older Baker–Harman result, and even the elementary character second moment with Polya–Vinogradov gives a weaker polynomial gain without Heath-Brown, but the quadratic large sieve is essential for the stated full exponent. We do not rely on any newer unverified claims of smooth primes beyond Lichtman.

The bank modulus varies with N. The conclusion is relative density 1 in that thin, designed progression and short interval, not relative or natural density 1 among all n. The result eliminates large square divisors with cofactors below the stated polynomial thresholds, including arbitrary prime/smooth/dense squarefree kernels in that range. It leaves unrestricted the intermediate and smaller p² whose cofactors are larger, as well as the fixed-shift squarefree-infinitude goal. Ordinary versus Wieferich primes are not distinguished in this proof; the cofactor exclusion applies equally to either actual owner type.

AI-assisted partial research with an independent mathematical cross-check; no priority or external peer-review claim.

---

## Appendix: Density-one unrestricted polynomial parity-kernel lower bound in every sufficiently long exponent interval

31 December 2026. Stronger form of the smooth-predecessor residue-bank theorem. The progression restriction can be removed entirely. This is an unconditional partial result relying on Lichtman and Heath-Brown, not a resolution of either fixed-shift squarefree-infinitude case.

## 1. Theorem

Fix integer b>=2 and nonzero integer c. For all sufficiently large n write A_n=b^n+c=D_n y_n^2 with positive squarefree parity kernel D_n. Let U_0=32 sqrt(e)/15=3.517272... . For every 0<τ<U_0 and every real θ with τ/U_0<θ<=1, uniformly as N→∞,
 # {integer n∈[N,N+N^θ] : D_n<=n^τ} = o(N^θ).
In particular the set of n with D_n>n^τ has natural density one. The same holds with "there exists an actual square divisor z^2|A_n whose cofactor A_n/z^2<=n^τ" as the exceptional property, since D_n divides every such cofactor. For plus3, density-one rows (even inside each indicated short interval) have every actual prime-square owner p bounded by p<sqrt((2^n+3)/n^τ), excluding the entire top-end polynomial cofactor region below exponent 3.517..., without any sparsity or structural restriction on the cofactor.

A more quantitative version of the proof gives exceptional count O(N^θ/sqrt(loglog N)+N^{θ-δ}) for some δ>0 fixed, which suffices for the theorem.

## 2. Bank supply

Choose τ'>τ sufficiently close that τ'/θ<U_0. Choose fixed u<U_0 and α<1 with αu>max(τ'/θ,1). Put y=(log N)^α and X=y^u=(log N)^{αu}. By Lichtman, Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors, arXiv:2211.09641, Theorem 1.1 (https://arxiv.org/abs/2211.09641), for any fixed β>15/(32 sqrt(e)) there are >>X/(log X)^C primes q∈(X,2X] with P^+(q-1)<=X^β (all sufficiently large X, some fixed C). Take β=1/u. Let Q be the resulting bank, s=|Q|=X^{1+o(1)}, q-1 smooth up to y. All bank primes are odd and coprime to b for large N.

Set L=∏_{r<=y, r prime} r^{floor(log(2X)/log r)}. Every q-1 divides L, and log L<=π(y)log(2X)=O_u(y)=o(log N), so L=N^{o(1)}.

## 3. Almost all residue classes retain almost the entire bank

For each residue h modulo L, define Q_h={q∈Q: b^h+c not≡0 mod q}, and s_h=|Q_h|. This is well-defined because ord_q(b)|q-1|L. For any bank q, the congruence b^h+c≡0 mod q either has no solutions or one residue class modulo r_q=ord_q(b). Thus the proportion of h mod L with q excluded from Q_h is at most 1/r_q. The elementary order lower bound r_q>=log_b(q+1) follows from q|b^{r_q}-1. Since q>X, averaging gives
 (1/L)∑_{h mod L} (s-s_h) <<_b s/log X.
Call h good if s_h>=s(1-(log X)^(-1/2)). By Markov, the number of bad residue classes is O_b(L/sqrt(log X)). Every real interval [N,N+N^θ] therefore contains at most
 O_b((L/sqrt(log X))(N^θ/L+1)) = O_b(N^θ/sqrt(log X)+L)
indices of bad classes, which is o(N^θ) since L=N^{o(1)} and log X≈αu loglog N→infinity.

For n in a good residue h, each q∈Q_h is coprime to A_n (periodicity), so q∤D_n y_n and the prescribed sign
 (D_n/q)=(b^h+c / q)∈{+1,-1}
holds. The notation on the right is the Legendre symbol of b^h+c; its value is fixed by h and q, independent of which n in that residue is considered. We never need a restriction on signs for missing primes q∉Q_h.

## 4. Large-sieve count uniformly over retained bank and signs

Let Y=N^{τ'}, t=floor(log Y/log(2X)). Thus
 t=(τ'/(αu)+o(1)) log N/loglog N,
 s_h=(log N)^{αu+o(1)}
uniformly over good h, and t=o(s_h) because αu>1. Let M_h be all products of t distinct primes from Q_h; H_h=|M_h|=binom(s_h,t). They are distinct odd squarefree integers <=Y. Uniformly for good h, the inequalities (s_h/t)^t<=H_h<=(e s_h/t)^t give
 log H_h = (τ'(1-1/(αu))+o(1)) log N.
For any positive squarefree D<=Y whose signs match that class at every q∈Q_h,
 ∑_{m∈M_h} σ_h(m)(D/m)=H_h,
where σ_h(m)=∏_{q|m}( (b^h+c)/q ), a prescribed ±1; Jacobi symbol used for odd squarefree m.

Use the quadratic large sieve of D. R. Heath-Brown, A mean value estimate for real character sums, Acta Arithmetica 72 (1995), 235–275, Theorem 1, in the standard form
 ∑_{d<=D_0,d odd squarefree} |∑_{m<=M_0,m odd squarefree} a_m (m/d)|²
 <<_ε (D_0 M_0)^ε (D_0+M_0) ∑ |a_m|²
for any fixed ε>0. All D here are squarefree but may be even, so write D=2^e d with e∈{0,1}, d odd squarefree, and split d into classes 1,3 mod4. By reciprocity
 (D/m)=(2/m)^e (-1)^{((d-1)/2)((m-1)/2)} (m/d).
On each of at most four groups, absorb the factors depending only on m and σ_h(m) into a_m of modulus 1 on M_h and zero elsewhere; d<=Y and m<=Y. The bound holds uniformly for arbitrary coefficients and hence all good h. Dropping mod4 restrictions only enlarges the positive square sum. Dividing by H_h² and summing over the four groups yields
 # {D<=Y squarefree matching all signs of good h}
 <<_ε Y^{1+2ε}/H_h = N^{τ'/(αu)+2τ'ε+o(1)}
uniformly over good h.

Because τ'/(αu)<θ, choose fixed ε,δ>0 small enough that τ'/(αu)+2τ'ε<θ-3δ. For all large N the count is <=O(N^{θ-2δ}) per good class. Multiplying by the at most L=N^{o(1)} classes costs less than N^δ for large N, so the total number of (good residue class, admissible squarefree D<=Y) pairs is O(N^{θ-δ}).

## 5. Multiplicity of a kernel across indices

For fixed b,c each D occurs at at most four indices inside [N,2N] for all sufficiently large N. If two indices n<m of the same parity share D, write m=n+2h and D y²=A_n,D z²=A_m. Then
 D((b^h y)^2-z^2)=c(b^{2h}-1)≠0.
For distinct positive integers u,v, |u²-v²|>=max(u,v). Hence left magnitude >=D z=sqrt(D A_m)>>sqrt D b^{m/2}, right <=|c|b^{m-n}. Taking logs gives m>2n+log_b D-O_{b,c}(1), so m−n>=N-O(1) within [N,2N]. At most two occurrences per parity for large N, hence at most four overall.

Therefore every admissible (good h,D) counted by the large sieve corresponds to at most four actual indices in [N,N+N^θ] (subset of [N,2N]). The number of good-class rows with D_n<=Y=N^{τ'} is O(N^{θ-δ}). Bad-class rows were O(N^θ/sqrt(log X)+L). Since n<=2N and τ'>τ, eventually n^τ<=Y throughout interval. Combining both exceptional counts proves the theorem. Natural density follows by partition into dyadic intervals for θ=1 and summing the o(N) exceptions.

## 6. Conditional extension and exact scope

If the shifted-smooth-prime bound is available for every fixed smoothness exponent (rather than the unconditional Lichtman threshold), the proof works for arbitrary fixed τ>0 and arbitrary θ>0 up to 1. In particular it would imply density-one superpolynomial parity-kernel growth (for every fixed exponent, and by a diagonal choice some arbitrarily slow exponent function tending to infinity). One recent manuscript claims exactly the necessary prime supply: OpenAI, Weighted dilation graphs, smooth shifted primes and totient fibers (24 September 2026), Theorem 1.2, https://github.com/openai/math/tree/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026. It asserts x^{1-o(1)} primes p∈(2x,5x] with p-1 x^δ-smooth for every fixed δ>0, which suffices by replacing the bank's upper bound 2X by 5X and its size bound by X^{1-o(1)}. This dependency has not been independently audited in this investigation (see also arXiv:2610.15674 explicitly treating that manuscript as conditional). Therefore we keep this arbitrary-τ extension conditional on correctness of that preprint, distinct from the unconditional τ<32 sqrt(e)/15 theorem above.

Neither theorem excludes all arbitrary prime squares; even superpolynomial parity-kernel growth allows square divisors with exponentially sized cofactors. No fixed-shift squarefree-infinitude or full Erdős #1102 claim is made.

AI-assisted mathematical research; this is a partial actual-kernel result.
