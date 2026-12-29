# Arbitrary periodic square-contact transfer without coordinate summability

*AI-assisted research note, 29 December 2026. This gives an unconditional uniform empirical/profinite transfer at a growing true-period cutoff. Its positive-survivor and strict-period applications additionally assume positive Haar measure of the full formal squarefree set; that assumption is not established here for a general fixed shift. Arbitrary mixed native high-period/first-hit owners remain open.*

*These elementary universal cutoffs are not claimed optimal: a [companion DNF bounded-independence argument](congruence-sieve-subexponential-DNF-transfer.md) gives a stronger unrestricted subexponential true-period transfer. The present note retains its elementary proofs, intrinsic one-coordinate superlinear clearance, and the sparse mixed-residual/actual target-rank comparisons, which are complementary.*

## 1. Uniform approximation of a periodic Boolean union

Let `X_1,...,X_K` be any Boolean periodic functions on the integers, with respective positive integer periods `m_1,...,m_K`. The corresponding Haar functions on the profinite integers are denoted the same way. All functions, their values, K and the periods may depend on N. Group any desired collection of residue classes with the same period into one such Boolean function; there is no bound on the number of classes in a group and no independence assumption.

Write `Z=1_{X_1+...+X_K=0}`, and let

`D_k = max_{I subset {1,...,K}, |I|<=k} lcm(m_i:i in I)`,

with empty lcm 1. In particular, if all periods are at most D, then `D_k<=D^k`.

For 0<e<1/2 and K>=2 put

`k=min(K,ceil((sqrt K)/2 log(2/e)))`.

Then, on every interval I of N consecutive integers,

`| N^(-1) sum_{t in I} Z(t) - int Z dHaar | <= 2e + 15^k D_k/N.    (1)`

For K=0 the assertion is exact, and for K=1 the discrepancy is at most m_1/N.

Proof. If k=K, the exact polynomial product `prod_i(1-X_i)` has coefficient l1 norm at most 2^K and degree K. Otherwise use the Chebyshev polynomial T_k and set

`A=(K+1-2(X_1+...+X_K))/(K-1)`,
`P=T_k(A)/T_k((K+1)/(K-1))`.

At all Boolean points with sum zero P=1. At all other Boolean points A belongs to [-1,1], so

`|P|<= 1/T_k((K+1)/(K-1)) <= 2exp(-2k/sqrt K)<=e`.

Here `arcosh((K+1)/(K-1))=2 artanh(1/sqrt K)>=2/sqrt K`, and T_k(cosh u)=cosh(ku). Thus P differs uniformly from Z by at most e. The coefficient l1 norm of A is (3K+1)/(K-1)<=7 (K>=2). From T_0=1, T_1=A and T_{j+1}=2A T_j-T_{j-1}, submultiplicativity of coefficient norm gives `||T_j(A)||_1<=15^j` by induction. The denominator is at least one. Replacing powers X_i^r, r>=1, by X_i preserves all Boolean evaluations and does not increase coefficient norm. Every monomial is therefore a Boolean function with period dividing the lcm of at most k of the m_i, at most D_k. For a Boolean function of period m, complete cycles on an interval of N integers give exactly its Haar mean and the single remainder has discrepancy at most m/N. Summing with the coefficient norm and the two uniform approximation errors proves (1).

Thus the empirical avoidance density converges uniformly to the formal density whenever

`e=e_N ->0, 15^k D_k=o(N).    (2)`

For arbitrary residue classes with all periods <=D, grouping by period gives K<=D, regardless of the number of classes. Consequently D=o((log N/loglog N)^2) admits a sufficiently slowly decreasing e_N in (2). In particular, for D=(log N)^(2-eta), fixed eta>0 and e_N=(log N)^(-A), fixed A>0, the remainder is N^(-1+o(1)) and the total error is O((log N)^(-A)). For fixed e, one may take D=c(log N/loglog N)^2 with any c>0 satisfying `sqrt c log(2/e)<1`, with a strict margin. The error term in (1) is 2e+o(1) in that case.

The actual count K of distinct periods, or the k-fold lcm bound D_k, can be used instead of D. For instance if `K(D)<<D^beta`, beta>0, a cutoff D=(log N)^(2/beta-eta) (positive exponent) is admissible; if `K(D)<< (log D)^B`, B>0, a cutoff D=exp((log N)^gamma), `gamma<2/(B+2)`, is admissible. Fixed positive margins permit e_N=(log N)^(-A) in both examples. These are numerical transfer criteria, not claims about the actual period support.

One can also partition the functions into blocks j, approximate their individual avoidance indicators by P_j with degrees k_j and errors e_j, and multiply. At every Boolean point, the error relative to the joint avoidance indicator is at most `prod_j(1+e_j)-1` by telescoping; the coefficient norm is at most `15^(sum_j k_j)` (using an exact factor 1-X_i for a singleton block). The relevant period bound is the maximum lcm of the chosen at most k_j moduli in every block. This gives the corresponding weighted-profile version of (1), useful when the groups have very different lcm scales. For a block with K_j=1 take degree one and error zero.

## 2. Actual shifted-square contact application

Fix integers a>=2 and c!=0, gcd(a,c)=1, and a squarefree seed a^n0+c!=0 with n0>=1. On any fixed progression n=n0+Ht, H>=1, t>=1, primes dividing a or c cannot be contacts. For each remaining prime p, if p^2 divides any term, its actual t-contact set is exactly one residue class with period

`s_p=ord_{p^2}(a)/gcd(ord_{p^2}(a),H)`;

if incompatible with the progression the class is empty. This follows by subtracting two solution exponents in the cyclic subgroup generated by a modulo p^2. The seed makes every nonempty class exclude 0. All statements below use these *actual square periods and phases*, not projected or chosen supersets.

Let S be the Haar set avoiding all these actual classes, and let delta=Haar(S), possibly zero. Let S(D) avoid all actual classes with s_p<=D. Group them by s_p; there are at most floor D groups, each periodic Boolean, even if many p have the same period. The group at any fixed s is well-defined (indeed original orders <=Hs bound p by divisibility of one of finitely many a^d-1). Since S(D) decreases to S, Haar(S(D))->delta as D->infinity.

Applying (1) yields the unconditional limit

`(1/N) #{1<=t<=N : no actual square owner with s_p<=D_N} -> delta   (3)`

for any D_N->infinity satisfying the cutoffs in Section 1. In particular D_N=(log N)^(2-eta), fixed 0<eta<2, works without any native count, native-coordinate summability, or class independence assumption. Statement (3) allows delta=0. If delta>0, it gives a positive actual density for this growing cutoff. It does not avoid arbitrary actual square contacts of larger period.

At a fixed sufficiently small c_delta>0, the cutoff D=c_delta(log N/loglog N)^2 also leaves at least delta/2 of the rows for all large N, by taking e<delta/8 in (1).

The same arguments apply to a further fixed progression even if it does not pass through the seed, using its actual compressed nonempty class system and its own Haar avoidance density. The seed is only needed for particular positivity questions and the target normalization in Section 5.

## 3. Transfer to a giant-prime-divisible sample

Fix 1/2<theta1<theta2<1, and consider t<=N divisible by a prime Q in (N^theta1,N^theta2]. Such Q is unique. In the polynomial approximation of Section 1 suppose every m_i<Q for all these Q (in particular D<N^theta1 suffices). For any monomial of period m dividing the lcm of selected m_i, Q is coprime to m. Multiplication by Q permutes the residues modulo m. Therefore, on the integers t=Qu, 1<=u<=floor(N/Q), the monomial count differs from floor(N/Q) times its Haar mean by at most m. The same polynomial and coefficient-norm argument gives for the total sample

`(1/N) sum_{t<=N, Q|t for some Q in the sample} Z(t)
 = Haar(Z) (1/N) sum_Q floor(N/Q) + O(e) + O(15^k D_k pi(N^theta2)/N).    (4)`

The O(e) is absolute since sample size<=N. By Mertens' prime reciprocal theorem and the trivial floor error, the sample fraction tends to `log(theta2/theta1)>0`. Thus under e_N->0 and `15^k D_k=o(N^(1-theta2))`, there is unconditional convergence in the actual contact application:

`(1/N) #{sample t with no actual square owner s_p<=D_N}
 -> delta log(theta2/theta1).    (5)`

For D_N=(log N)^(2-eta), the error condition holds for every fixed theta2<1. A sufficiently small constant times (log N/loglog N)^2 works for a fixed positive-survivor assertion if delta>0: the margin in Section 1 is replaced by `sqrt c log(2/e)<1-theta2`. No prime-distribution estimate in growing moduli is used, only summed integer multiples of Q.

## 4. Superlinear screening of actual one-coordinate periods under full Haar positivity alone

Assume now delta>0. Collect all actual contact classes with compressed period s_p a prime power q^e, q prime, e>=1 (a nonempty period-one class would contradict delta>0). This bank includes every original square-contact period dividing H*q^e for some q and e, provided the compressed period is nontrivial. We put no restriction on the other actual periods.

For each q, the classes of q-power period are q-adic cylinders. Two such cylinders are disjoint or nested. Retain just those maximal by inclusion among the actual cylinders, deleting duplicates. Every original class lies in one of these maximal cylinders, since it has only finitely many strict ancestors. Distinct maximal cylinders for one q are disjoint. Write A_q for their collection, `w_q=sum_{C in A_q} 1/mod(C)` for the Haar mass of their union. Events at distinct q involve distinct coordinates of the profinite integers, so the joint avoidance density of this bank is `prod_q(1-w_q)>=delta>0`. This follows first for finite q sets by CRT independence and then by continuity from above. Consequently w_q<1 and `sum_q w_q<=-log delta<infinity`. This summability is **deduced from the single full Haar-positivity assumption**; no projection/assignment hypothesis on arbitrary native classes is imposed.

Let
`R(D)=sum_{q} sum_{C in A_q, mod(C)>D} 1/mod(C)`.
Then R(D)->0 by absolute summability. Take D_N as in (3) or (5), and choose B=B(N)->infinity so slowly that B*R(D_N)->0 (if R=0 use any diverging B). Any original pure-q-power-period class with period <=NB lies in a maximal actual cylinder of period <=NB. If the latter period <=D_N it is already avoided by the true-period screen. Otherwise that maximal cylinder is among those counted in R(D_N). The number of these cylinders with period <=NB is at most NB*R(D_N). The number of t<=N belonging to their union is at most

`N R(D_N) + NB R(D_N)=o(N).    (6)`

We used the count N/mod(C)+1 for each actual maximal cylinder. Thus the limit delta in (3), or delta log(theta2/theta1) in (5), is unchanged when we ALSO require avoidance of every actual prime-power compressed period <=NB. This is true even if the native prime count and the number of residue classes per period are huge, and without assigning arbitrary mixed periods to one coordinate. It merely uses the intrinsic one-coordinate part of the true-period bank. If R(D_N)<<N^(-u) one may take B=N^v for v<u; no such decay is claimed for the actual general bank.

Ordinary prime-square contacts can be screened simultaneously. For an odd ordinary prime p (ord_{p^2}(a)=p d_p, d_p=ord_p(a)), the number of actual parameters t<=N in its class is at most HN/(p d_p)+1. The reciprocal series `sum_p 1/(p d_p)` converges: in a dyadic prime interval P<p<=2P, the primes with d_p<=P^(1/3) divide the product of a^j-1 for 1<=j<=P^(1/3), whose log is O_a(P^(2/3)); their count is O_a(P^(2/3)/log P). The others contribute at most O(P^(-1/3)) to the interval reciprocal sum, and the former at most O(P^(-1/3)/log P). Summing the dyadic bounds proves convergence.

For any small positive target survivor fraction sigma (either delta or delta log(theta2/theta1)), choose Y fixed so that H*sum_{p>Y}1/(p d_p)<sigma/8. Every nonempty class for p<=Y is already avoided when D_N is sufficiently large. For any fixed 0<kappa<sigma/8, the ordinary contacts from Y<p<=kappa N log N remove at most sigma N/8+pi(kappa N log N)<sigma N/3 for large N. This is a union bound on the *actual rows* and counts each prime's rounding once. Thus a positive fraction, in the full prefix or the sample, jointly avoids all s_p<=D_N, all prime-power s_p<=NB, and all ordinary p<=kappa N log N. Every surviving ordinary square owner is a strict singleton in the entire physical prefix n0+Ht, 1<=t<=N (indeed in the full exponent prefix up to n0+HN), because its true physical period p d_p exceeds n0+HN for large N. Every surviving one-coordinate square owner has compressed period>NB, so is likewise a strict singleton on the parameter prefix. In the physical exponent prefix its true period is at least NB>n0+HN for fixed H eventually.

There is no assertion that arbitrary mixed native periods are exhausted by these two sectors. Under eventual nonsquarefreeness, the remaining rows must have strict singleton ordinary or one-coordinate owners or actual mixed native periods beyond D_N.

## 5. Direct arithmetic order-drop gap on the same giant-prime sample

Use the squarefree seed progression from Section 2 and set b=-c/a^n0. This fixed rational is not +/-1: b=1 would make the seed zero, and b=-1 would force |c|=a^n0 in violation of gcd(a,c)=1. At an actual contact p outside the finite base/target support, let d=ord_p(a) and tau=ord_p(b). From b congruent to a^(Ht) modulo p,

`tau=d/gcd(d,Ht).    (7)`

Choose 0<alpha<1/2 and 1/2+alpha<theta1<theta2<1. On the sample of Section 3, if Q|d and d<=N^(1+alpha), then tau<=d/Q<=d/N^theta1. In an order dyad V/2<d<=V with Q|d, every candidate p>=d+1>N^theta1 divides the product of the nonzero numerators of b^j-1 for 1<=j<=V/N^theta1. Its logarithm is O_b((V/N^theta1)^2), since b is fixed non-torsion rational. Thus the candidate primes in this dyad number at most O_b(V^2/(N^(2theta1) log N)). Each actual square contact gives at most O_H(N/V+1) possible t, since the square period in the parameter is at least d/H. Summing the dyads from N^theta1 to N^(1+alpha) proves that the total number of exceptional rows with any such Q|d is

`O_{a,b,H}(N^(2-2theta1)+N^(2+2alpha-2theta1))=o(N).    (8)`

This bound counts true actual contacts; using one p once per dyad is legitimate because d is its fixed tame order. On the remaining sample rows, every actual square owner with d<=N^(1+alpha) satisfies Q not dividing d, hence

`gcd(d,Ht)<=H(t/Q)<=H N^(1-theta1),   tau>=d/(H N^(1-theta1)).    (9)`

Combine (8) with Sections 3-4: under the single assumption delta>0, a positive fraction of actual t simultaneously avoid all true compressed periods up to D_N, all one-coordinate true periods up to NB, all ordinary primes up to kappa N log N, and satisfy (9) for *every* actual moderate-order square owner. This includes the moderate mixed native ones; (9) is only a small-drop constraint, not a proof that gcd(d,Ht)=1. For any desired fixed positive small exponent eta one may take theta1>1-eta (and keep theta2<1), leaving the stated positive fraction depending on the fixed parameters. The same order-drop argument (8)-(9) is unconditional on the whole sample before the formal-safety restrictions.

## Scope

The principal new unconditional assertion is (1)-(5), a uniform union-transfer theorem for arbitrary true period groups, not a coordinate-projection penalty. Previous direct union-tail methods (e.g. [native-coordinate summability and strict singletons](shifted-power-native-coordinate-summability-strict-singletons.md)) used extra summability/structure to reach much larger cutoffs and retain their stronger conclusions where applicable. Here the full formal avoidance measure need not be known positive for the transfer limit itself. Its positivity alone gives superlinear clearance for the intrinsic one-coordinate bank and ordinary singleton pressure, together with the actual h bound on mixed moderate owners; neither positivity in general nor the exclusion of all residual mixed/native and high ordinary singleton owners is proved.

## 6. Full quadratic-logarithmic cutoff by factor absorption and an independent-coordinate sieve

The general transfer can be strengthened for **every** period at most a constant times (log N)^2, avoiding the loglog denominator of Section 1. The argument does not use native counts or Haar positivity.

Fix an integer T>=2 and put `M=lcm(1,...,T)`. For any period m<=T^2, at most one of its exact prime-power factors q^e can exceed T, since two such coprime factors would have product>T^2. All its remaining exact prime-power factors divide M. Thus m/gcd(m,M) is 1 or a prime power.

Condition on a residue r modulo M and write t=r+M u. Any Boolean function of period m becomes periodic in u with period dividing m/gcd(m,M). Those with period one are constant; an identically-one contact function makes the avoidance indicator zero. Group all the nonconstant remaining Boolean contact functions with the same residual prime q into their Boolean union, whose period is the maximum of its q-power periods, at most D where D bounds all original periods. There are at most floor D distinct q groups. Under Haar in u these groups are independent (CRT on distinct prime powers). This holds separately for every residue r: no assumption about the distribution of the original phases is needed.

Here is a uniform independent-group comparison, also useful below. Let 0<e<1/2, L0=log(1/e), and choose an even integer J with `8(L0+1)<=J<=8(L0+1)+2`. For independent Boolean groups Y_i of pairwise coprime periods (each <=D), write w_i=Haar(Y_i=1), mu=sum_i w_i, and let V avoid all the groups. On any integer interval of length X,

`|count(V)-X*Haar(V)| << e X + (2D^2)^(J+1).    (10)`

The bound is uniform in all the groups (at most D in number), phases, X and e. To prove it, first suppose mu<=L0+1. For intersections of j distinct groups, the Haar means multiply. The sum of these intersection probabilities is at most mu^j/j!. The even and odd Bonferroni truncations at J and J+1 bound the avoidance indicator above and below, and their Haar means differ by at most mu^(J+1)/(J+1)!<=e (use j!>=(j/exp(1))^j and J>=8(L0+1)). Every selected intersection has period at most D^(J+1), so its integer count differs from its Haar count by at most that period. The number of monomials of degree at most J+1 is at most (D+1)^(J+1), giving rounding at most (2D^2)^(J+1). If mu>L0+1, take a subset of groups with sum in [L0,L0+1], by stopping at the first crossing (all w_i<=1). Its Haar avoidance is at most exp(-L0)=e, and (10) for this subset gives an empirical upper bound O(e X+(2D^2)^(J+1)) for avoidance of the full bank. Both the full Haar avoidance and its empirical count are nonnegative; this proves (10) also in that case. Empty banks and constant groups satisfy the same bound immediately. The arguments apply if the truncation degree exceeds the number of groups, taking the finite exact inclusion-exclusion sum in that case.

Applying (10) in each residue r modulo M and then averaging proves for every Boolean class bank with all original periods <=D<=T^2,

`| (1/N) count(Z) - Haar(Z) |
 << e + M(2D^2)^(J+1)/N.    (11)`

Indeed each residue has actual sample length N/M+O(1), and its discrepancy from the Haar-weighted length contributes at most one additional rounding per residue; the bound above absorbs it. This is valid on any interval of N consecutive integers.

For N large let L=log N, choose T the largest positive integer with `log lcm(1,...,T)<=L-sqrt L`, and put D=T^2. The prime number theorem in the Chebyshev psi form gives T=(1+o(1))L and M<=N exp(-sqrt L). Taking e=L^(-A) for any fixed A>0 gives J=O_A(log L), so (11) has error O_A(L^(-A))+exp(-sqrt L+O_A((log L)^2))=o(1). In particular the unconditional true-period limit (3) holds at a cutoff D=(1+o(1))(log N)^2 with the specified choice of T, and at every smaller cutoff tending to infinity. It holds also with delta=0.

For the giant-prime sample, Q>N^theta1>D and Q is coprime to every period and to M. Applying (11) to the transformed functions X_i(Qu) on u<=floor(N/Q), whose joint Haar mean is unchanged, and summing yields normalized error

`O(e+ M(2D^2)^(J+1) pi(N^theta2)/N).`

Choose T instead as the largest integer with `log M<=(1-theta2)L-sqrt L`. Then T=(1-theta2+o(1))L, D=(1-theta2+o(1))^2 L^2, and the error again tends to zero. Thus (5) holds at this cutoff. Sections 4-5 apply unchanged with these larger choices of D_N, including the one-coordinate tail relative to the original fixed progression, the ordinary-prime singleton screen and the actual moderate h gap. In particular (11) itself did not assume a positive Haar safe set; as before only the positive survivor conclusions use delta>0.

## 7. Mixed-coordinate sparse exceptions and actual target-order inventories

We may combine the two comparison methods to permit some arbitrary mixed periods beyond T^2 while retaining all possible one-coordinate periods after absorption by M. Let D be arbitrary, and split the contact functions of original periods <=D by whether the residual period m/gcd(m,M) is 1, a nontrivial prime power, or has at least two distinct prime factors. Let K be the number of distinct mixed residual periods (among the original period groups, before any residue r is chosen), combining any functions at the same residual period after conditioning on r. This is an upper bound for the number of mixed Boolean groups in each residue r. Constants are treated as in Section 6. For a target accuracy 0<e<1/2, take

`k=min(K,ceil((sqrt K)/2 log(2/e)))` for K>=2, k=K for K=0,1.

Let `J'` be even with `8(log(15^k/e)+1)<=J'<=8(log(15^k/e)+1)+2`.

Then the following bound holds on every prefix or interval of N integers, with arbitrary phases and any D:

`| (1/N) count(Z) - Haar(Z) |
 << e + M*15^k D^k (2D^2)^(J'+1)/N.    (12)`

Proof. In one fixed residue modulo M, the pure-coordinate groups can be combined by q and are independent as before. Approximate the avoidance indicator of the mixed groups by a degree-at-most-k polynomial P in their Boolean values from Section 1, with error <=e and coefficient l1 norm <=15^k. If the actual number of groups in this residue is smaller than K, its required degree is no larger than k, and the same coefficient bound holds. With no mixed groups P=1; with one use the exact degree-one factor. Multiplication by the pure-coordinate avoidance indicator preserves the uniform error bound.

For each monomial of P, let m' be the lcm of its selected residual periods, m'<=D^k (empty m'=1). Condition now on the residue of u modulo m'. The monomial is constant there. Under this additional conditioning, **every pure-coordinate group still has a prime-power or constant period**, since Q-power periods compress by gcd with m'; distinct prime directions remain independent for the new parameter. Apply (10) with accuracy e'=e/15^k and with truncation J' in each of the m' residues for which the monomial is 1. As in deriving (11), the unnormalized discrepancy between the product monomial times pure-coordinate avoidance and its Haar mean times the u-interval size X is

`O(e' X + m'(2D^2)^(J'+1))`.

Summing against the coefficient norm <=15^k removes the 15^k loss from the main accuracy term and gives O(e X+15^k D^k(2D^2)^(J'+1)) in the original residue modulo M, after including the two uniform mixed-polynomial approximation errors. Summing the M residue estimates and their length rounding proves (12). Notice this proof does not require disjoint prime supports of the mixed groups, nor the addition of any pure group's full period to m': conditioning compresses its coordinate and preserves independence. All conditional means average to the original Haar mean.

A convenient sufficient convergence condition is
`log M + C[1+sqrt K log(2/e)] log(2D) <= log N - omega(1)`
with a sufficiently large absolute constant C and e->0. For example choose M as in Section 6 with T=lambda log N, fixed lambda<1. It suffices that `sqrt(K+1) log(2D) = o(log N)`, taking e->0 sufficiently slowly. The giant-Q sample variant works whenever Q>D for all sample Q and the numerator in (12) is o(N^(1-theta2)); multiply Q through the periods as in Section 6. These comparisons hold for arbitrary selected subbanks, including subbanks varying with N; without a monotone exhaustive family there is no assertion that their Haar means tend to delta. They are still >=delta in the contact application.

### Actual arithmetic examples beyond the quadratic cutoff

On the original fixed H progression of Section 2, write d=ord_p(a), tau=ord_p(b) with b=-c/a^n0, for every actual prime contact outside the fixed support. True compressed square period s_p<=D implies d<=HD. Fix 0<nu<1/2. Select the following actual square classes:
- all with s_p<=D and s_p/gcd(s_p,M) equal to 1 or a prime power, with no target-order restriction;
- all remaining classes with s_p<=D and tau<=d^nu.

The first sector is the entire intrinsic one-coordinate system after the growing absorption, regardless of its native count. In the second sector every candidate p divides the product of the nonzero numerators of b^j-1 for 1<=j<=(HD)^nu. Its logarithm is O_{a,b,H}(D^(2nu)), so the number of candidate primes, and hence of mixed residual period groups, is O_{a,b,H}(D^(2nu)). Consequently (12) has error o(1) for D=(log N)^(1/nu-eta) with any fixed eta>0 giving a positive exponent, and T=lambda log N for fixed lambda<1 (use lambda<1-theta2 for the giant-Q sample). This extends the cutoff beyond (log N)^2 for a suitable eta, simultaneously retaining **all** absorbed-one-coordinate classes through the larger D. The mixed part here is restricted by its actual target rank, not a formal arbitrary small bank.

Similarly, replacing tau<=d^nu by tau<=(log(2d))^B for any fixed B>0 gives K=O((log(2D))^(2B)), so we may use `D=exp((log N)^gamma)` for any fixed gamma<1/(B+1). In both examples one can take e=(log N)^(-A) for any fixed A>0 with strict exponent margins. There is unconditional transfer to the corresponding formal avoidance measure. Under delta>0 it leaves a positive fraction of actual rows (or of the giant-prime sample), avoiding the stated two sectors. Since these selected subbanks contain every class with s_p<=T^2 for large N, Sections 4-5 may be imposed simultaneously by taking baseline cutoff T^2 there; alternatively their intrinsic one-coordinate bank at the original fixed H is included through D. The high-drop examples do not assert the missing mixed-period screen at arbitrary tau. No unrestricted native singleton exclusion follows.
