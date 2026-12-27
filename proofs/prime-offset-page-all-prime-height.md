# A Landau–Page anchored prime-offset sieve beyond every loglog power

An unconditional all-prime height extension of the anchored prime-offset and weighted BV sieves. The price for the much larger cutoff is a subexponential loss in the number of surviving prime offsets, not fixed positive relative density. This is a partial fixed-shift theorem, not full squarefree infinitude.

## 1. Statement

Keep a fixed finite affine-exponential menu F_i(n)=A_i a_i^n+B_i with integer a_i≥2, A_i≥1, B_i≠0, gcd(A_i a_i,B_i)=1 as in the earlier normalized theorem, and one common positive integer anchor n0 at which all F_i(n0) are nonzero and squarefree (allow either sign). As in preceding notes, normalize away fixed common factors and require the fixed finite local exceptions to be avoided at the anchor. Write u_i=−B_i/(A_i a_i^n0), and v_i=−B_i/A_i. Fix an allowed exponent progression containing n0, finitely many rational directions u_ij=a_i^{b_ij}v_i^{c_ij}≠±1 with integer b_ij,c_ij and k_ij=b_ij+c_ij n0≠0, and 0<ε<1/4.

Put x=log X, z=log x, Z=ζx with sufficiently small fixed ζ>0, and

Y=κ x^{3/2}z,    T=x^{3/4},

where κ>0 is sufficiently small depending on the menu, ζ and ε. For every sufficiently large X there is a positive stride L≤X^ε respecting the prescribed progression, with N=floor((X−n0)/L), such that at least

   N exp(−C sqrt(x)/z)/log N

prime offsets r∈(N/2,N] give actual rows n=n0+Lr≤X satisfying:

(a) all F_i(n) avoid every prime square p² with p≤Y;
(b) any new prime divisor p∤F_i(n0), outside the fixed excluded primes, has ord_p(a_i)>Z and all its chosen direction ranks ord_p(u_ij)>T;
(c) the previously proved global nonordinary-lift reduction continues to hold: any remaining square owner is either ordinary with nonzero Fermat quotient of the normalized target u_i, or simultaneously nonordinary for a_i and u_i (and p∤L);
(d) if every u_i≠±1, then for any fixed δ>0 one may also exclude all square owners p≡1 mod r with p≤r^{3/2−δ}.

C is a fixed constant; assertions with δ are for fixed δ before X grows. Section 8 also obtains a near-linear ordinary cutoff at this reduced density when the normalized targets are nonroots of unity. The surviving relative fraction is allowed to tend to zero.

## 2. The uniform prime-distribution input

We use the classical Landau–Page theorem and prime number theorem in progressions with its possible exceptional term, as stated in Drappeau–Fiorilli, [The first moment of primes in arithmetic progressions: beyond the Siegel–Walfisz range](https://doi.org/10.1112/tlm3.12030), Theorem 1.2 and equation (1.4), the latter citing Iwaniec–Kowalski Corollary 11.17. Their exceptional character is defined with Q=T0=exp(sqrt(log y)) at height y. These standard estimates yield the following uniform version at comparable logarithmic heights.

Fix X, use Q=T0=exp(sqrt(x)), and choose the possible unique primitive real exceptional character χ_* with conductor f≤Q and zero β>1−b/(2sqrt(x)) in the Page region (b the absolute Page constant). Let y lie between X^{1−2ε} and X, and take any reduced residue a modulo m≤exp(c0 sqrt(x)), where c0>0 is absolute and sufficiently small depending only on ε. Then

 ψ(y;m,a) = y/φ(m) − 1_{f|m} χ_*(a)y^β/[βφ(m)] + O(y exp(−c1 sqrt(x))).

The exceptional summand is omitted if no χ_* exists. Indeed m≤exp(sqrt(log y)) for this choice of c0. Apply the standard PNT with the y-exceptional term. Its character, if any, is either χ_* or has β_y≤1−b/(2sqrt(x)): the character's conductor is ≤exp(sqrt(log y))≤Q and its real zero lies within the height T0. In the latter case its entire term is absorbed by the exponential error, because log y≥(1−2ε)x. Conversely if χ_* is not y-exceptional then, when relevant to modulus m, its real zero has gap at least b/(2sqrt(log y)) and the inserted term is likewise absorbed. If its conductor exceeds exp(sqrt(log y)) it cannot divide m. The main PNT error at y is O(y exp(−c sqrt(log y))), hence uniform as displayed after shrinking c1. This derivation only uses the usual PNT in the stated subexponential modulus range, far inside its boundary if c0 is small.

Subtracting at y=N,N/2 and removing higher prime powers, we obtain the same formula for the interval's prime-log weight θ(N;m,a)−θ(N/2;m,a), now with N/2 divided by φ(m) as the main term and

   −1_{f|m} χ_*(a) E_N/φ(m),    E_N=(N^β−(N/2)^β)/β.

By the integral form of the difference, 0≤E_N≤N/2 for β≤1 (integrate t^{β−1} on [N/2,N], where t≥1). The higher-prime-power error O(sqrt(N) log²N) is absorbed, and the uniform total error is O(N exp(−c1 sqrt(x))). All actual offsets counted are primes and each weight log r is at most log N.

## 3. Freeze the possible exceptional conductor through one anchor coordinate

Start with L0=∏_{q≤Z, q prime} q^{floor(log Y/log q)}. Since sqrt(Y)=o(Z), log L0≤ϑ(Z)+π(sqrt Y)log Y=O(Z); choose ζ with margin to make L0≤X^{ε/2}. Note Z²>Y eventually. If the Page exceptional conductor f has at least one prime divisor q0 in (Z,Y], set L=L0 q0; otherwise set L=L0. Then L≤X^ε for large X and both interval endpoints N,N/2 exceed X^{1−2ε}. All primes dividing L are ≤Y.

For each potential square-contact p≤Y of each family, use the preceding anchor mismatch argument: if soluble, the contact n≡b modulo ord_{p²}(a_i) has some prime-power coordinate q^e where n0 fails the congruence. For fixed exceptional primes the anchor-safe progression handles them directly (included in L0 for large X). As ord_{p²}(a_i)|p(p−1), q^e≤Y. For q≤Z this coordinate is already frozen; for q=q0>Z, e=1 by Z²>Y and it is frozen by the additional factor q0. Thus no loss of any previously frozen avoidance when changing L. Otherwise q>Z is prime, e=1, and L is invertible modulo q, so forbid the one corresponding residue of r mod q. A nonreduced forbidden residue may be ignored because r>N/2>Y.

Combine these reduced classes in B_q⊂(Z/qZ)^×, along with the low direction constraints from the next section, and define b_q=|B_q| and w_q=b_q/(q−1). The low moduli are q≤Y, q∤L. Crucially no product of these primes is divisible by f: if f has a prime factor in (Z,Y] then one was frozen; otherwise f>1 contains a prime outside the low modulus list. The exceptional character never has conductor 1. Consequently all intersection counts in the low sieve have the unmodified prime-distribution main term.

## 4. Direction rank constraints, split at Y

For a chosen direction u=u_ij, let Q_ij be the inventory of prime divisors of ord_p(a_i) for p∤A_i a_i B_i with ord_p(u)≤T. The nonzero numerator product of u^d−1 for d≤T gives ∑_{q∈Q_ij}log q≪_u T² and |Q_ij|≪_u T², as in the previous direction lemma.

Write b=b_ij, c=c_ij, k=b+c n0≠0. Require b+c(n0+Lr)≠0 mod q for every q∈Q_ij outside the small primes q≤Z. If c=0 this is already true for large q; if q=q0 and frozen it is also automatic since q0>|k|. Otherwise each condition excludes one residue modulo q (q>|c| for large X). Incorporate q≤Y into B_q, ignoring nonreduced residues. The added weight is O(1), by Mertens for q≤T³ and the logarithmic inventory tail above T³.

For q>Y these conditions will be imposed after the low sieve, **using counts conditional on the low sieve**, not a raw union bound. Their total harmonic weight is

    ∑_{q>Y, q∈∪Q_ij} 1/(q−1) ≪ T²/(Y log Y) = O(z^−2),

since T²=x^{3/2}, Y=κ x^{3/2}z, log Y∼(3/2)z. This tends to zero. Small q≤Z have the fixed k valuation in b+c n because L0 eventually contains q^{v_q(k)+1} whenever q|k. Thus if all these conditions hold, gcd(ord_p(a_i),b+c n) divides |k| for any new prime p with ord_p(u)≤T. The identity ord_p(a_i)≤|k| ord_p(u) then forces ord_p(a_i)≤|k|T<Z. That is impossible: all d≤Z divide L, so contact at n implies contact at n0. This proves the stated direction rank threshold once the high-q losses are controlled.

## 5. Weighted truncation with the Page estimate

Let λ=∑w_q, D=∏(1−w_q) over the low sets. Each square witness contributes at most one reduced residue, and q is either its own wild coordinate or divides p−1. With M families and J directions,

   b_q≤M(1+π(Y;q,1))+J≤M(1+Y/q)+J.

Therefore max w_q≪Y/Z²=o(1). The same Brun–Titchmarsh estimate as in the BV witness sieve, splitting at sqrt(YZ), gives

 λ ≤ O(1) + C_M [Y/(Z log Z log(Y/Z)) + Y/(sqrt(YZ) log sqrt(YZ))]
   ≤ C' (κ/ζ) sqrt(x)/z + o(sqrt(x)/z).

Here the reciprocal wild sum and direction sum are O(1); the second displayed term is O(x^{1/4}/sqrt z) for fixed κ,ζ. For large X, D≥exp(−2λ). Set even R=2 ceil(10(λ+log z+1)). For independent weights the Bonferroni difference e_R≤λ^R/R!≤exp(−R)=o(D), as previously.

For each subset I of low primes of size ≤R, its forbidden intersection has b_I=∏ b_q classes modulo m_I=∏q. We have

   log m_I ≤R log Y = O((κ/ζ)sqrt x)+o(sqrt x).

The number of classes summed over all such subsets is at most (1+∑ b_q)^R (expand the power; it contains every subset product of size ≤R with coefficient at least 1). Since ∑ b_q≤O(Y²), its logarithm is again O((κ/ζ)sqrt x)+o(sqrt x). Choose κ small enough that both logarithmic bounds are ≤min(c0/4,c1/4)sqrt x for large X, where c0,c1 are from §2. Every interval intersection count then has log-weight (N/2)∏w_q plus uniform error per class O(N exp(−c1 sqrt x)); there is no exceptional term by §3. Summing errors over all truncated classes gives O(N exp(−3c1 sqrt x/4))=o(DN). By weighted Bonferroni (nonnegative log weights), the surviving low-sieve weight is (1+o(1))D N/2.

## 6. Conditional counting of large direction moduli

Choose a fixed c2>0 smaller than c0/4 and c1/4. For each q>Y in the direction inventory with q≤exp(c2 sqrt x), count the intersection of its one forbidden residue with the surviving low sieve. If q equals some other direction's modulus, treat each constraint individually, costing only the fixed number of directions. A nonreduced residue contributes only the prime r=q, impossible since q<N/2. For a reduced residue b modulo q, all low subset intersections now have modulus q m_I≤exp(c0 sqrt x). By §3, f cannot divide m_I. If f divides q m_I, then either f=q, or f has a prime factor among the low primes. The latter is impossible: if f has any prime in (Z,Y], one such prime q0 was frozen, and it differs from q>Y. Thus the sole exceptional possibility is f=q, in which case it divides every q m_I and χ_*(a) is the fixed value χ_*(b) independent of the allowed CRT classes at low primes.

In both cases the exact main term for the forbidden-q-conditioned intersection is a nonnegative common scalar

   H_q = [N/2−1_{f=q}χ_*(b)E_N]/(q−1),    0≤H_q≤N/(q−1),

times ∏_{s∈I}w_s. The per-class exponential error is unchanged, and the number of classes is b_I as before. The upper Bonferroni truncation gives total bad log-weight ≤(D+e_R)H_q+O(N exp(−3c1 sqrt x/4)). Summing over the O(T²) inventory moduli yields o(DN) from the exponential errors and, by §4, o(DN) from the main terms. For q>exp(c2 sqrt x), raw integer counting removes at most N/q+1 offsets, with log weight at most log N each; summing O(T²) moduli gives O(T² log N (N exp(−c2 sqrt x)+1))=o(DN). Here D≥exp(−O(sqrt x/z)). Consequently all direction constraints can be imposed while retaining (1+o(1))DN/2 of prime log-weight.

## 7. Global reductions and scope

Since all primes dividing L lie below Y and are already square-avoided, the exact global normalized Fermat-quotient reduction from the preceding prime-offset theorem applies unchanged, including exclusion of remaining ordinary owners with Q_p(u_i)=0 unless p=r. Such diagonal p=r contacts are excluded with the same O(L/log N) count from that theorem (or O(L) integers, sufficient here); L≤X^ε and N≥X^{1−ε}/2 show their log weight is o(DN).

If all u_i≠±1, the previous rational primitive-residue product argument for p≡1 mod r gives the following stronger-power-saving deletion when targeting p≤r^{3/2−δ}: since p−1=kr, ord_p(u_i)|k≤N^{1/2−δ} times a fixed endpoint factor. The numerator product of u_i^k−1 for k≤O(N^{1/2−δ}) has log height O(N^{1−2δ}). Each candidate p is >N/2 and determines its prime r uniquely for large N (two such prime factors of p−1 would exceed p). Thus O(N^{1−2δ}/log N) exceptional r suffice, for 0<δ<1/2. Larger δ follows by monotonicity. Their log weight is o(DN). The same argument also covers ordinary or nonordinary contacts even at depth one, as in the previous primitive-residue sieve.

Divide the remaining prime log-weight ≥(1+o(1))DN/2 by log N. Because D≥exp(−C sqrt x/z), a slight increase of C absorbs fixed factors, proving the stated row count and all conclusions.

This result applies to actual fixed menu members with an actual common good anchor. It includes unknown nonordinary primes below Y and excludes new primes of small tame ranks globally, but neither all large ordinary square owners nor all large nonordinary owners are eliminated. No wholly squarefree infinitude or universal eventual nonsquarefreeness statement follows. All analytic inputs are classical unconditional estimates.

## 8. Optional near-linear ordinary cutoff via conditional counting

When all u_i≠±1, the Page-height result can also retain a near-linear ordinary cutoff, even with the subexponential loss of surviving relative density. To prove this strengthened version, modify §3 by freezing **all** the distinct prime factors of f in (Z,Y], rather than just one. Multiply L0 by their squarefree product, which is at most f≤exp(sqrt x) so still L≤X^ε. All these primes lie below Y and were already covered by the anchor coordinate proof; the valuations of the fixed k_ij at these large coordinates are zero automatically. Every selected low sieve prime is now coprime to f, not merely absent from some factorization of it. Sections 4–7 continue with identical bounds. In §6 the sole possible f dividing q m_I is again f=q, since gcd(f,m_I)=1.

Let K0=exp(c3 sqrt x), where fixed c3>0 is sufficiently small relative to c0,c1 (§2), say c3<min(c0,c1)/16. For p ordinary for base a_i and Y<p≤K0, p is coprime to L. Whenever its square-contact class is soluble in r, its period is M_p=p D_p, where D_p=ord_p(a_i^L)|p−1 and ord_p(u_i)|D_p. This follows from the ordinary order lift and the fixed rational target equality (as in the preceding ordinary cutoff note). In particular M_p≤p². If its one residue modulo M_p is nonreduced, it contains no primes r∈(N/2,N] for these p, as M_p≪N/2.

For a reduced residue, first check every selected low-q constraint with q|M_p. If any is identically violated, the simultaneous count is zero. Otherwise those low-q constraints are identically satisfied and can be removed from the Bonferroni sieve. Denote the remaining low product and weights by D'_p and λ'_p. Then λ'_p≤λ and

   D'_p / D = ∏_{q|M_p, q selected}(1−w_q)^(−1)
      ≤ exp(2 max w_q · log M_p/log Z) = O(1).

Indeed max w_q=O(Y/Z²)=O(z/sqrt x) from §5, and log M_p≤2c3 sqrt x; all selected primes exceed Z. The implied constant is uniform across p and the fixed menu. The truncated elementary symmetric remainder for the remaining weights is still ≤λ^R/R!=o(D) and hence o(D'_p).

For each remaining subset I, the CRT modulus is M_p m_I (coprime factors), with b_I residue classes. Its logarithm is ≤2 c3 sqrt x+c0 sqrt x/4<c0 sqrt x. Since gcd(f,m_I)=1, the exceptional term occurs only when f|M_p, then χ_*(a) is fixed by the bad M_p-residue. Exactly as in §6, the common nonnegative main scalar H_p obeys H_p≤N/φ(M_p), multiplied by ∏_{q∈I}w_q. Upper Bonferroni therefore bounds the bad log-weight **within the surviving low sieve** by

   O(D N / φ(p D_p)) + O(N exp(−3c1 sqrt x/4)).

Use the low sieve here before deleting high direction constraints; this upper bound can only overcount the remaining candidates after those deletions. The second term summed over all p≤K0 and fixed families is o(DN), by c3<c1/16. The first term likewise is o(DN): the rational-target rank tail from the earlier ordinary cutoff proof gives

   ∑_{p>Y} 1/φ(p D_p) ≪ loglog(3Y)/(sqrt Y log Y)=o(1)

uniformly across soluble contacts, since ord_p(u_i)|D_p and u_i is fixed nonroot-of-unity. Thus the entire new ordinary interval Y<p≤K0 is harmless relative to the small surviving density.

For K0<p≤N^{1/4}, use now the raw Brun–Titchmarsh bound for prime offsets in a reduced contact class of modulus pD_p≤sqrt N, with nonreduced prime offsets absent. Their count is

   ≪ (N/log N) loglog(3K0)/(sqrt K0 log K0) = o(D N/log N),

because D≥exp(−C sqrt x/z) and sqrt K0=exp(c3 sqrt x/2). For p>N^{1/4}, bound the count by N/(pD_p)+1 even without primality of r. The sum of first terms is O(N^{7/8}/log N)=o(D N/log N) by the fixed-target rank tail. The sum of +1 terms for p≤K is bounded by O(π(K)) across the fixed menu. Choose

   K=N exp(−C' sqrt x/z),

with sufficiently large fixed C'>C. Since log K∼log N, the +1 charge is o(D N/log N) by PNT. The raw-count losses in these last two intervals also have log-weight o(DN), so after all constraints the original lower row count remains valid, adjusting the fixed constant C if needed.

Hence, if all normalized rational targets u_i≠±1, the theorem in §1 may additionally require all ordinary square owners p≤K absent, whilst its all-prime cutoff remains Y=κ(log X)^{3/2}loglog X. The new proof does not control nonordinary owners p>Y or ordinary owners p>K. It gives no fixed full squarefree theorem.
