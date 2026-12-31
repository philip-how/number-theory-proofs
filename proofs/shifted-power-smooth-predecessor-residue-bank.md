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

## 6. Extension using the new smooth-prime supply and exact scope

If the shifted-smooth-prime bound is available for every fixed smoothness exponent (rather than the unconditional Lichtman threshold), the proof works for arbitrary fixed τ>0 and arbitrary θ>0 up to 1. In particular it would imply density-one superpolynomial parity-kernel growth (for every fixed exponent, and by a diagonal choice some arbitrarily slow exponent function tending to infinity). One recent manuscript claims exactly the necessary prime supply: OpenAI, Weighted dilation graphs, smooth shifted primes and totient fibers (24 September 2026), Theorem 1.2, https://github.com/openai/math/tree/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026. It asserts x^{1-o(1)} primes p∈(2x,5x] with p-1 x^δ-smooth for every fixed δ>0, which suffices by replacing the bank's upper bound 2X by 5X and its size bound by X^{1-o(1)}. The original version of this note kept this dependency conditional. The appendices below document the exact subsequently formalized supply theorem, its reported Lean verification, and improved exceptional estimates. We rely on that externally verified theorem for arbitrary τ, distinct from the τ<32 sqrt(e)/15 theorem above, which uses only the older Lichtman input.

Neither theorem excludes all arbitrary prime squares; even superpolynomial parity-kernel growth allows square divisors with exponentially sized cofactors. No fixed-shift squarefree-infinitude or full Erdős #1102 claim is made.

AI-assisted mathematical research; this is a partial actual-kernel result.

## Appendix A: arbitrary polynomial parity-kernel thresholds via the externally formalized smooth shifted-prime supply

31 December 2026. Dependency update and strengthened corollary to the preceding proof. AI-assisted partial result, not a fixed-shift squarefree-infinitude theorem.

### A.1. Exact source and verification status

OpenAI, *Weighted dilation graphs, smooth shifted primes and totient fibers* (24 September 2026), Theorem 1.2, has since been independently formalized by Yao Xu in Lean. The version-pinned source is release v1.0.0, commit dfce35707a67fce7362cb2bd95af8b80a0b0373e, of https://github.com/cadamcat/totient-fibers-lean4.

The formal supply statement is exactly the needed analytic input: for every real 0<β<1/4 and σ>0, for all sufficiently large real X, there are at least X^(1−σ) primes q with 2X<q≤5X and every prime factor of q−1 at most X^β. In [Supply.lean](https://raw.githubusercontent.com/cadamcat/totient-fibers-lean4/dfce35707a67fce7362cb2bd95af8b80a0b0373e/Erdos821/Supply.lean), lines 14–21, the count is the cardinality of the filtered natural-number interval between the floors of 2X and 5X, equivalent to the displayed inequalities for positive X. There is no additional hypothesis on σ or any conjectural parameter.

[Final/Assembly.lean](https://raw.githubusercontent.com/cadamcat/totient-fibers-lean4/dfce35707a67fce7362cb2bd95af8b80a0b0373e/Erdos821/Final/Assembly.lean) lines 53–81 constructs the package interfaces from named theorem proofs and proves `Erdos821.Final.supply` of that exact type. Its immediately following `Final.statement` uses this supply in applying `statement_of_supply`; [Theorem.lean](https://raw.githubusercontent.com/cadamcat/totient-fibers-lean4/dfce35707a67fce7362cb2bd95af8b80a0b0373e/Erdos821/Theorem.lean) proves the public theorem `Erdos821.erdos_821` by `Final.statement`. Thus the exact supply proof is on the reported theorem's transitive source chain, rather than an unrelated blueprint assumption.

Xu's primary [verification record](https://github.com/cadamcat/totient-fibers-lean4/blob/main/docs/verification.md) explicitly pins the same v1.0.0 commit and records a successful fresh-clone build (9,940 jobs), the axiom list of the final theorem consisting only of propext, Classical.choice, Quot.sound, successful kernel replay of Erdos821.Theorem, and acceptance by both nanoda and the Lean kernel through Comparator. These are the author's reported executions; we inspected the exact source and verification report, but did not ourselves rebuild the 9,940 jobs or obtain a separate direct axiom listing of Final.supply. The verification record states later releases change no Lean statements or proofs. This is materially stronger evidence than the previously cited unverified manuscript alone. The corollary below is explicitly attributable to that externally formalized supply, not an independent proof of the supply theorem by us.

### A.2. Strengthened corollary and proof

Let b≥2 and c≠0 be fixed integers, and for all sufficiently large n write b^n+c=D_n y_n² with positive squarefree D_n. For EVERY fixed τ>0 and EVERY fixed 0<θ≤1, the above smooth-prime supply implies, uniformly for real N→∞,

  # { n∈[N,N+N^θ] : D_n≤n^τ } = O_(b,c,τ,θ)(N^θ/loglog N + N^(θ−ε))

for some ε>0 depending on the parameters. In particular, for each τ, D_n>n^τ on a set of natural density one; all actual square divisors z²|b^n+c on these rows have cofactor (b^n+c)/z²>n^τ. This is genuine unrestricted polynomial cofactor exclusion, in particular excluding every prime-square owner p≥sqrt((b^n+c)/n^τ).

Here are the precise substitutions and estimates in the existing independently audited residue-bank proof. Choose τ'>τ and fixed α∈(0,1), u>4 so large that αu>max(1,τ'/θ). Choose σ>0 small with αu(1−σ)>1 and τ'(σ+1/(αu))<θ. Put y=(log N)^α, X=y^u and β=1/u. The exact hypotheses 0<β<1/4 and σ>0 are satisfied. The bank Q has s≥X^(1−σ) primes in (2X,5X], each with q−1 y-smooth; all are odd and coprime to b for large N. The modulus L=∏_(r≤y, r prime) r^floor(log(5X)/log r) contains every q−1 and satisfies log L=O_u(y)=o(log N) by the prime number upper bound.

For each h mod L the bank loss s−s_h (primes supporting b^h+c≡0 mod q) has average O_b(s/log X), since ord_q(b)≥log_b(q+1), and each q excludes at most one class modulo its order. Call a class good when s_h≥s/2. Markov now gives O_b(L/log X) bad classes, occupying O_b(N^θ/log X+L) actual indices of any indicated interval. For each good h, squarefree kernels must match fixed Legendre symbols of b^h+c at all retained q.

Put Y=N^τ', t=floor(log Y/log(5X)). Then t=(τ'/(αu)+o(1))log N/loglog N, while s_h≥(1/2)(log N)^(αu(1−σ)), so t=o(s_h) uniformly. The products of t distinct retained primes are all distinct odd squarefree integers ≤Y; their number H_h satisfies

  log H_h ≥ t log(s_h/t)
          ≥ (τ'(1−σ−1/(αu))+o(1))log N.

Heath-Brown's quadratic large sieve, with the exact same parity/quadratic-reciprocity split as in the existing proof, gives uniformly in all good h and prescribed signs at most O_η(Y^(1+2η)/H_h) compatible squarefree D≤Y, for any fixed η>0. This is at most N^(τ'(σ+1/(αu)+2η)+o(1)). Choose η and ε>0 so that this exponent has strict margin below θ−2ε. Multiplication by L=N^{o(1)} incurs only an arbitrarily small power loss. The elementary same-parity gap argument in the existing note bounds the multiplicity of each D by four inside [N,2N], hence the good-class actual count is O(N^(θ−ε)). Since n≤2N and τ'>τ, n^τ≤Y eventually; the bad-class count above gives the asserted bound, using log X=αu loglog N and absorbing L.

As a diagonal corollary there exists a nondecreasing function T(n)→∞ such that D_n>n^T(n) on a natural-density-one set. To see this, for each integer k choose strictly increasing thresholds N_k such that for every X≥N_k the exceptional proportion for exponent k among n≤X is at most 1/k, and take T(n)=max{k:N_k≤n}. For X in [N_k,N_(k+1)), monotonicity T(n)≤k implies the cumulative exceptional proportion ≤1/k. No rate of T(n) is asserted because the smooth-prime supply is not quantitatively uniform in β→0.

This does not eliminate arbitrary p² contacts at intermediate/smaller primes with exponentially large cofactors, nor establish any fixed-shift squarefree-infinitude result. The bound for arbitrary τ uses the externally formalized supply above; the earlier Lichtman-only result remains directly independent of that dependency.

## Appendix B: prime-exponent rows and arbitrary logarithmic exceptional savings with the formalized smooth supply

31 December 2026. Addendum to the source-pinned arbitrary-threshold quadratic residue bank. Uses the exact independently reported formalized supply identified there. Existing [order-moment argument](shifted-power-smooth-bank-order-moments.md). Here the new lower bound is X^(1−σ), with arbitrarily small fixed σ>0, rather than X/(log X)^C.

For every fixed b≥2, c≠0, τ>0, θ∈(0,1], that supply implies
   # { n∈[N,N+N^θ]: D_n≤n^τ } ≪ N^θ exp(−a loglog N·logloglog N)
for some a>0; D_n is the positive parity kernel of b^n+c. Thus every fixed τ gives superpolynomial-in-log savings in the exceptional fraction, and the same bound applies to every actual square-divisor cofactor ≤n^τ.

In particular the conclusion D_n>n^τ has relative density one among PRIME exponent rows n, and simultaneously among any fixed finite family of shifts and fixed finite family of affine exponent forms n↦an+d, a≥1. The latter conclusion concerns parity kernel evaluated at the transformed exponent, not arithmetic progression of the sieve bank. These are actual unrestricted polynomial cofactor restrictions even on the prime rows used for ordinary singleton analysis.

Proof. As in the previous appendix, choose τ'>τ, w=αu>max(1,τ'/θ), u>4, α∈(0,1), and take σ>0 small enough that w(1−σ)>1, τ'(σ+1/w)<θ and σ<1/16. The formalized supply provides s≥X^(1−σ) primes q∈(2X,5X] with q−1 smooth up to (log N)^α, X=(log N)^w. Their common modulus L is N^{o(1)}. Put T=X^(1/2−σ) and discard primes q with r_q=ord_q(b)<T. Each discarded prime divides one of b^j−1 for j<T, so the count is O_b(T²/log X)=o(X^(1−σ)), by taking logarithms of the product of these integers. The retained bank therefore still has s≥(1−o(1))X^(1−σ).

For h uniform modulo L, write B(h)=number of retained q with b^h+c≡0 mod q. For each ordered J-tuple of bank primes, repeats allowed, the simultaneous vanishing event occupies at most one class modulo lcm(r_1,...,r_J), hence its probability is at most reciprocal lcm. Each order r occurs at most 5X/r times. Given previous least common multiple U≤(5X)^J, adjoining a new order multiplies reciprocal lcm by gcd(r,U)/r. Therefore

 ∑_q gcd(r_q,U)/r_q ≤ 5X ∑_(r≥T,r≤5X) gcd(r,U)/r²
 ≤ 5X ∑_(d|U) φ(d) ∑_(r≥T,d|r) 1/r²
 ≪ (X/T) τ_div(U),

with an absolute implied constant: for d≤T the inner sum ≪1/(dT), and for d>T it is ≪1/d². Here τ_div denotes the divisor function, distinct from the threshold τ. The elementary maximal divisor bound log τ_div(U)≪log U/loglog U shows that if J=floor(κ loglog X) for sufficiently small fixed κ>0, then τ_div(U)≤X^(Cκ+o(1)) uniformly for U≤(5X)^J, with an absolute C. Iteration (including the initial U=1) gives

 E[(B/s)^J] ≤ [O(X/(Ts)) X^(Cκ+o(1))]^J
             ≤ [X^(−1/2+2σ+Cκ+o(1))]^J.

Choose κ positive so 2σ+Cκ<1/4. Call a class bad if B>s/2. Markov gives the bad fraction ≤2^J E[(B/s)^J]≤exp(−a' log X loglog X) for a'>0. Counting indices in bad classes in any stated interval costs at most this fraction times N^θ plus L. All retained good-class banks still contain ≥(1/2−o(1))X^(1−σ) primes. The previous appendix's large-sieve exponent and per-kernel multiplicity estimates are unchanged, with good-class exception O(N^(θ−ε)). Because X=(log N)^w, both errors and the L term are absorbed into the claimed bound.

For prime exponent n use θ=1: the exceptional total up to X is ≪_M X/(log X)^M for every fixed M (sum dyadic intervals, splitting off n≤√X). By the prime number theorem this is o(π(X)), even without counting primes in the exceptional set separately. For a fixed affine form m=an+d the transformed n≤X are injected into m≤aX+O(1), so the number exceptional is again ≪_M X/(log X)^M. Finite unions preserve the bound, proving the simultaneous version for prime rows. The criterion on n^τ can equivalently use m^τ or any fixed power of n after a small margin in τ.

Scope: the arbitrarily large fixed τ threshold remains an application of the externally reported formalized supply; the proof and source checks are as in the preceding appendix. The earlier Lichtman-only theorem remains independent of that supply and already gives the strict τ<32√e/15 threshold. No general singleton closure, no fixed-shift squarefree infinitude, and no claims about uniformity of τ growing at an explicit rate.

## Appendix C: arbitrary-threshold robust squareclass packing on short exponent intervals

31 December 2026. Uses the same externally reported, source-pinned Lean formalization of smooth shifted-prime supply in the preceding appendix. This extends the published robust subset theorem, not fixed-shift squarefree infinitude.

Let A_n=2^n+3 and fix τ>0, 0<θ≤1 and any γ with 0<γ<1. Assume either:
- θ<1/2 (or intervals of length at most η√N for fixed η<1): take r_0=floor((log N)^γ), allowing γ arbitrarily close to 1;
- arbitrary θ≤1: take r_0=floor(a√(log N/loglog N)) for sufficiently small absolute a>0.

In every corresponding interval I_N=[N,N+N^θ] (or the stated shorter constant-times-square-root interval), all but O(N^θ exp(−c loglog N·logloglog N)) rows can be retained in a set S_N for which every nonempty subset of at most r_0 indices has product parity kernel >N^τ. In the constant-times-square-root version use θ=1/2 in the error. The threshold τ is arbitrary fixed and the same result holds on a relative-density-one set of prime exponents in each dyad [N,2N]. For any actual square removals from the rows, all the cofactor path/packing corollaries in the published robust theorem now hold with this arbitrary threshold and the indicated subset lengths.

Proof. Choose fixed α>0 with α+γ<1 for the first case and α<1/2 in the second. Choose u>4 arbitrarily large, w=αu so large that w>max(τ/θ,1) with strict margin, and also γ/w<1/8 in the first case (use γ=1/2 in the second case). Choose σ>0 sufficiently small that σ<1/16, w(1−σ)>1 and τ(σ+1/w)<θ. The source-pinned formalized supply at β=1/u yields s≥X^(1−σ) primes q∈(2X,5X] with q−1 (log N)^α-smooth, X=(log N)^w. As before L=N^{o(1)} with log L=O((log N)^α) contains all q−1. Discard q with ord_q(2)<T=X^(1/2−σ) at o(s) cost, as in the previous appendix.

Write B(h) for the count of retained q dividing A_h. The uniform increasing moment estimate just proved gives
 E[(B/s)^J] ≤ [X^(−1/2+2σ+Cκ+o(1))]^J,
 J=floor(κ loglog X), absolute C and sufficiently small fixed κ>0. Call h bad if B(h)>s/(2r_0). Since 2r_0≤X^(γ/w+o(1)) (γ=1/2 in the second case) and γ/w<1/8, Markov gives bad fraction ≤exp(−c' log X loglog X) on choosing κ small. Thus removal of bad rows costs at most O(|I_N| exp(−c loglog N·logloglog N)+L).

For any subset of ≤r_0 remaining rows the common retained bank has at least s/2 primes. Their fixed Legendre signs for the product's parity kernel depend only on the tuple of residues mod L. As in the arbitrary-threshold source-pinned appendix, use products of t=floor(τ log N/log(5X)) distinct common-bank primes, and the quadratic large sieve, to get at most N^(τ(σ+1/w+2η')+o(1)) possible squarefree D≤N^τ per tuple, uniformly over the tuple and subset length. Here η'>0 can be chosen arbitrarily small fixed. Choose it with strict exponent margin below θ. All tuples together number at most r_0 L^r_0=N^{o(1)}, since r_0 log L=o(log N) by the chosen α. Thus at most O(N^(θ−δ)) admissible (tuple,D) pairs for some fixed δ>0.

Each admissible kernel D is attained by at most one actual subset of size ≤r_0 in the whole interval, not merely among one residue tuple. In the first case the published local squareclass independence theorem covers the entire block of length ≤η√N because θ<1/2 eventually (or by supplied η). In the second case the published uniform long-range theorem ([Section 2](dyadic-long-range-power-class-independence.md)) excludes relations of length ≤2r_0 upon choosing a small enough, since  log N≥B(2r_0)² log((2r_0)·3). In either case equality of product kernels of distinct subsets would give a square relation on their nonempty symmetric difference, forbidden by that theorem, with no parity restriction for +3. This proves injectivity. Delete every row in any of the O(N^(θ−δ)) bad subsets, costing a factor ≤r_0=N^{o(1)}. The resulting S_N satisfies every claimed robust bound, and this deletion cost is absorbed into the moment error. For prime exponents in [N,2N], exceptional total ≪_M N/(log N)^M for every M, so relative prime density one follows by the prime number theorem; no uniform short-interval prime-count hypothesis is used.

The previously published Lichtman-only version has threshold τ<32√e/15 and maximum log-power subset length constrained by this constant. The strong externally formalized supply removes the τ ceiling and, in the independent square-root-length local blocks, permits all fixed γ<1. In whole dyads the relation theorem, not the smoothness input, remains the restriction on subset length. Arbitrary singleton p² owners with larger cofactors remain possible.

## Appendix D: unrestricted polynomial parity-kernel exclusion simultaneously for growing base and shift menus

31 December 2026. Follows from the same externally reported source-pinned Lean formalized smooth shifted-prime supply. No fixed-shift squarefree infinitude. All moving base and shift choices below are within actual integer exponential rows.

Fix A>0, τ>0, 0<θ≤1. For sufficiently large N put M(N)=floor(exp(A loglog N·logloglog N)). There exists a>0 such that, outside O(N^θ exp(−a loglog N·logloglog N)) integers n in [N,N+N^θ], SIMULTANEOUSLY for every integer 2≤b≤M(N) and every integer 0<|c|≤M(N), the positive squarefree parity kernel D_{n,b,c} of b^n+c exceeds n^τ. Hence for every actual square divisor z²|b^n+c throughout this growing menu, its cofactor exceeds n^τ. This includes all fixed base/shift choices and permits the choice of either to depend arbitrarily on the row. In particular relative-density-one prime exponent rows in [N,2N] have this growing uniformity, and every owner p of depth at least two obeys p<sqrt((b^n+c)/n^τ) simultaneously.

Proof: fix τ'>τ and choose σ∈(0,1/32) small enough that τ'σ<θ/4. Choose fixed α∈(0,1) and u>4, w=αu arbitrarily large, so that τ'(σ+1/w)<θ/2, w(1−σ)>1. The formalized supply with β=1/u guarantees a common smooth bank Q of at least X^(1−σ) primes q∈(2X,5X], X=(log N)^w, each q−1 smooth up to y=(log N)^α. The common modulus L=N^{o(1)} is divisible by every q−1.

For each actual b in the growing menu, first discard all bank q dividing b, at most log b/log(2X)≪_A logloglog N; then discard orders r_q=ord_q(b)<T=X^(1/2−σ), whose number is ≪T² log b/log X by the elementary product ∏_(j<T)(b^j−1). Uniformly log b≤A loglog N logloglog N=X^{o(1)}, so this is X^(1−2σ+o(1))=o(X^(1−σ)). Retained bank size s_b≥(1−o(1))X^(1−σ) uniformly. For each particular b,c in the menu (including q dividing c, which then never vanishes since q∤b), the loss B_{b,c}(h)=#{q retained:q|b^h+c} for h mod L has exactly the same moment bound as the preceding fixed-σ appendix. It depends only on the retained order multiplicities ≤5X/r, and for joint events on existence of one residue class mod lcm; both facts are uniform in b,c. Take J=floor(κ loglog X) with fixed κ>0 sufficiently small, independently of w,A,b,c, so that Cκ<1/8 in the divisor bound used there. Then, uniformly,

 E[(B_{b,c}/s_b)^J]≤[X^(−1/2+2σ+Cκ+o(1))]^J≤X^(−J/4)

for large N. Thus bad classes B>s_b/2 have fraction ≤2^J X^(−J/4)≤exp(−(κ/8)log X loglog X) for all sufficiently large N. In terms of N the coefficient can be taken κw/16 in front of loglog N logloglog N. Since w was arbitrarily large fixed, choose it initially so κw/16>2A+1. Counting rows of bad classes across all O(M²) menu entries now costs O(N^θ exp(−a loglog N logloglog N)+M² L), with a>0.

All good classes have retained s_{b,c,h}≥s_b/2. Their prescribed Legendre signs of b^h+c are arbitrary unit signs; the quadratic large-sieve bound is uniform in these signs and bank choices, with Y=N^τ'. Exactly as in the preceding appendix it counts at most N^(τ'(σ+1/w+2η)+o(1)) admissible D≤Y per good class, uniformly in b,c,h. Choose fixed η>0 to make the exponent <θ−2δ. Summing over L classes and O(M²)=N^{o(1)} entries retains a polynomial saving O(N^(θ−δ)).

Multiplicity remains uniformly bounded for this growing menu: if n<m of same parity in [N,2N] have the same D for the same b,c, then D((b^((m−n)/2)y_n)^2−y_m²)=c(b^(m−n)−1)≠0. Since b^m+c≥b^m/2 for large N uniformly, we obtain sqrt(D/2)b^(m/2)≤|c|b^(m−n). Therefore m≥2n+log_b D−2log_b|c|−log_b2≥2n−O(log M), so same-parity repeats are separated by N−O(log M). At most two occur per parity. All counted admissible pairs yield ≤4 actual rows. This completes the uniform good-class count, and n^τ≤N^τ' eventually. The M²L error is N^{o(1)} and absorbed into the stated exceptional estimate.

On prime exponents in each dyad, exceptional count is smaller than N/(log N)^B for each fixed B, hence negligible compared with the number of primes. The result does not require selecting the base or shift before observing n.

Scope: the uniform menus are subpower in N but grow faster than any fixed power of log N. This use of arbitrarily large fixed w comes from the same externally formalized prime supply; no explicit rate in β→0 is used. It does not exclude arbitrary singleton owners leaving exponential-sized cofactors.

## Appendix E: arbitrary-threshold robust packing across growing signed odd-shift menus on all sublinear exponent intervals

31 December 2026. Extension of published exponential-shift squareclass independence and robust residue bank, using the externally reported source-pinned formalized smooth-prime supply. No singleton closure.

Fix A>0, τ>0, θ∈(0,1), γ∈(0,1). Put M=floor(exp(A loglog N·logloglog N)), r_0=floor((log N)^γ). In every interval I=[N,N+N^θ] all but O(N^θ exp(−a loglog N·logloglog N)) integer rows can be retained in S, with a>0 such that the following robust property holds:

Every nonempty subset of at most r_0 distinct LABELS (n,c), n∈S, c odd integer, 0<|c|≤M, has product of actual values (2^n+c) with positive squarefree parity kernel >N^τ. The same holds for the normalized product after dividing each number by 2^n, using the positive squarefree integer representative of its rational squareclass. There is no subset parity restriction. Thus all actual square removals in any subset preserve this lower bound.

Main distinction from previous robust result: all fixed γ<1 now allowed on EVERY fixed sublinear length N^θ with θ<1 (not just θ<1/2), and all moving odd shifts in the same quasi-polylogarithmic menu at once. Proof uses active-subset rather than entire-block independence.

### E.1. Short-relation independence with a moving signed menu

For any distinct labels (n_i,c_i) in the interval, r≤2r_0, the normalized positive rationals 1+c_i 2^(−n_i) have no nonempty product square. Their linear factors in a formal variable z have distinct roots since all c_i are odd, hence c_i 2^(−n_i)=c_j 2^(−n_j) forces equality of n and c. To prove independence, suppose F(1) rational for the series F(z)=∏_(i=1)^r(1+c_i 2^(−n_i)z)^(1/2), with F(0)=1. Let m_0=min n_i and m_1=max n_i, H=m_1−m_0≤N^θ. The denominator of F(1) divides 2^(m_1 ceil(r/2)): its square has denominator dividing 2^(r m_1). For each d≥ceil(r/2) the Taylor truncation through d has denominator dividing 4^d 2^(d m_1) (binomial denominators divide 4^j). Thus this integer clears both quantities.

On the circle of radius R=2^(m_0)/(2M), every factor 1+c_i 2^(−n_i)z stays in the disk |w−1|≤1/2, and the corresponding analytic square root is bounded by sqrt(3/2). Cauchy's inequality gives the tail at z=1 after common denominator clearing at most

 2·(3/2)^(r/2) 4^d 2^(dm_1) R^(−d−1)
 = exp((dH−m_0)log 2 + O((d+1)log(2M)+r)).

Uniformly for ceil(r/2)≤d≤r+2, this is <1 for large N, since r≪(log N)^γ, H≤N^θ and log M=O_A(loglogN logloglogN). Hence each truncation equals F(1) exactly; intervening coefficients all vanish. The polynomial formed by truncating at degree ceil(r/2) has square agreeing with ∏(1+c_i 2^(−n_i)z) through degree r+2, which bounds the degrees of both polynomials. It would thus be an exact polynomial square, contrary to distinct simple roots. This proves relation exclusion uniformly. In particular every normalized product kernel of a subset of size ≤r_0 identifies that subset uniquely (symmetric difference). An actual product kernel D differs from the normalized squareclass by at most factor 2 modulo squares; so at most two subsets have the same actual product kernel D.

### E.2. Uniform common banks and aggregate deletion

Choose α∈(0,1−γ), u>4, w=αu arbitrarily large with w>max(1, 8γ, τ/θ) with strict margin. Choose σ<1/32 small fixed so w(1−σ)>1 and τ(σ+1/w)<θ. The source-pinned formalized supply gives primes q∈(2X,5X], X=(log N)^w, with q−1 smooth up to (log N)^α, size ≥X^(1−σ). Remove orders ord_q(2)<X^(1/2−σ) at o(s) cost as in previous appendix. Common modulus L has log L=O((log N)^α). For each c and each h mod L let B_c(h) be missing bank count where q|2^h+c. Growing moment estimate is uniform in c:
 E[(B_c/s)^J]≤[X^(−1/2+2σ+Cκ+o(1))]^J, J=floor(κ loglog X), with absolute C.
 Choose κ small fixed so the base exponent is below −3/8 for sufficiently large N, by reducing σ if needed. Since gamma/w<1/8 strictly, the fraction of h with B_c>s/(2r_0) is at most exp(−(κ/8)log X loglog X) eventually (absorb small slack). Choose w at the outset large enough that κw/16>A+1. Union over O(M) shifts removes O(N^θ exp(−a loglog N·logloglog N)+ML) rows; remaining rows good for ALL c simultaneously.

Every subset of ≤r_0 retained labels has common bank ≥s/2 by the union bound. Its actual product parity kernel has prescribed Legendre signs dependent only on the ordered tuple of pairs (h_i,c_i) modulo L for h_i. Count all compatible D≤4N^τ using the same products of distinct retained primes and quadratic large sieve. The fixed multiplicative constant 4 changes no exponent. Uniform candidate count per tuple at most N^(τ(σ+1/w+2η)+o(1)), for any fixed η>0. Choose η small to make this exponent <θ−2δ. Tuple count at most r_0(2ML)^r_0=N^{o(1)} because r_0(log M+log L)=o(log N). Thus O(N^(θ−δ)) admissible (tuple,D) pairs overall. At most two actual subsets per pair by §1. Delete every row appearing in any such bad subset, costing ≤2r_0 O(N^(θ−δ)), absorbed into the exceptional error. All retained actual product kernels exceed 4N^τ; toggling factor 2 to normalize gives normalized kernel >2N^τ. Both claimed bounds follow, without parity restriction. Any actual square removal leaves the same squareclass.

Scope: the analytic count uses the same named external formalized supply, no separately replayed build; the elementary active-subset proof is independent of it. The theorem is for genuinely sublinear intervals θ<1, not the full dyad with growing signed menu, because the Cauchy truncation crucially uses dH=o(N). It permits arbitrary chosen square divisors in all labels but does not prohibit generic square owners whose remaining cofactors lie outside this polynomial threshold.

### E.3. Near-linear interval extension

31 December 2026. No change to the source-pinned analytic input or proof. In the preceding robust growing-shift theorem one may replace N^θ by an arbitrary real interval length H=H(N) satisfying

 H=N^{1-o(1)},   H (log N)^γ=o(N),

for any fixed γ∈(0,1). In particular take H=N/(log N)^(γ+ε) for any fixed ε>0. With the same M=exp(A loglog N·logloglog N), r_0=floor((log N)^γ), and any fixed τ>0, retain all but O(H exp(−a loglog N·logloglog N)) integer rows in [N,N+H]; every normalized or actual product of ≤r_0 distinct retained odd-shift labels has parity kernel >N^τ.

Indeed active-relation truncation has maximal order d≤2r_0+2, so dH=o(N) gives the exact same Cauchy contradiction. Choose all bank parameters with strict candidate exponent margin below 1, rather than θ. The good-class and bad-subset count is O(N^(1−δ)) for some δ>0, which is O(H N^(−δ/2)) since H=N^{1-o(1)}. The bad-class count uses H/L+1 rows per residue and gives O(H exp(−a loglog N·logloglog N)+ML); the additive N^{o(1)} term is likewise negligible relative to H. All other arguments unchanged. This is stronger than any fixed sublinear power interval, but still does not reach a full dyad for growing r_0. No generic singleton closure.
