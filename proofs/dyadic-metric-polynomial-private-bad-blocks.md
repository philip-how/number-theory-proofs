# Long consecutive private ordinary-square blocks for almost all integer shifts, at prime starts

*AI-assisted proof note, independently audited internally, 23 December 2026.* Unconditional metric theorem on actual integer shifts, using the prior ordinary-prime determinant and high-order overlap inputs. It does not assert arbitrary length for a prescribed fixed shift, nor prove squarefree infinitude for any shift. The earlier 10,000-row non-power block is a separate fixed-shift finite certificate.

## Theorem

Fix a positive integer M, a reduced class j mod M, and epsilon>0. Fix any 0<beta<0.1275. There is a constant a>0 such that for every sufficiently large X, put L=floor(X^beta) and H=floor(a L log L). In particular H≫X^beta log X. Outside O_{M,beta,epsilon}(X^(0.745+2beta+epsilon)) integers c with |c|≤X, one can find 2H distinct ordinary primes p_(i,sigma), 1≤i≤H, sigma∈{+1,−1}, such that **every prescribed vector of exact depths e_(i,sigma)≥2** occurs on a single reduced progression of start exponents n≡j mod M, simultaneously:

v_{p_(i,sigma)}(2^(n+i)+sigma c)=e_(i,sigma).

The selected primes are private to their own labeled term throughout the whole two-sign block, even at prime depth one. In particular for each such actual c, there are infinitely many prime starts n with every one of its 2H signed terms nonsquarefree. The exceptional set and selected primes are independent of the prescribed depths. For e_(i,sigma)≤E fixed, the resulting period Q obeys log Q≪_{M,E,epsilon} X^beta (log X)^2. Linnik gives a prime start n≤exp(O_{M,E,epsilon}(X^beta (log X)^2)); every sufficiently positive prime in the reduced class works. The statement concerns finite H per c and X. Even replacing X by a dyadic range gives no unbounded H for an individual fixed shift without a separate exceptional-set theorem.

One may replace the two-sign label family by any subset thereof. The key extra ingredient over the earlier one-row simultaneous depth theorem is choosing **one compatible witness per label**, not merely many witnesses from a single label: a local lemma handles the cross-label conflict events.

## Uniform prime selection and parameters

Use the same prime pool as the [unconditional X^0.745 prime-start theorem](dyadic-prime-exponent-shift-large-sieve.md), retaining the actual refinement of its [source, §The stronger unconditional exponent](eventual-squarefree-shifts-large-sieve.md#the-stronger-unconditional-exponent). Its final paragraph proves that in a sufficiently wide fixed multiplicative band [Y,CY] there are ≫Y/log Y ordinary primes p whose tame order d_p has a **prime factor q_p>p^0.510**, not merely d_p≫Y^0.510. This stronger fact is crucial here and is the precise inherited input. We rely on the cited weighted determinant and shifted-predecessor argument, not a new proof of it. By coloring the bounded-degree graph of p|q−1 (with p,q two different band primes), retain a fixed fraction with p∤d_q for all distinct retained primes. Call the resulting pool P. We do not need totient trimming or a small-gcd Markov discard. All choices are independent of c and labels.

Put Y=sqrt X, L=floor(X^beta), D=lcm(1,…,L), and M'=lcm(M,D). Choose a reduced j' mod M' reducing to j mod M: at prime powers dividing M lift the specified unit to any higher power in M', and at new prime powers choose residue 1, then combine by CRT. Since beta<0.1275<0.255, each q_p>p^0.510≥X^0.255 exceeds L and eventually exceeds every prime factor of fixed M. Thus q_p∤M'. The pooled primes p themselves exceed L and all fixed factors of M, so p∤M'. In particular although log M'=O(L+log M) is enormous, every d_p has a large prime divisor completely outside M'. This gives the uniform local size lower bound below, with no dependence on phi(M'). Also d_p≫X^0.255≫H.

For each prime p∈P put g_p=gcd(M',d_p), t_p=phi(d_p)/phi(g_p), alpha_p=t_p/p and w_p=1/((p−1)t_p). Then

U=sum_{p∈P} w_p alpha_p=sum_{p∈P} 1/[p(p−1)] ≍ 1/(Y log Y),
w_*=max w_p≪Y^(-1.510). Indeed q_p|d_p and q_p∤g_p; write d_p=q_p^a d'_p with gcd(q_p,d'_p)=1 and g_p|d'_p. Since phi(g_p)|phi(d'_p), the quotient t_p is at least phi(q_p^a)≥q_p−1≫Y^0.510. Hence the modulus M' size is irrelevant.

Use U (not H) for this weight mean. All of these parameters are independent of labels.

## Every label has a large valid weight, outside a common small exceptional set

For a label b=(i,sigma), let T_{p,b} be the residues c mod p for which there is a tame logarithm v satisfying

−sigma c·2^(−i)≡2^v mod p,
gcd(v,d_p)=1,
v≡j' mod g_p.

The shift on the start exponent is the purpose of the factor 2^(−i): we prescribe prime starts n, not prime rows n+i. Unit reduction from d_p to g_p is onto with equal fibers, so |T_{p,b}|=t_p for every label, since multiplication by −sigma·2^(−i) is invertible. More precisely the signed targets can be written −sigma c/2^i; sigma=±1. Every allowed tame phase v is unique modulo d_p for a given residue c.

For S_b(c)=sum_p w_p 1_{T_{p,b}}(c mod p), the dual Montgomery–Vaughan additive large sieve and Parseval give

sum_{|c|≤X}|S_b(c)−U|²≪(X+Y²) sum_p w_p² alpha_p ≤(X+Y²)w_* U.

The centered indicator Fourier coefficients at frequencies a/p (1≤a<p) have squared mass alpha_p(1−alpha_p); those frequencies are distinct for distinct primes and separated by ≫Y^(−2) in the fixed multiplicative band. This estimate is independent of i and sigma, including for growing H.

Lift from p to p². Above each tame residue c mod p there are p possible residues mod p² and exactly one corresponding exponent start phase v_2 mod p d_p for each such lift; ordinariness ensures full wild kernel. Exactly one of these p lifts has v_2≡0 mod p, which would not permit a prime start in a reduced progression. Remove that lift and call all remaining primes for this c,label valid. Let B_b(c) be the weighted bad-lift count. Then, by counting integer residue classes modulo p²,

sum_{|c|≤X} B_b(c) ≤ sum_{p∈P} w_p t_p (2X/p²+1) ≪ U (X/Y+Y).

Hence except for O((X+Y²)w_*/U+X/Y+Y) shifts, the total valid weight W_b(c) is at least U/4 (use S_b≥U/2 and B_b≤U/4). This is the same estimate as the earlier single-label theorem, uniformly in the shifted/sign targets.

## Uniform cross-label incompatibility weight

Two distinct retained primes are called incompatible when gcd(d_p,d_q)∤D. In that case a prime power u>L divides both p−1 and q−1. For each such u and each label b put

S_{u,b}(c)=sum_{p∈P:u|p−1}w_p 1_{T_{p,b}}(c mod p),
mu_u=sum_{p∈P:u|p−1}1/[p(p−1)].

The sum of squared mu_u is independent of the label. For u≤sqrt Y, Brun–Titchmarsh bounds the number of primes in the band congruent to 1 mod u by O(Y/(phi(u) log Y)). For larger u, integer counting gives O(Y/u+1). Thus exactly as in the prior single-label argument,

sum_{u>L, u prime power} mu_u²
≪ 1/(Y² log²Y) sum_{u>L, u prime power} 1/phi(u)² + Y^(−5/2)
≪ U²/(L log L).

For the prime powers, exponent-one terms sum to O(1/(L log L)) by prime counting; higher powers sum to O(L^(−3/2)) by the O(sqrt Z) count up to Z. (A harmless logarithmic factor would also suffice.) Because beta<1/4, the Y^(−5/2) tail is o(U²/(L log L)). The elementary larger-u estimate follows from sum_{sqrt Y<u≤CY}(Y/u+1)²≪Y^(3/2).

Apply the same additive sieve to each S_{u,b}−mu_u and sum over u. Each p−1 has at most O(log Y) different prime-power divisors, so

sum_{|c|≤X} sum_{u>L}|S_{u,b}(c)−mu_u|²
≪ (X+Y²) w_* U log Y.

Markov's inequality gives, outside O((X+Y²)(w_*/U) log Y L log L) shifts (per label), that

sum_{u>L}|S_{u,b}(c)−mu_u|² ≤ U²/(L log L).

Combining with the deterministic mu_u estimate yields

sum_{u>L} S_{u,b}(c)² ≪ U²/(L log L).

There is no assumption that the label processes are independent in c. We take a union bound over all 2H labels, using these uniform estimates. With 2H=O(L log L)=X^(beta+o(1)) and w_*/U≪Y^(−0.510) log Y, the summed exception count is O(X^(0.745+2beta+o(1))), which is

O_{M,beta,epsilon}(X^(0.745+2beta+epsilon)).

Fix any c outside this common exceptional set. It has valid weights W_b(c)≥U/4 for every label and the squared-tail bounds for all labels simultaneously.

## Choose one witness per label by the local lemma

For each label b independently sample a prime p_b from its valid set, with probability proportional to w_p; normalization W_b≥U/4. A pair of labels is bad if their sampled primes coincide, or if the two distinct primes have gcd(d_{p_b},d_{p_{b'}})∤D.

Collision probability is at most w_*/max(W_b,W_{b'})≪w_*/U, which is o(1/(Llog L)) since beta<0.1275<0.255. The cross-label incompatibility numerator is at most

sum_{u>L} S_{u,b}(c) S_{u,b'}(c)
≤ (sum S_{u,b}² sum S_{u,b'}²)^(1/2)
≪ U²/(L log L),

by Cauchy. Dividing by W_b W_{b'} gives bad-pair probability <=C_0/(L log L) for some absolute fixed C_0. Every bad-pair event depends only on its own two independently sampled label variables and is independent of the sigma-field generated by events on other variables. The dependency degree is at most 2k−4, where k=2H is the number of labels. Thus if k is at most a sufficiently small absolute multiple of L log L, the symmetric Lovász local lemma gives positive probability that no pair is bad.

For completeness, the standard local lemma in this form says that if P(A_i)≤q, each A_i has at most Delta neighbors in the dependency graph, and q≤x(1−x)^Delta with 0<x<1, then P(no A_i)>0. Induct on the number of conditioned avoided events to show P(A_i | ∩_{j∈S}¬A_j)≤x: split S into neighbors and nonneighbors of i. Independence from the nonneighbors bounds the numerator by q; the conditional probability of avoiding the neighbors in the denominator is at least (1−x)^Delta by the inductive chain rule. Consequently the probability all events are avoided is at least (1−x)^(number of events)>0. Take x=1/(Delta+1), using q<=1/(e(Delta+1)), and shrink the constant in k as needed. This selects one prime for each required label, all distinct, with every pairwise gcd of orders dividing D. Unlike a direct union bound over pairs, the local-dependency proof allows k of order L log L, not only its square root.

Take H=floor(a L log L) with a small enough in terms of C_0. This fits the local lemma for every sufficiently large X. There are finitely many choices, so a single deterministic selected bank exists for each nonexceptional actual integer c.

## CRT, exact depths, privacy and prime starts

For each selected label its tame start phase v satisfies v≡j' mod gcd(M',d_p), and is a unit modulo d_p. The pairwise gcds of tame periods divide D|M', hence all tame phases agree on pairwise modulus intersections. The selected p-powers do not divide M' or any other tame order by the pool selection; they are disjoint between labels. The valid square lift for the start phase is nonzero modulo p. For any desired depth e≥2, ordinariness gives exponent start congruence v_e mod p^(e−1)d_p for the corresponding term's p^e divisibility, agreeing with v mod d_p and with its nonzero square phase mod p. Among its p lifts modulo p^e d_p exactly one yields the next depth; choose another to ensure exact e. Its wild coordinate remains a unit. These statements follow from the full principal-unit subgroup of 2 at ordinary p and apply to the target −sigma c·2^(−i) at every prime power since 2 is a unit. Generalized CRT now gives a common class modulo the least common multiple Q of M' and all p^e d_p, reduced because each input class is reduced at all its primes. Dirichlet supplies infinitely many prime starts n≡j mod M and the prescribed exact valuations.

For privacy, selected p for label (i,sigma) cannot divide c since the tame target is a unit. If it also divides 2^(n+j0)+tau c for another label, division gives 2^(j0−i)=tau/sigma=±1 mod p, so d_p|2(j0−i). Since |j0−i|≤H−1 and d_p≫Y^.510>2H, we get j0=i, and then opposite sign is impossible for odd p∤c. Hence every selected owner is private in the full two-sign block. Other unknown repeated primes are neither controlled nor claimed absent.

For bounded e≤E,

log Q ≤ log M'+ sum_{selected labels}(E log p+log d_p) ≪_{M,E} L+k log Y ≪_{M,E,epsilon} X^beta (log X)^2.

Apply Linnik's least-prime theorem to this reduced class to get the stated finite-height prime start; no GRH is used here. In fact every sufficiently positive prime start in this class works. This completes the finite actual block theorem with the claimed common exception set.

## Scope, comparison and exact inputs

The [prior prime-start sieve](dyadic-prime-exponent-shift-large-sieve.md) establishes simultaneous depths at many distinct primes for one given shift value at one prime row, with the same H0 weights and X^0.745+epsilon metric exceptional scale. Its greedy sample/deletion step selects many primes of a single label. Here the shifted/sign local tests and cross-label Cauchy estimate plus the symmetric local lemma supply one private witness at **every** row/sign of a consecutive block. The large common modulus is made affordable by using the *prime-factor* refinement d_p divisible by q_p>p^0.510, so no q_p is swallowed by D; this raises L to X^beta and yields polynomial-length blocks H≫X^beta log X with X^(0.745+2beta+epsilon) exceptions. In particular beta=1/8 gives H≫X^(1/8) log X for all but O(X^(0.995+epsilon)) shifts, a density-one result when epsilon<0.005. Taking beta sufficiently small recovers the X^0.745+arbitrarily-small exponent. This is an unconditional analytic almost-all-integer-shifts counterpart to the fixed finite ±3 certificate, not an assertion about c=3 outside every growing exceptional set. The earlier nonpower conditional phase-type criterion is also distinct, being a hypothetical route to unbounded H for an individual fixed c.

Primary inputs: Montgomery–Vaughan additive large sieve, https://doi.org/10.1112/S0025579300004708 ; standard Brun–Titchmarsh, Dirichlet and Linnik (least prime bound). The unconditional high-order ordinary pool is the precise preceding result in the existing [ordinary large-sieve argument](eventual-squarefree-shifts-large-sieve.md) and [prime-start sieve](dyadic-prime-exponent-shift-large-sieve.md). No new ERH assumption. The local lemma proof was given explicitly above.

No fixed shift is proved to have arbitrarily long bad runs by this theorem. Neither fixed-shift squarefree-infinitude question is settled.
