# Ordinary large-factor banks give simultaneous recurring square factors for almost every polynomial shift

*AI-assisted proof note. The new deductions below use two recent unconditional preprint results as stated, not a conjectural GRH/Artin hypothesis: Vitaliy Ogarko, arXiv:2612.36233v1, Proposition 7.1, and Zhiyuan Yang, arXiv:2609.24347v1, Theorem 1.1. Those preprints are recent and have not been independently referee-certified here. The conclusions concern density-one moving translations, not a resolution of either fixed-shift squarefree-infinitude question in Erdős #1102.*

## 1. Ordinary primes with a genuinely super-square-root prime divisor of the order

Call an odd prime p ordinary if p² does not divide 2^{p−1}−1. Write d_p=ord_p(2), and fix γ=251/500=0.502.

**Lemma 1.** There is a fixed R>2 such that for every sufficiently large Q there is a dyadic subinterval B<p≤2B of [Q/R,Q] (endpoints may be truncated), containing ≫Q/log Q ordinary primes p at which the largest prime factor q_p=P⁺(p−1) satisfies q_p≥p^γ and q_p|d_p. All implied constants are fixed. In particular, q_p≤(p−1)/2<B, so every selected q_p is smaller than every selected p.

Proof. Yang's [Theorem 1.1](https://arxiv.org/html/2609.24347v1) states that the lower relative natural density of p with P⁺(p−1)≥p^{1/2} exceeds 0.5436. To move the threshold to γ, discard p≤x/(log x)^4, a set of o(π(x)) primes. If p remains and p^{1/2}≤P⁺(p−1)<p^γ, then p−1 has some prime factor q in [x^{1/2}/(log x)^2,x^γ]. Brun–Titchmarsh, uniformly for these q, gives

    #p≤x in the discarded threshold layer
    ≤ sum_q 2x/((q−1)log(x/q))
    ≤ (2/(1−γ) log(γ/(1/2)) + o(1)) x/log x.

The reciprocal-prime sum follows from the prime number theorem by partial summation, including the shrinking logarithmic endpoint shift. Since 2/(1−γ) log(2γ)<0.016033, the new lower relative density is >0.52756. For example, the numerical bound follows from log(1+0.004)≤0.004−0.004²/2+0.004³/3.

Let G denote this large-factor set of primes. It follows by partial summation that for any fixed R>1,
    
    sum_{Q/R<p≤Q, p∈G} (log p)/p ≥ 0.52756 log R − O(1) + o_R(1).

Indeed θ_G(x)=sum_{p∈G,p≤x}log p≥(0.52756+o(1))x by the equivalence of relative π and θ densities, and θ_G(x)≤θ(x)=(1+o(1))x. Thus the integral term is ≥0.52756 log R−o_R(1); the two boundary terms can cost at most 1+o_R(1).

For the Wieferich set W use Ogarko's [Proposition 7.1](https://arxiv.org/html/2612.36233v1):
    
    sum_{p∈W} F(p/n)log p ≤ (R_O+o(1)) n,

where F is nonnegative, continuous, piecewise linear, supported on [12/11,12], I=∫F=1728/385, and R_O/I<0.5267725 (Theorem 1.2). Distinguish the fixed band ratio R from the constant R_O in that paper. Sum this inequality with weights n^{−2} over integers Q/(12R)≤n≤11Q/12, rounding outward. For each p∈[Q/R,Q], the entire support in n is included, and

    sum_n F(p/n)/n² = I/p + O(p^{−2}),

by a Riemann sum after n=pv. Indeed ∫F(1/v)v^{−2}dv=I. The O(p^{−2}) error summed with log p over this band is o_R(1). The right-hand side is (R_O+o_R(1))log(11R)+o_R(1). Consequently W has weighted mass ≤(R_O/I)log R+O(1)+o_R(1) on the band. The constants O(1) in both band estimates are absolute, and the prime number theorem gives total prime weight log R+o_R(1).

Choose a sufficiently large fixed R so that (0.52756−0.5267725)log R exceeds the fixed boundary losses by a positive amount. Thus G\W has positive (log p)/p-weighted mass in [Q/R,Q], uniformly for all sufficiently large Q. Since each weight is O_R(log Q/Q), it contains ≫Q/log Q primes.

If q_p does not divide d_p, then d_p|(p−1)/q_p and d_p≤Q^{1−γ}. Any such odd p divides ∏_{1≤j≤Q^{1−γ}}(2^j−1), whose logarithm is O(Q^{2−2γ})=O(Q^{0.996}). In the band p≥Q/R each prime costs ≫log Q of this logarithm, so at most O_R(Q^{0.996}/log Q)=o(Q/log Q) primes are lost. Divide the remaining fixed band into finitely many dyadic subbands of the form (B,2B], truncating the bottom endpoint if necessary, and choose one with ≫Q/log Q primes. Since q_p is odd and divides the even number p−1, q_p≤(p−1)/2<B throughout that subband. This proves the lemma.

## 2. Parameter density from the exact order-q subgroup

Let f∈Z[T] be nonconstant with the gcd of its algebraic-root multiplicities equal to 1; in particular any polynomial with one simple algebraic root qualifies. Let I_H be any interval of H consecutive integers, with arbitrary center. Put Q=floor(sqrt H). From Lemma 1 take a bank P of primes in one such dyadic subband; the choice depends on H, not on parameters, functions, or anchors.

At p∈P let U_p be the subgroup of F_p^× of order q_p. For any integer anchor a≥0 use

    A_{p,f,a}={t mod p : −2^{−a}f(t)∈U_p},
    δ_{p,f,a}=|A_{p,f,a}|/p.

Exclude the finitely many primes where the leading coefficient, denominators, or distinct roots of the squarefree factors of f degenerate modulo p. This is harmless for large H. The gcd of the multiplicities remains 1. If i_p=(p−1)/q_p, orthogonality over the i_p characters trivial on U_p gives

    |A_{p,f,a}|=(p−z_p)/i_p+O_deg(f)(sqrt p) = q_p + O_deg(f)(sqrt p+1),

where z_p is the number of zeros mod p. Characters are extended by 0 at 0, including the principal character. For each nonprincipal character of order e|i_p, the polynomial is not an e-th power over the algebraic closure (some root multiplicity is not divisible by e); hence the usual Weil multiplicative-character bound applies, uniformly in the scalar −2^{−a}. Since q_p≥p^γ and γ>1/2, this gives δ_{p,f,a}≍q_p/p uniformly over a. Write μ=Σ_{p∈P}δ_{p,f,a}; then μ≫Q^γ/log Q.

Define N(t)=Σ_{p∈P}1_{A_{p,f,a}}(t). Expand the centered p-periodic functions into additive characters at a'/p, 1≤a'<p. The frequencies are all distinct modulo 1 and separated by at least Q^{−2}; Parseval gives the energy of each function as δ_p(1−δ_p). The dual additive large sieve therefore yields

    Σ_{t∈I_H} |N(t)−μ|² ≤ (H+Q²) Σ_p δ_p(1−δ_p) ≤ 2H μ.

Consequently outside O_f(H/μ)=O_f(H^{749/1000}log H) parameters t, there are at least μ/2≫H^{251/1000}/log H actual member primes p. Every such p is ordinary and p∤f(t). This estimate holds uniformly in the location of I_H and in the anchor a.

Group the primes by q_p. Since q_p≥(Q/R)^γ and p≡1 mod q_p, at most Q/q_p=O_R(Q^{1−γ}) primes can have a fixed q_p. Hence the number of **distinct** q_p represented at a surviving t is at least

    c_f Q^{2γ−1}/log Q ≫_f H^{1/500}/log H.               (1)

This is a deterministic consequence of the large-sieve count, with no probability assumption about individual primes.

There is a much larger bank on even more typical t when only a modest number of anchors is needed. Put N_q(t)=Σ_{p∈P:q_p=q}1_{A_{p,f,a}}(t), μ_q=Σ_{p:q_p=q}δ_p. Since p≈_R Q, δ_p≪_f q/Q and there are at most Q/q primes in that group, μ_q≪_{R,f}1. For distinct p,p' in a group, the CRT on pp'≤Q²≤H gives
    
    #{t∈I_H : t∈A_p and t∈A_p'} ≤ (H/(pp')+1)|A_p||A_p'|
                                  ≤ 2H δ_pδ_p'.

Also the corresponding single-prime count is ≤2Hδ_p. Thus by summing the diagonal and pair terms,

    Σ_{t∈I_H} Σ_q N_q(t)² ≪_{R,f} H(μ+Σ_q μ_q²) ≪_{R,f} Hμ.

For every L_0≥1, Markov excludes at most O_f(H/L_0) parameters to ensure Σ_q N_q(t)²≪_f L_0 μ. On the remaining large-sieve-good t, Cauchy–Schwarz yields at least N(t)² / Σ_q N_q(t)² ≫_f μ/L_0 distinct q_p. Thus outside at most

    O_f(H^{0.749}log H + H/L_0)                            (2)

parameters, the bank of distinct q has size

    ≫_f H^{0.251}/(L_0 log H).                             (3)

For example L_0=log H gives a bank of at least c_f H^{0.251}/(log H)^2 for all but O_f(H/log H) t in every parameter interval. Taking L_0=H^δ for fixed 0<δ<0.251 instead gives ≫_f H^{0.251−δ}/log H on all but O_f(H^{1−δ}+H^{0.749}log H) parameters. Neither the CRT pair estimate nor the second-moment additive large sieve assumes joint independence.

## 3. Exact simultaneous recurring valuations

For each eligible t and anchor a, select k actual member primes p_i with distinct q_i=q_{p_i}; let d_i=q_i r_i be their true order of 2. Then r_i≤Q^{1−γ}·R^γ, which for sufficiently large H is smaller than every q_i and every selected p_i. In addition the dyadic p-band ensures every q_i is smaller than every p_j. 

Let M≥1 satisfy M<min_i q_i,p_i and 0≤a<M. Set L=lcm(M,r_1,...,r_k). Every q_i and p_i is prime to L. Since r_i|L and d_i=q_i r_i, the tame order of 2^L mod p_i is q_i. Because p_i is ordinary, the lifted order is q_i p_i^{e−1} modulo p_i^e for every e≥1: v_{p_i}(2^{d_i}−1)=1, and the lifting-the-exponent lemma gives v_{p_i}(2^{d_i s}−1)=1+v_{p_i}(s). In particular the powers of 2^L modulo p_i^e form **the full inverse image** of U_{p_i} under reduction to F_{p_i}^×, by equality of orders. The target −2^{−a}f(t) is in U_{p_i} modulo p_i, hence is a power of 2^L at every depth.

Prescribe arbitrary integers h_i≥1. For n=a+Lu, the requirement v_{p_i}(2^n+f(t))=h_i consists of p_i−1 permitted lifts modulo q_i p_i^{h_i} of a single residue modulo q_i p_i^{h_i−1}. Fix one permitted residue per i. The moduli q_i p_i^{h_i} are pairwise coprime. CRT gives an entire progression of u satisfying all exact valuations, and hence an entire progression of positive n with n≡a mod M. Its period T divides L∏_i q_i p_i^{h_i}, which is at most

    M ∏_i d_i p_i^{h_i} < M Q^{Σ_i(h_i+1)}.

A first positive n is at most a+M Q^{Σ_i(h_i+1)} (take 1≤u≤∏q_i p_i^{h_i}). If only v_{p_i}≥h_i is wanted, use q_i p_i^{h_i−1} instead and get period at most M Q^{Σ h_i}. In particular at M=1, a single member prime gives a square contact n≤Q²≤H and infinitely many further contacts. Distinct prescribed primes lift independently. Any row at which the translated integer is zero is automatically excluded by the exact-depth condition, so does not affect the result.

This proves the simultaneous exact-depth theorem with k up to the banks (1) or (3), not merely one witness per row. For fixed common depth 2 and k chosen comparable to H^{0.251}/(log H)^2 as in (3), a first simultaneous exact-square contact has log n=O(H^{0.251}/log H) in a fixed progression; the progression recurs indefinitely. It gives no bound on which other primes divide those rows.

## 4. All small exponent progressions and finite polynomial menus

Let f_1,...,f_J be a fixed finite menu of polynomials satisfying the gcd-of-multiplicities hypothesis. All estimates above are uniform in the anchor a, and the prime bank can be chosen once per H. Apply the large sieve to all f_j and every integer anchor 0≤a<K. (The target residue set depends on the anchor but **not** on M.) The exceptional count is O_{menu}(K H^{0.749}log H). Outside this set each (j,a) has ≫_{menu} H^{0.002}/log H distinct q values available by (1). Given any M≤K smaller than all q_p and p, and any 0≤a<M, assign a total of at most c_{menu}H^{0.002}/log H primes to the various f_j, in arbitrary nonnegative counts. Greedily choose primes from the corresponding banks avoiding previously selected q; there are enough if c_{menu} is sufficiently small. Since one common dyadic prime subband is used, all q_i are distinct and smaller than all p_j, and distinct q imply distinct p. The same L and CRT proof then gives **a common progression of n** on which every assigned exact depth v_{p_i}(2^n+f_{j(i)}(t))=h_i holds. The exact period and first-positive-exponent bounds of §3 are unchanged.

In particular set K=floor(H^{0.251}/(log H)^2). Since all q_p≥(Q/R)^γ≫_R H^{0.251}, this K is less than all q_p for sufficiently large H. Then all but O_{menu}(H/log H) parameters t in *every* interval of H consecutive integers admit simultaneous recurring square-factor banks for every exponent progression of modulus at most K. Taking f_1(t)=t+1 and f_2(t)=t−1 gives simultaneous nonsquarefree terms of both families on every such progression, on a density-one set of translating parameters.

For a smaller menu of anchors one may instead combine (2)–(3), obtaining exceptional count O_{menu}(K(H^{0.749}log H+H/L_0)) and common bank size ≫_{menu}H^{0.251}/(L_0 log H). For any fixed K choose L_0=log H, giving much larger simultaneous banks on every specified fixed progression. For K growing and L_0 chosen larger than K by a divergent factor, the tradeoff is explicit. One may use either this or the deterministic distinct-q estimate, as appropriate.

## 5. Scope and a simpler baseline independent of the sharper density estimates

The substantial input in Lemma 1 is the overlap of the *localized* Ogarko ordinary-prime logarithmic mass with Yang's large-factor density. Their constants have a small but strictly positive margin at γ=0.502. Neither a density assumption on Wieferich primes nor a distributional Artin hypothesis is used. The deduction is explicitly contingent on the two cited December/September 2026 unconditional preprints as stated, rather than on any unverified improvement in this repository.

For linear f(t)=t or t±1, a simpler version without Lemma 1 follows directly from Bachmann's elementary [arXiv:2612.09531v1](https://arxiv.org/html/2612.09531v1), Lemmas 2–4 and the same rank-deficit proof. For p≤Q, ordinary-prime count is ≫Q/log Q using only that proof: choose q=24m+1 prime in [Q/2,Q]. If all such q are ordinary, the prime number theorem in residue class 1 mod 24 suffices. Otherwise a Wieferich q in this interval makes the determinant nonzero by Lemma 3. The upper bound is exp((13+o(1))m²). If one counts every prime in (6m,24m), the rank-profile lower bound would be (13.5+o(1))m² in the logarithm. Removing ordinary primes can cost at most (2m+O(1))log Q per omitted prime, so at least ≫m/log Q ordinary primes occur in that interval. Either way there are ≫Q/log Q ordinary primes in [Q/8,Q]. The product ∏_{j≤c sqrt Q}(2^j−1) has logarithm O(c² Q), so choosing sufficiently small fixed c leaves ≫Q/log Q ordinary primes of order d_p≥c sqrt Q. Use the full subgroup <2> of order d_p, whose linear translate takes exactly d_p residue classes. The same dual additive sieve gives the uniform weaker exception O(H^{3/4}log H), with ≫H^{1/4}/log H distinct ordinary recurring square primes, each recurring individually. The large-factor overlap is what enables the stronger CRT-compatible simultaneous banks and the general polynomial character bound.

All conclusions here allow a sparse exceptional set of fixed translating integers; there is no claim that this set is empty or finite. They do not prove either named family has or fails property P, and in particular do not prove infinitely many squarefree terms of a single fixed shift. The simultaneous square-divisor assertion is a complementary moving-shift statement about nonsquarefree terms and necessary restrictions on potentially eventually-squarefree translates.

## 6. Uniformity for growing squarefree polynomials

For each H, f may instead be a nonconstant polynomial in Z[T], squarefree over Q, of degree D and coefficient height A=max(1,max |coefficients|). Fix 0<η<0.002 and assume

    D ≤ Q^{0.002−η},       D(log(2A)+log(2D))=o(Q),        Q=floor(sqrt H).

These assumptions can hold uniformly over a growing finite menu. Indeed the logarithm of the absolute nonzero integer lc(f)disc(f) is O(D(log(2A)+log(2D))) by Hadamard's bound on the Sylvester resultant matrix of f and f'. It excludes only o(Q/log Q) primes in the fixed band. Each f can use its own remaining subset of the common dyadic bank after this deletion; it still has ≫Q/log Q primes with a uniform constant. At the remaining primes f mod p has its full degree and only simple roots, and the multiplicative-character error is at most O(D sqrt p). Uniformly throughout the band this is o(q_p) because q_p≥p^0.502 and D≤Q^{0.002−η}. Thus δ_p≍q_p/p uniformly and the entire large-sieve, group CRT, and simultaneous lifting argument applies with uniform implied constants.

For a growing menu of size J and K anchors, the deterministic-bank exceptional count is O(J K H^{0.749}log H); the alternative second-moment bank costs O(J K(H^{0.749}log H+H/L_0)). The available common **total** bank sizes remain the minimum per (polynomial,anchor) bank sizes in §§2 and 4, because all primes come from the same dyad and the greedy deletion is across previously chosen q values only. In particular a density-one conclusion follows whenever the displayed exception is o(H). This is a moving-parameter uniformity theorem and supplies no assertion at an arbitrary fixed integer parameter.
