# Signed CRT character coefficients and a quadratic logarithmic all-prime cutoff

This note strengthens the preceding anchored prime-offset sieves unconditionally, by keeping the signed inclusion–exclusion coefficients of near-line Dirichlet zeros instead of treating their contributions as unsigned progression errors.

## 1. The result

Keep a fixed finite menu of integer affine-exponential sequences F_i(n)=A_i a_i^n+B_i with a_i≥2 and nonzero A_i,B_i, a common positive anchor n0 where all values are nonzero and squarefree (either sign), and a prescribed fixed exponent progression containing n0. As in the preceding anchored prime-offset theorem, fixed common factors and primes dividing A_i B_i a_i are dealt with using the anchor-safe local progression. Write u_i=−B_i/(A_i a_i^{n0}), v_i=−B_i/A_i. Optionally choose finitely many directions u_ij=a_i^{b_ij}v_i^{c_ij}≠±1 with integers b_ij,c_ij and k_ij=b_ij+c_ij n0≠0; put D0=max(1,max|k_ij|).

For any fixed 0<ε<1/4, put x=log X, z=log x and Z=ζ x, with ζ>0 fixed and sufficiently small. There is a sufficiently small fixed κ>0 such that for every large X some stride L≤X^ε respecting the fixed progression, with N=floor((X−n0)/L), has at least

  N exp(−C x/z²)/log N

prime offsets r in (N/2,N] giving actual rows n=n0+Lr≤X with the following simultaneous properties.

* All prime squares p² for p≤Y=κ x² are absent from all F_i(n).
* Every new prime divisor p outside the fixed exceptional primes has tame base rank ord_p(a_i)>Z and all chosen direction ranks ord_p(u_ij)>Z/D0.
* No remaining square owner divides L. The exact global Fermat-quotient reduction remains: any remaining owner p outside the fixed exceptional primes is either ordinary for a_i with nonzero Q_p(u_i), or nonordinary simultaneously for a_i and u_i.
* If all u_i≠±1, all ordinary square owners p≤K=N exp(−C' x/z²) are also excluded for sufficiently large fixed C'>C. For each fixed δ>0, prime owners p≡1 mod r with p≤r^{3/2−δ} can also be excluded.

Constants may depend on the fixed data, ε, ζ, κ and chosen δ, but not X. This is a quadratic logarithmic all-prime height for prime-offset rows, not a full squarefree-infinitude result.

## 2. Analytic inputs, definitions and constant order

We use the unconditional log-free zero-density estimate of Thorner–Zaman, [An explicit version of Bombieri’s log-free density estimate and Sárközy’s theorem for shifted primes](https://doi.org/10.1515/forum-2023-0091), [arXiv:2208.11123v4](https://arxiv.org/pdf/2208.11123), Theorem 1.2 and definitions (1.1)–(1.2). For σ≥39/40, U≥3 the total number of zeros β+iγ with β>σ, |γ|≤U across all primitive Dirichlet characters of conductors f≤U, including the conductor-one zeta function, counted with multiplicity, is at most

  1088 (10^421 U^99)^{1−σ}.

Thus for η→0 and σ=1−η this is O(exp(99η log U)) with an absolute constant. We use also the classical Landau–Page theorem as cited in the preceding Page note (Drappeau–Fiorilli, Theorem 1.2): for conductors≤Q and heights≤T a region Re(s)>1−b/log(QT) has at most one zero, necessarily real and simple of a unique primitive real character, for an absolute b>0.

For primitive χ of conductor f, the standard truncated explicit formula gives the interval sum over primes r∈(N/2,N] of χ(r)log r as

  1_{f=1} N/2 − ∑_{|γ|≤T} E_ρ + O(N log²(N f)/T + sqrt N log² N),
  E_ρ=(N^ρ−(N/2)^ρ)/ρ.

Here the sum is over nontrivial zeros of L(s,χ), with multiplicity; 2≤T≤N/2. For the nonprincipal case the truncated formula with (y^ρ−1)/ρ is stated in [Koukoulopoulos, The Distribution of Prime Numbers, Theorem 11.3], also reproduced in [Unconditional correctness of recent quantum algorithms for factoring and computing discrete logarithms](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/unconditional-correctness-of-recent-quantum-algorithms-for-factoring-and-computing-discrete-logarithms/3077F5BD48D1F62000B1ED800EB86308), Lemma A.1. The conductor-one case is the classical truncated zeta explicit formula. Subtract at N and N/2 using the same T, and remove higher powers; the interval quotient removes any issue from zeros near zero. We use the standard unit-strip zero count O(log(f(|t|+2))) (Montgomery–Vaughan Theorem 10.17; also cited in the same article's Lemma A.2). In particular

  |E_ρ| ≤ 6 N/(|γ|+2),

and for zeros β≤1−η the sum of |E_ρ| up to T is O(N^{1−η} log²(N f)) when T≤N. For |γ|≤1 use E_ρ=∫_{N/2}^N t^{ρ−1}dt, and otherwise use |E_ρ|≤2N^β/|γ| and sum the unit-strip zero bound. Fixed half-integer endpoint adjustments, if needed for a version of the explicit formula, cost O(log N) and do not affect these estimates.

We now describe all constants. In §3 we obtain λ≤A κ x/z² for large X with A fixed depending on the menu and ζ, and max w_q≤A_1/z, for fixed κ≤ζ²/2 (A_1 fixed). Enlarge A≥1 if needed. Set deterministic even truncation

  R=2 ceil(1000 A κ x/z²).

Then R≥2000 λ and R∼2000 A κ x/z². Fix B=100 and choose fixed c>0 so small that 99 B c<1/10, also c<b/100 and c<1/100. Set η=c/z and U=T=exp(B R z). Choose κ>0 sufficiently small, after ζ,A,B,c are fixed, that κ<ζ²/2 and for large X

  200 R z ≤ (1−2ε) c x/z.

The estimate on λ in §3 is uniform in the sense that A is independent of sufficiently small fixed κ, with the large-X threshold allowed to depend on κ. Thus this hierarchy is consistent. In particular e^{R z}=X^{o(1)}, T≤N/2, and all relevant moduli will be ≤U. The density estimate with U gives O(exp(R/10)) bad zeros (those with β>1−η) across all such conductors and heights. Here η<1/40 eventually.

## 3. Freeze the Page character support and build low residue weights

Use Q0=T0=exp(b/(4η))=x^{b/(4c)}. The Page region β>1−b/log(Q0T0)=1−2η contains the bad-zero region when f≤Q0 and |γ|≤T0, so there is at most one such exceptional bad zero. Let f_* be its conductor if it exists; omit the exceptional notation otherwise.

Start with

  L0=∏_{q≤Z, q prime} q^{floor(log Y/log q)},   Y=κ x².

We have sqrtY=sqrtκ x<Z, and by the prime number theorem

  log L0 ≤ ϑ(Z)+∑_{j≥2}ϑ(Y^{1/j}) = O(Z)

with constant independent of κ<ζ²/2. Choose ζ sufficiently small that L0≤X^{ε/2}. As in the Page full-direction variant, set Y*=x^20 and freeze all prime factors of f_* in (Z,Y*], taking their descending p−1 closure for primes p>Y and imposing p(p−1)|L for each such closure prime. Take L to be the least common multiple of L0, the fixed anchor-safe local progression modulus, these roots and these p(p−1). The initial logarithmic root mass is ≤log f_*=O(z), and closure depth O(log Y*)=O(z), since each odd prime divisor of p−1 is ≤p/2 and 2 is terminal. Sum of logarithms of children per parent ≤log(p−1). Thus the full extra log cost is O(z²)=o(x), even with repetitions, and L≤X^ε. Every p|L>Y is a closure prime fully frozen modulo ord_{p²}(a_i)|p(p−1) wherever p is outside fixed exceptions, hence square-avoided by the good anchor. Every p|L≤Y will be controlled by the all-prime height sieve.

For each soluble square-contact progression modulo ord_{p²}(a_i) with p≤Y choose an anchor mismatch prime-power coordinate q^e. If q≤Z, the power is contained in L0 (q^e≤Y). If q>Z, then q²>Y so e=1. If such q divides L, its mismatch is frozen automatically. Otherwise exclude one residue of r modulo q, which is allowed since L is invertible mod q. Nonreduced forbidden residues are ignored: all prime offsets exceed Y*. Fixed local exceptions are frozen as in the preceding theorem.

In addition use the direction inventory from the preceding notes: for each fixed direction u=u_ij let Q_ij be the set of prime factors q of ord_p(a_i) for new primes p outside fixed exceptions with ord_p(u)≤T_d=Z/D0. The elementary product of the nonzero numerators of u^d−1 for d≤T_d gives

  ∑_{q∈Q_ij} log q ≪ T_d² ≪ x²,   |Q_ij|≪x².

For q∈Q_ij with Z<q≤Y* and q∤L, exclude the residue solving b_ij+c_ij(n0+Lr)=0 mod q if c_ij≠0 (for large X, q>|c_ij|,|k_ij|); omit nonreduced residues. For q|L and q>Z this congruence is already automatically absent since k_ij≠0 and q>|k_ij|. Small q≤Z will have exact fixed k_ij valuation as before.

Combine all resulting reduced forbidden residue sets B_q modulo distinct primes Z<q≤Y*, q∤L; let b_q=|B_q| and w_q=b_q/(q−1), λ=∑ w_q, D=∏(1−w_q). Retain only sets with b_q>0. Every selected q is coprime to f_*.

With fixed number of families M_0 and directions J_0, a height witness q≤Y comes from p=q or q|p−1. Therefore b_q≤M_0(1+π(Y;q,1))+J_0. For q≤sqrt(YZ), Brun–Titchmarsh gives π(Y;q,1)≪Y/[q log(Y/Z)], and for larger q≤Y trivially π(Y;q,1)≤Y/q. In particular

  max w_q≪ 1/Z + Y/(Z² log(Y/Z)) = O_κ(1/z),

using Y/q²≤1/Z in the upper split. The directions above Y contribute only J_0 per q. Summing by the standard reciprocal-prime-square tail and the reciprocal-prime sum, as in the Page sieve,

  λ ≪ 1 + Y/[Z log Z log(Y/Z)] + Y/[sqrt(YZ) log sqrt(YZ)].

The direction part is O(1): use Mertens from Z to T_d³, then the logarithmic inventory above T_d³. Thus λ≤A κ x/z² for all sufficiently large X with fixed A independent of sufficiently small κ; the last displayed term is O_κ(sqrt x/z)=o(κ x/z²). Hence D≥exp(−2λ)≥exp(−R/1000) and max w_q≤1/4 for large X. The crude bound ∑ b_q≪x^40 holds because q≤x^20 and b_q≪x^20. For any |I|≤R, m_I=∏_{q∈I}q≤exp(20Rz); and summing the CRT class counts b_I=∏ b_q over such subsets gives at most (1+∑b_q)^R≤exp(41Rz) for large X. These bounds remain valid after deleting any selected primes.

## 4. Exact signed primitive-character coefficient, also with an external modulus

For a fixed external modulus M≤exp(Rz) and reduced residue a mod M (M=1 allowed), count prime log-weight in (N/2,N] on r≡a mod M and avoiding all low forbidden sets. If a violates any B_q with q|M the count is zero. Otherwise those q are identically safe and can be removed. Write ℚ_M for remaining selected q with q∤M and D_M=∏_{q∈ℚ_M}(1−w_q). Then

  D_M/D ≤ exp(2 max w_q · log M/log Z) ≤ M^{O(1/z²)}.

In the last bound use max w_q=O(1/z) and log Z∼z. For M=1, D_M=D. For each subset I⊂ℚ_M of size≤j (j=R or R−1), the prescribed congruence and simultaneous forbidden events give exactly b_I reduced classes modulo M m_I by CRT; gcd(M,m_I)=1. The resulting Bonferroni sums bracket the desired count, using nonnegative prime-log weights. Every modulus here is ≤exp(21Rz)≤U and <N/2.

Apply character orthogonality and the interval explicit formula §2. Induced and primitive characters agree on all these primes, since every prime r>N/2 exceeds the modulus. Use the common fixed T for every primitive character; thus each primitive zero has the same scalar E_ρ in every induced occurrence. The uniform per-class error, after separating all bad zeros β>1−η, is

  O(N^{1−η} log²(NU) + N log²(NU)/T + sqrt N log²N).

The total over all truncated classes for this M is O(N exp(−50Rz)) for large X: class weight ≤exp(41Rz), truncation T=e^{100Rz}, N≥2 X^{1−2ε}, so η log N≥200Rz by §2. Polynomial log factors are exp(o(Rz)). This error remains negligible even summed over at most O(exp(Rz)) external moduli.

For each primitive character χ of conductor f, its signed coefficient in the truncated orthogonality sum is zero unless f divides some M m_I. In the nonzero case write f=f_M f_l with f_M|M and f_l a squarefree product of selected q∈ℚ_M, the factors coprime. This decomposition is unique: take the complete f-prime factors whose primes divide M into f_M. If any exponent exceeds its allowable modulus exponent no intersection is possible. Decompose χ=χ_M∏_{q|f_l}χ_q into its local characters, so on prescribed a mod M the first value is fixed. For q|f_l put

  t_q=(q−1)^{-1}∑_{b∈B_q} conjugate(χ_q(b)),  |t_q|≤w_q.

The exact signed coefficient is

  (conjugate(χ_M(a))/φ(M))
    · ∑_{I⊂ℚ_M, |I|≤j, f_l|m_I}
      (−1)^{|I|} ∏_{q|f_l}t_q ∏_{q∈I, q∤f_l}w_q.

For f_l=1 use the empty product. The full (untruncated) coefficient has absolute magnitude at most

  (D_M/φ(M)) ∏_{q|f_l} w_q/(1−w_q).                 (1)

Indeed the full signed sum factors exactly over q outside f_l, producing ∏_{q∤f_l}(1−w_q). This is the critical cancellation.

The error replacing either truncated coefficient by its full value is at most e^{−5R}/φ(M) for large X, uniformly in χ. To verify, let k=ω(f_l). If k≤j, the remaining independent alternating sum differs from its full product by at most e_{j−k+1}(w), where e_s is the elementary symmetric polynomial (ordinary Bonferroni on independent probabilities). Also ∏_{q|f_l}|t_q|≤λ^k/k!. Thus the difference is at most

  λ^{j+1}/[k!(j−k+1)! φ(M)] ≤ (2λ)^{j+1}/[(j+1)! φ(M)].

If k>j, the truncated coefficient is absent and the full coefficient itself is at most λ^k/[k! φ(M)], bounded by λ^{j+1}/[(j+1)! φ(M)] since j+1≥R≫λ. With R≥2000λ, both upper bounds are ≤(2e/2000)^R/φ(M)<e^{-5R}/φ(M). The same argument covers the principal coefficient f=1. Characters with impossible conductor support have both coefficients zero.

There are at most O(exp(R/10)) bad zeros by §2, each |E_ρ|≤6N. Hence replacing all truncated bad coefficients by their full values (and similarly the principal main coefficient) introduces O(N exp(−4R)/φ(M)), which is o(D N/φ(M)) because D≥exp(−R/1000). This is in addition to the preceding uniform CRT error O(N exp(−50Rz)).

We may treat the single Page exceptional real zero separately if it exists. Since all selected q are coprime to f_*, it can appear only when f_*|M, then its coefficient is simply D_M conjugate(χ_*(a))/φ(M). The resulting principal plus exceptional contribution is a nonnegative quantity between 0 and D_M N/φ(M), because 0≤E_β≤N/2. For M=1 it is exactly D N/2 (no exceptional term).

## 5. Bounding remaining near-line zeros after signed cancellation

For large x, max w_q/(1−w_q)≤z^{-1/2}; since each prime q≤x^20, (1) yields

  |full coefficient| ≤ (D_M/φ(M)) exp(−a_z log f_l),
  a_z=(log z)/(40z).

Write W=max(log f, log(|γ|+2)) and V=log Q0=b/(4η), a fixed positive multiple of z. Each non-Page bad zero has W>V by §2–3 and the definition of the single Page exception. The interval scalar |E_ρ|≤6N exp(−log(|γ|+2)). If W≥2 log M, then either W=log f, hence log f_l≥log f−log M≥W/2, or W=log(|γ|+2) and the scalar itself has the stronger decay exp(−W). In either case the full coefficient times scalar is bounded by

  (6D_M N/φ(M)) exp(−a_z W/2).

Count these zeros by dyadic bands W∈[2^k V,2^{k+1}V], k≥0. The log-free density bound applied with conductors and heights ≤exp(2^{k+1}V) gives count O(exp(198η·2^k V)) in the band. Since a_z/2≫198η, for sufficiently large x the sum of the normalized bounds is

  O(∑_{k≥0} exp(−a_z 2^k V/4)) = o(1),

as a_z V grows like a positive constant times log z. This also bounds the part with W≥2 log M uniformly in M. In particular if log M≤V/2, every non-Page bad zero is in this decaying part.

For any M, the other part V<W<2 log M has at most O(exp(198η log M)) zeros by the same density bound with conductor and height cap M², whenever this interval is nonempty; the count is zero if M is small. Their full coefficient times scalar is crudely ≤6D_M N/φ(M) per zero. As D_M/D≤M^{O(1/z²)}≤M^{C_2 η} for fixed C_2 and large X, the preceding estimates prove:

* With M=1, both truncated sums equal (1+o(1))D N/2, yielding this asymptotic for the surviving low-sieve prime log-weight.
* With arbitrary reduced a mod M, M≤exp(Rz), the actual prime log-weight satisfying the low sieve and r≡a mod M is at most

  C_3 D N M^{C_4 η}/φ(M) + O(N exp(−50Rz)),            (2)

for fixed constants C_3,C_4. The bound also holds if a violates a low condition, when the actual count is zero. This follows from upper Bonferroni, the bounded principal plus Page term, the absolute estimates on all other bad zeros, and the controlled truncation/CRT errors. The truncation error O(N exp(−4R)/φ(M)) is absorbed in the main upper bound. All constants are independent of M and a. Note the factor M^{C_4η} tends to a vanishing exponent and will be harmless in domain-specific tail sums; we have not used an unjustified PNT relative estimate for each progression.

## 6. Complete the direction constraints

For a remaining direction prime q in Q_ij with q>Y* and q∤L, impose the one reduced forbidden residue as in §3 (nonreduced residues are impossible for prime offsets when q<N/2; for very large q raw counting covers all residues). For Y*<q≤exp(Rz), apply (2) with M=q. The sum of main upper bounds across the fixed inventory is o(DN): using ∑_{q∈∪Q_ij} log q≪x² and C_4η→0,

  ∑_{q>Y*} q^{C_4η}/(q−1) ≪ x²/[(Y*)^{1−C_4η} log Y*] = o(1).

There are O(x²) inventory moduli, so the error sum is o(DN). For q>exp(Rz), raw integer counts give at most O(x²(N exp(−Rz)+1)) exceptional offsets, also o(DN/log N). Large q|L are already safe because k_ij is fixed nonzero and q>|k_ij|. Therefore the log-weight remaining is still (1+o(1))DN/2.

To conclude rank avoidance, all ranks d≤Z divide L0, so a new prime contact with such a rank would imply a contact at the anchor. For a chosen direction u_ij at a new prime p with ord_p(u_ij)≤T_d, every q dividing d=ord_p(a_i) appears in Q_ij. The imposed congruences and frozen q≤Z guarantee gcd(d,b_ij+c_ij n)| |k_ij|: for large q the exponent is nonzero mod q; for q≤Z its valuation agrees with that of fixed k_ij (L0 is divisible by q^{v_q(k_ij)+1} when needed, with q unital otherwise). Since v_i≡a_i^n modp, we would have d≤|k_ij|ord_p(u_ij)≤D0T_d=Z, contradiction. Thus all chosen direction ranks exceed T_d. This keeps the previous full logarithmic rank improvement.

## 7. Optional near-linear ordinary square cutoff

Suppose every u_i≠±1. For an ordinary p>Y outside fixed exceptions and p∤L, its soluble square-contact class in r has period M_p=pD_p, where D_p=ord_p(a_i^L)|p−1 and ord_p(u_i)|D_p. This is the standard ordinary lift from the previous theorem; p∤L means the lift retains the factor p. Primes dividing L are already square-avoided by height or complete frozen order.

For Y<p≤K0=exp(Rz/2), we have M_p≤p²≤exp(Rz). A nonreduced residue modulo M_p contains no primes r>N/2; otherwise use (2) with M=M_p before deleting the high direction constraints, which only overcounts eventual survivors. The sum of errors O(N exp(−50Rz)) over p≤K0 is o(DN). The sum of main upper terms is also o(DN), by a slightly weighted version of the rational-target rank tail:

  ∑_{p>Y, contact soluble} (p D_p)^{C_4η}/φ(p D_p) = o(1).    (3)

For clarity, for a fixed rational u≠±1 write d_p=ord_p(u). In a dyadic prime interval W<p≤2W, the number of p of given d_p=d is O_u(d/log W), by the numerator product u^d−1 (nonzero and log height O_u(d)). For d≤sqrt W sum 1/d over these primes to get O_u(sqrt W/log W); for d>sqrt W the same bound follows from π(2W)≪W/log W. Since D_p is a multiple of d_p and pD_p≤p², use (pD_p)/φ(pD_p)≪loglog(3p) to obtain the dyadic upper bound

  ∑_{W<p≤2W} (pD_p)^{C_4η}/φ(pD_p)
      ≪ W^{−1/2+2C_4η} loglog(3W)/log W.

Eventually 2C_4η<1/4, so summing dyads W≥Y gives O(Y^{−1/2+2C_4η} loglog(3Y)/log Y)=o(1) because η=c/z and log Y∼2z. This proves (3) uniformly in varying L. The same calculation for η=0 gives both needed unweighted tails for 1/φ(pD_p) and 1/(pD_p) (without the loglog factor in the latter).

For K0<p≤N^{1/4}, use raw Brun–Titchmarsh in the one reduced contact class modulo pD_p≤sqrt N. Its total prime-offset count is

  ≪ (N/log N) loglog(3K0)/(sqrt K0 log K0) = o(DN/log N),

since D≥exp(−R/1000) and K0=exp(Rz/2). Nonreduced prime offsets remain impossible. For p>N^{1/4}, the raw integer class count is at most N/(pD_p)+1 even when the residue is nonreduced. The first terms sum to O(N^{7/8}/log N)=o(DN/log N). The +1 charge across p≤K for fixed families is O(π(K)); take

  K=N exp(−C' x/z²)

with C' large relative the fixed exponent in D≥exp(−2Aκ x/z²), hence π(K)=o(DN/log N). Raw counts cost at most log N each in log-weight. Thus all ordinary squares through K are absent on the remaining rows, retaining the same count order.

## 8. Global owner structure and actual rows

As in the preceding prime-offset theorem, with no remaining owner p|L, its square contact implies

  Lr Q_p(a_i)=Q_p(u_i) mod p.

Thus nonordinary a_i requires nonordinary u_i, and ordinary a_i with Q_p(u_i)=0 implies p=r. Those diagonal exceptions are negligible: for r=p prime, the contact forces p to divide the fixed-per-stride numerator u_i−a_i^L, nonzero for large L. Its log height is O(L), so at most O(L/log N) prime r>N/2 arise, negligible as L≤X^ε, N≥X^{1−ε}/2. This argument also works when u_i=±1. Fixed exceptions remain frozen.

If all u_i≠±1 and p≡1 mod r with p≤r^{3/2−δ}, then p−1=kr with k≪N^{1/2−δ}, and the contact a_i^{Lr}≡u_i modp gives u_i^k≡1 modp. The product of the nonzero numerators of u_i^k−1 for k through O(N^{1/2−δ}) has log height O(N^{1−2δ}). Each such p>N/2 identifies at most one prime r>N/2 for large N (two such factors of p−1 would exceed p in this range). Thus O(N^{1−2δ}/log N) prime offsets suffice for the deletion when 0<δ<1/2; larger δ follows by monotonicity. This is o(DN/log N) and includes ordinary or nonordinary contacts, even at valuation one.

After all these deletions the prime log-weight is at least (1+o(1))DN/2. Each offset weighs ≤log N, so the number of actual offsets is at least N exp(−C x/z²)/log N after increasing the fixed C. This completes the theorem.

The key strengthening is the exact product decay of full signed character coefficients for large primitive conductors. It allows a log-free dyadic zero-density sum in place of a uniform zero-free estimate for every progression. The theorem remains unconditional even for unknown nonordinary primes at the stated all-prime cutoff. Ordinary singleton squares above K and nonordinary squares above Y remain uncontrolled, so no fixed-shift squarefree-infinitude or Erdős #1102 closure follows.
