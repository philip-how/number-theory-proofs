# Full signed CRT coefficients and the quadratic-loglog all-prime height

This gives a stronger and simpler unconditional refinement of [the preceding signed-character prime-offset anchor sieve](dyadic-anchor-signed-character-density-sieve.md). Instead of estimating near-line zeros separately or estimating progression errors uniformly, it combines exact signed character coefficients with the sum of all Dirichlet zero contributions weighted by their real parts.

## 1. Statement

Keep the fixed finite affine-exponential menu F_i(n)=A_i a_i^n+B_i (a_i≥2, A_i B_i≠0), common positive integer anchor n0 where every value is nonzero and squarefree (either sign), prescribed fixed exponent progression containing n0, and normalized rational targets u_i=−B_i/(A_i a_i^{n0}), v_i=−B_i/A_i of the preceding prime-offset theorem. Fixed primes dividing coefficients and bases are handled by the anchor-safe local progression as in that theorem. Optionally choose finitely many directions u_ij=a_i^{b_ij} v_i^{c_ij}≠±1 with fixed integers b_ij,c_ij and k_ij=b_ij+c_ij n0≠0. Put D0=max(1,max|k_ij|).

Fix 0<ε<1/4 and write x=log X, z=log x, Z=ζ x, where fixed ζ>0 is sufficiently small. For a sufficiently small fixed κ>0 and every large X, there is a stride L≤X^ε respecting the exponent progression, with N=floor((X−n0)/L), and at least

    N exp(−C x/z)/log N

prime offsets r in (N/2,N] giving actual rows n=n0+Lr≤X with these simultaneous properties.

* All prime squares p² for primes p≤Y=κ x² z are absent from all F_i(n).
* Every new prime divisor outside the fixed exceptions has tame base rank ord_p(a_i)>Z and all chosen direction ranks ord_p(u_ij)>Z/D0.
* No remaining square owner divides L. The global normalized Fermat-quotient reduction continues: each remaining owner outside fixed exceptions is either ordinary for a_i with nonzero Q_p(u_i), or nonordinary for both a_i and u_i.
* If all u_i≠±1, all ordinary square owners p≤K=N exp(−C' x/z) are also excluded for sufficiently large fixed C'>C. For each fixed δ>0 one can also exclude prime owners p≡1 mod r with p≤r^{3/2−δ}.

This reaches a quadratic-loglog all-prime height for actual prime-offset rows, matching the scale of the earlier unrestricted integer anchor sieve while retaining prime-offset global reductions. The surviving relative fraction is allowed to decrease. No whole fixed-shift squarefree theorem follows.

## 2. Analytic inputs and the weighted sum of all zeros

We use Thorner–Zaman, [An explicit version of Bombieri’s log-free density estimate and Sárközy’s theorem for shifted primes](https://doi.org/10.1515/forum-2023-0091), [arXiv:2208.11123v4](https://arxiv.org/pdf/2208.11123), **Corollary 6.1**, with definitions (1.1)–(1.2). For U≥3 and σ≥0 the total count of nontrivial zeros ρ=β+iγ with β>σ and |γ|≤U across all primitive characters of conductors f≤U, including ζ for f=1 and counting all multiplicities, is at most

    1088 (10^421 U^127)^{1−σ}.                         (2.1)

The absolute constants are not important; the log-free feature is essential.

Let U≤N^{1/1000}, and denote the full corresponding collection of zeros by ℤ(U). The standard functional equation and nonvanishing on Re(s)=1 place all nontrivial zeros in 0<β<1. For δ=1−β, (2.1) implies

    A(t)=#{ρ∈ℤ(U):δ≤t} ≤ 1088 exp(t log(10^421 U^127)),   0<t≤1,

with equality-boundaries interpreted by continuity from above. For large N we have log(10^421 U^127)≤(log N)/4. For L_N=log N and v=L_N or L_N/2, integration of this cumulative bound gives

    ∑_{ρ∈ℤ(U)} e^{-vδ}
      = e^{-v} A(1) + v∫_0^1 e^{-vt} A(t) dt
      = O(1),                                             (2.2)

uniformly in U,N. Indeed the exponent in the integral is at most −(v−L_N/4)t≤−v t/2. This elementary weighted consequence of log-free density is why no separation into “good” and “bad” zeros will be needed. It also gives, for any δ0>0, a bound O(exp(−δ0 L_N/2)) when the sum with v=L_N is restricted to δ≥δ0, by factoring e^{-δ0 L_N/2} and using the v=L_N/2 bound.

For the interval (N/2,N], write

    E_ρ=(N^ρ−(N/2)^ρ)/ρ.

By the integral representation for |γ|≤1 and direct denominator bound otherwise,

    |E_ρ|≤6 N^β/(|γ|+2).

It follows in particular that ∑_{ℤ(U)}|E_ρ|=O(N). The tail with δ≥δ0 is O(N exp(−δ0 log N/2)); the tail with |γ|>H is O(N/H).

We use the standard explicit formula: for primitive χ of conductor f, and a truncation T_χ between T and 2T with 2≤T≤N/4,

    ∑_{r∈(N/2,N], r prime} χ(r)log r
      = 1_{f=1} N/2 − ∑_{|γ|≤T_χ} E_ρ
        + O(N log²(2NfT)/T + sqrt N log²N).                (2.3)

The nonprincipal formula follows directly by subtracting the formula with (y^ρ−1)/ρ at the two endpoints, as stated in Koukoulopoulos, The Distribution of Prime Numbers, Theorem 11.3, and reproduced in [Unconditional correctness of recent quantum algorithms for factoring and computing discrete logarithms](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/unconditional-correctness-of-recent-quantum-algorithms-for-factoring-and-computing-discrete-logarithms/3077F5BD48D1F62000B1ED800EB86308), Lemma A.1. For ζ use the usual truncated Riemann–von Mangoldt formula. An adjusted T_χ within [T,2T] may be chosen where needed for a truncated formula, but crucially use the same height for both endpoints and every later induced occurrence of this primitive character. The interval quotient cancels endpoint-independent constants and removes any small-denominator issue near zero. Removing higher prime powers costs O(sqrt N log²N). Formula (2.3) and its implied constants are uniform over the conductors under consideration.

We also use the ordinary Landau–Page theorem (Drappeau–Fiorilli, Theorem 1.2; see the earlier Page note). At conductor and height cutoff Q0=T0=exp(sqrt x), there is at most one zero in β>1−b/(2sqrt x) for an absolute b>0, necessarily real and simple from a unique primitive real character. Denote its conductor f_* if it exists. This Page choice is just for removing the one potentially anomalous zero from the low-sieve count, not for a uniform PNT error estimate.

## 3. Freeze small coordinates and Page support; combine prime-power forbidden sets

Choose ζ small enough that the following base stride has log≤ε x/2 for large X, and put Y=κ x² z:

    L0=∏_{q≤Z, q prime} q^{floor(log Y/log q)}.

Because Y^{1/3}=o(Z), prime number theorem estimates give

    log L0 ≤2ϑ(Z)+∑_{j≥3}ϑ(Y^{1/j})=O(Z),

with constant independent of sufficiently small fixed κ. In particular L0≤X^{ε/2}. Set Y*=x^20. Freeze all prime factors of f_* in (Z,Y*] and their descending p−1 closure for primes p>Y by taking L the least common multiple of L0, the fixed anchor-safe local progression modulus, the initial new factors, and p(p−1) for every closure prime p>Y. This construction was proved in the full-direction Page note. The initial log mass is ≤sqrt x; the depth is O(z) by strict descent (odd prime children at most half their parent), and each level's child log mass ≤parent log mass. Thus extra log cost O(sqrt x z)=o(x) and L≤X^ε. All p|L>Y are completely order-frozen at the squarefree anchor, hence square-avoided. All p|L≤Y will be covered by the height sieve; fixed exceptions remain anchor-frozen. For large X,N≥X^{1−ε}/2.

Every soluble square-contact class for p≤Y has an anchor mismatch prime-power coordinate q^e with q^e≤Y, since ord_{p²}(a_i)|p(p−1) outside fixed exceptions. If q≤Z it is frozen by L0; if q>Z then e≤2 because Z³>Y. If such q divides L we must check the **entire q^e** is frozen. For these q with e=2, we may and do multiply L by one more factor q for every newly frozen q>Z with q²≤Y. Only root/closure primes can occur here, and the total extra log cost is bounded by the already established O(sqrt x z). Thus every newly frozen height mismatch is completely frozen. The p(p−1) complete freezing of p|L>Y is unchanged. For nonfrozen q>Z we exclude the one residual congruence of r modulo q^e.

Direction constraints are as in the earlier full-direction theorem. Set T_d=Z/D0. Each fixed direction u=u_ij gives an inventory Q_ij of primes q dividing ord_p(a_i) for new primes outside fixed exceptions with ord_p(u)≤T_d, with

    ∑_{q∈Q_ij} log q ≪ T_d² ≪ x²,    |Q_ij|≪x².

This follows by the fixed numerator product of u^d−1 for d≤T_d. For q∈Q_ij with Z<q≤Y*, q∤L, exclude the residue solving b_ij+c_ij(n0+Lr)=0 mod q when c_ij≠0. These are first-depth constraints. For q|L and q>Z direction congruence is already impossible since q>|k_ij|. Nonreduced exclusions at low prime powers are ignored, since prime offsets r>N/2 exceed Y*.

For every selected q>Z combine all forbidden constraints modulo s_q=q^{e_q}, where e_q=2 if q²≤Y, and e_q=1 otherwise. First-depth residues are lifted to the units modulo q² if needed. Let B_q be the union of reduced forbidden residues, b_q=|B_q|, w_q=b_q/φ(s_q). Keep only b_q>0. All selected q≤Y*, q∤L and q∤f_*. For a fixed q≤Y, height first-depth witnesses number ≤M_0(1+π(Y;q,1)), because q=p or q|p−1, and second-depth witnesses number ≤M_0π(Y;q²,1), because q²|p−1. Directions add at most J_0 first-depth residues, with M_0,J_0 fixed. Consequently

    w_q ≤ [M_0(1+π(Y;q,1))+J_0]/(q−1)
            + M_0 π(Y;q²,1)/φ(q²)

when the second term is relevant; for q>Y only direction residues occur. The second term is O(Y/q^4) by the trivial bound, so its total over q>Z is O(Y/Z³)=o(1).

Split first-depth height sums at q=sqrt(YZ). Below that split Brun–Titchmarsh gives π(Y;q,1)≪Y/[q log(Y/Z)], and above it trivial π(Y;q,1)≤Y/q gives Y/q²≤1/Z. Thus

    max w_q = O(κ/ζ²)+o(1),

since Y/(Z² log(Y/Z))≪κ/ζ², and by summing reciprocal prime-square tails and reciprocal-prime sums,

    λ=∑w_q ≪ 1 + Y/[Z log Z log(Y/Z)]
                    + Y/[sqrt(YZ) log sqrt(YZ)].

The direction sum contributes O(1), by Mertens through T_d³ and inventory above; wild terms are O(1) by Mertens. The last term is O_κ(sqrt(x/z))=o(κ x/z). We therefore have

    λ ≤ A κ x/z

for fixed A≥1 independent of sufficiently small fixed κ (large-X threshold allowed to depend on κ). Choose κ small enough that max w_q≤1/4 for large X. Then D=∏(1−w_q)≥exp(−2λ). The crucial low modulus structure is a product of pairwise coprime prime powers s_q with exponents≤2, no more than one event per q.

## 4. Constants and error hierarchy

Take deterministic even R=2 ceil(1000 A κ x/z). In particular R≥2000λ and D≥exp(−R/1000). For any subset I of at most R low primes, m_I=∏_{q∈I}s_q≤exp(40Rz). The number b_I=∏_{q∈I}b_q of CRT classes summed over all such subsets is at most (1+∑b_q)^R≤exp(61Rz), since b_q≤q²≤x^40 and at most x^20 selected primes. These upper bounds remain true after deleting any low coordinates.

Use T=exp(100Rz) and U=2T. Since Rz∼2000 Aκ x, choose κ still smaller if necessary (after ζ,A,ε fixed) that U≤N^{1/1000} for all sufficiently large X. This is possible because log N≥(1−ε)x−O(1). This condition both ensures the weighted density estimate (2.2) and allows all relevant modulus products and event-modulus errors. We have U≤N^{1/1000}, hence T≤N/4 and sqrt N log² N is dominated by N log²(2N U)/T.

## 5. Exact signed character coefficient with arbitrary external modulus

Consider a reduced residue a mod an external integer M≤exp(Rz), M=1 allowed. We want an upper estimate for prime log-weight satisfying both r≡a mod M and low avoidance. Delete every low coordinate q dividing M, whether or not its forbidden congruence is forced (this only enlarges the set, and avoids any issue from partial overlap with q²). Let ℚ_M be the remaining q with q∤M and D_M=∏_{q∈ℚ_M}(1−w_q). Then

    D_M/D ≤ exp(2 max w_q · log M/log Z) ≤ M^{C_1/z}

for a fixed C_1 and all large X, since max w_q≤1/4 and log Z∼z. For M=1 no coordinates are removed, so this count is the actual low-sieve count.

For j=R or R−1, apply the signed Bonferroni sums over |I|≤j, I⊂ℚ_M, using nonnegative prime-log weights. The forbidden intersection plus the prescribed a gives b_I classes modulo M m_I by CRT, gcd(M,m_I)=1. Every modulus is ≤exp(41Rz)≤U and <N/2. Apply character orthogonality and (2.3). Induced and primitive character values agree on all these primes since r>N/2 exceeds the modulus. Summed explicit-formula errors per external M cost

    O(N exp(−35Rz)),

using the class total exp(61Rz), T=e^{100Rz}, and log²(2NU)=exp(o(Rz)). This remains negligible even over O(exp(Rz)) external moduli.

For a given primitive character χ of conductor f to appear, its conductor must divide some M m_I. Necessarily f=f_M f_l with f_M|M and f_l a product of powers of selected q∈ℚ_M, each exponent at most e_q≤2, and gcd(f_M,f_l)=1. If this is impossible, its coefficient vanishes. Let J_f be the q support of f_l, k=|J_f|. Factor χ into χ_M and local primitive χ_q at q∈J_f (induced modulo s_q for the residue evaluation). Put

    t_q = φ(s_q)^{-1} ∑_{b∈B_q} conjugate(χ_q(b)),   |t_q|≤w_q.

The exact coefficient in the truncated signed orthogonality sum is

    [conjugate(χ_M(a))/φ(M)] ·
      ∑_{I⊂ℚ_M, |I|≤j, J_f⊂I}
         (−1)^{|I|} ∏_{q∈J_f} t_q ∏_{q∈I\J_f} w_q.

The full signed coefficient is obtained by unrestricted subsets and **factors**. Its absolute magnitude is at most

    D_M/φ(M) · ∏_{q∈J_f} w_q/(1−w_q).                   (5.1)

This exact factorization is the key. Each q-local factor is ≤1/3 by the choice of κ. The formula includes the trivial character f=1, which has full coefficient D_M/φ(M).

Replacing either truncated coefficient by the full product makes error at most e^{-5R}/φ(M). For k≤j the remaining alternating binomial on independent probabilities has remainder at most e_{j−k+1}(w), so using ∏_{q∈J_f}|t_q|≤λ^k/k! gives error

    ≤ λ^{j+1}/[k!(j−k+1)! φ(M)]
    ≤ (2λ)^{j+1}/[(j+1)! φ(M)] ≤ e^{-5R}/φ(M).

For k>j, the truncated coefficient is zero and the full coefficient ≤λ^k/[k! φ(M)]≤λ^{j+1}/[(j+1)!φ(M)], since j+1≥R≥2000λ. These statements also cover λ=0 by the obvious empty-set convention.

Now sum these coefficient errors over the principal main term N/2 and all actual primitive zeros in (2.3). The weighted zero sum from §2 bounds the latter's total scalar magnitude by O(N), regardless of how many zeros there are. Thus total replacement error is O(N exp(−5R)/φ(M))=o(D N/φ(M)), **without an absolute zero count**. We have proved the uniform upper bound

    prime log-weight satisfying the low sieve and r≡a mod M
      ≪ D N M^{C_1/z}/φ(M) + O(N exp(−35Rz)).           (5.2)

Indeed each full zero coefficient has magnitude ≤D_M/φ(M) by (5.1), their total scalar magnitude is O(N), and the principal main term obeys the same bound. Bonferroni gives upper bound for the enlarged low sieve with overlapping primes dropped, hence also for the true simultaneous count. This uses no assumption about the sign of any exceptional contribution.

## 6. The exact low-sieve asymptotic (M=1)

For M=1, the coefficient of the principal main term is D, and every zero coefficient is at most D times the product in (5.1), now f_l=f. The single Page zero from §2 is absent: its conductor f_* cannot divide any low product, because every selected q is coprime to f_* and f_*>1. Thus for the remaining contributing zeros with f≤exp(sqrt x) and |γ|≤exp(sqrt x), the Page zero-free gap δ=1−β≥b/(2sqrt x) holds. Their total scalar magnitude is O(N exp(−c sqrt x)) by the weighted density tail in §2.

For zeros with |γ|>exp(sqrt x), irrespective of f, their total scalar magnitude is O(N exp(−sqrt x)) by the same weighted sum and the height denominator. The only other contributing zeros have f>exp(sqrt x). Each local prime-power conductor factor has size at most x^40, so |J_f|≥log f/(40z)>sqrt x/(40z). Since every ratio w_q/(1−w_q)≤1/3, (5.1) bounds their coefficient by

    D exp(−(log 3)sqrt x/(40z)) = o(D)

uniformly. Again their total scalar magnitude before this coefficient is O(N). Hence all zero contributions combined are o(DN). This argument does not discard the signed factor product or claim uniform relative progression asymptotics.

The two Bonferroni truncated sums therefore both equal (1+o(1))DN/2, with negligible coefficient replacement and CRT errors from §5. As nonnegative log-weight is bracketed by them, the actual surviving low-sieve prime log-weight is (1+o(1))DN/2.

## 7. Complete the full direction constraints

For remaining direction primes Y*<q≤exp(Rz) in the inventories Q_ij and q∤L, use the one reduced forbidden residue and (5.2) with M=q. Nonreduced residues contain no prime offset because q<N/2. The main sum of upper bounds is o(DN), since

    ∑_{q>Y*, q∈∪Q_ij} q^{C_1/z}/(q−1)
      ≪ x² / [(Y*)^{1−C_1/z} log Y*] = o(1)

by the logarithmic inventory. The O(x²) error terms are negligible. For q>exp(Rz) raw integer counts give at most O(x²(N exp(−Rz)+1)) bad offsets, o(DN/log N). Any q|L outside Z is already safe because q>|k_ij| and b_ij+c_ij n≡k_ij modq. Thus the surviving log-weight is still (1+o(1))DN/2.

All base ranks d≤Z divide L0, hence new p cannot have such a rank (contact would transfer to the anchor). For a new p with direction rank ord_p(u_ij)≤T_d, every q|d=ord_p(a_i) occurs in Q_ij, so the imposed constraints and frozen small q imply gcd(d,b_ij+c_ij n)| |k_ij|. For q≤Z dividing k_ij, L0 eventually contains q^{v_q(k_ij)+1}, giving the exact valuation; otherwise q∤k_ij gives a unit. Since v_i≡a_i^n modp we get d≤|k_ij|ord_p(u_ij)≤Z, contradiction. Thus all desired direction ranks exceed T_d=Z/D0.

## 8. Optional near-linear ordinary cutoff

Suppose all u_i≠±1. For ordinary p>Y, p∤L, outside fixed exceptions, a soluble square-contact class in r has period M_p=pD_p, where D_p=ord_p(a_i^L)|p−1 and ord_p(u_i)|D_p, by the ordinary order lift. Any p|L is already square-avoided. Set K0=exp(Rz/2). For Y<p≤K0, M_p≤p²≤exp(Rz); nonreduced residue classes contain no prime offset, and the reduced residue can be counted by (5.2) before imposing high direction exclusions. Summed CRT errors over p≤K0 are negligible, and the main upper bound sum is o(DN):

    ∑_{p>Y, contact soluble} (p D_p)^{C_1/z}/φ(p D_p) = o(1).

To see this directly, for rational nonroot-of-unity u and d_p=ord_p(u), in a dyadic prime interval W<p≤2W each d_p=d occurs for O_u(d/log W) primes, by the nonzero numerator of u^d−1. For d≤sqrt W sum 1/d to get O_u(sqrt W/log W), and for d>sqrt W get the same from the prime count. As D_p≥d_p, pD_p≤p², and (pD_p)/φ(pD_p)≪loglog(3p), the dyadic sum is

    O_u(W^{−1/2+2C_1/z} loglog(3W)/log W).

Summing dyads W≥Y yields o(1) uniformly in L, since the exponent approaches −1/2 and log Y=O(z). With the weight exponent zero we also obtain the previously used ordinary rank tails (for 1/(pD_p) the loglog factor is unnecessary).

For K0<p≤N^{1/4}, raw Brun–Titchmarsh counts of prime offsets in the one reduced class modulo pD_p≤sqrt N cost

    O((N/log N) loglog(3K0)/(sqrt K0 log K0)) = o(D N/log N),

since D≥exp(−R/1000). Nonreduced prime classes are absent. For p>N^{1/4}, use raw integer count N/(pD_p)+1, whose first terms sum to O(N^{7/8}/log N); the +1 charge for p≤K is O(π(K)) across the fixed menu. Choose K=N exp(−C' x/z) with C' sufficiently larger than 2Aκ so this charge is o(DN/log N). All these losses are negligible after converting to log-weight. Hence all ordinary square owners through the claimed near-linear cutoff are absent.

## 9. Remaining global reductions and scope

Every p|L is square-avoided by the height sieve or complete order freezing. For any remaining square contact the normalized Fermat quotient relation gives Lr Q_p(a_i)=Q_p(u_i) modp, so nonordinary a_i implies nonordinary u_i, and ordinary a_i with Q_p(u_i)=0 forces p=r. Diagonal p=r yields p|numerator(u_i−a_i^L), nonzero for large L and of log height O(L), since u_i fixed and a_i≥2. Thus O(L/log N) such prime r are excluded, negligible relative DN/log N. Fixed exceptional primes already have local freezing.

For all u_i≠±1 and any fixed 0<δ<1/2, a contact with p≡1 modr and p≤r^{3/2−δ} gives p−1=kr with k≪N^{1/2−δ} and u_i^k≡1 modp. The nonzero numerator product for these k has log height O(N^{1−2δ}); each candidate p>N/2 determines at most one prime r>N/2 for large X because two such factors of p−1 would exceed p. Thus O(N^{1−2δ}/log N) diagonal-branch prime offsets suffice, also negligible; larger δ follows by monotonicity.

The final remaining prime log-weight is at least (1+o(1))DN/2, proving the row count N exp(−C x/z)/log N after dividing by log N and enlarging the fixed C. All analytic inputs are unconditional. No unrestricted nonordinary square owner above Y or ordinary singleton owner above K is controlled, so the fixed-shift squarefree-infinitude and eventual/all-squarefree questions remain unresolved.
