# Canonical-height recurrence and the factorial all-good compactness barrier

*AI-assisted proof note, independently audited internally, 23 December 2026.* This concerns actual factorial local residues in profinite translation coordinates. It is a finite-to-infinite/coherence limitation, not a theorem asserting existence or nonexistence of an ordinary all-good integer or resolving fixed-shift squarefree infinitude.

## 1. Space, heights, and coherence

Let p_1<p_2<... be the primes, M_k=prod_{i≤k}p_i², and
X=prod_p ((Z/p²Z) \ {0}),
the squarefree-coordinate profinite shift space (all primes, including 2). Each x∈X has a canonical CRT representative r_k(x)∈{0,…,M_k−1} for its first k coordinates. In fact r_k>0, since the all-zero residue vector is excluded even at the first prime. Give X the ultrametric d(x,y)=M_k^(−1) when k is their last common prime index (1 for k=0). Its dimension normalization agrees with the product of alphabet sizes, since prod_{i≤k}(p_i²−1) is a constant-factor multiple of M_k.

Define the full forbidden factorial residue alphabet by

D_p={0} ∪ {−n! mod p²:1≤n<2p},

which is exact because p²|n! for all n≥2p. Put G=prod_p ((Z/p²Z) \ D_p), the all-good profile space; G⊆X is nonempty and compact. Indeed p and p+1 yield equal factorial residues mod p², so at most 2p−2 distinct nonzero residues are forbidden, and each local allowed alphabet has size at least (p−1)²>0. For p≥3 there are multiple allowed digits, so G has no isolated points. Put B={x∈X: each positive integer row n has some prime p with x_p≡−n! mod p²}, the every-row-bad space.

The canonical representatives obey r_{k+1}=r_k+j_k M_k, with integer 0≤j_k<p_{k+1}², and hence they are nondecreasing. The profile comes from a positive ordinary integer precisely when r_k stabilizes; in that case the integer equals the stable representative. If it is not such an integer, infinitely many jumps satisfy r_{k+1}≥M_k. Since log M_k=2 sum_{p≤p_k}log p~2p_k, and consecutive prime ratios p_{k+1}/p_k→1 by PNT,

limsup_{k→∞} log r_k/log M_k=1.

Thus a persistent bound r_k≤M_k^theta with any fixed theta<1 for all sufficiently large k forces an integer. In contrast, recurring small representatives need not do so.

**Sharper coherence for polynomial heights.** If x is not an ordinary positive integer, then for every fixed C>0 the set of cutoff primes p_k with r_k≤p_k^C has zero lower relative natural density and zero lower relative prime-harmonic density among primes. At each genuine jump beyond P=p_k, monotonicity gives r_l≥M_k for every later l. Hence until the cutoff Z=M_k^(1/(2C)), no prime p_l> P can meet the polynomial bound: p_l^C≤sqrt(M_k)<r_l. The count and prime-harmonic mass of polynomial-low cutoffs through Z are therefore at most pi(P) and sum_{p≤P}1/p, respectively. By PNT pi(P)/pi(Z)→0, and by Mertens the second ratio is (loglog P+O(1))/(loglog Z+O(1))→0 since log Z~P/C. The infinitely many jumps provide a subsequence Z→∞.

Consequently an all-good profile with polynomial height on a set of cutoffs of positive lower natural or prime-harmonic density would yield an actual positive all-good integer. A persistent subfull exponential height bound would also suffice. This precisely identifies a coherence requirement absent from a collection of unrelated finite CRT candidates.

## 2. Baire recurrence of small canonical representatives

For a positive height function h(Y), define

L(h)={x∈X: 1≤r_k(x)≤h(p_k) for infinitely many k}.

It is G_delta: intersection over K of the unions over k≥K of clopen level-k cylinders specified by the height inequality.

**The every-row-bad side.** For any h(Y)→∞, L(h) is residual in X. Every allowable fixed initial cylinder contains an actual squarefree positive integer c in the corresponding CRT progression. For completeness, let its fixed modulus be M and residue a, with no fixed prime-square divisor. Sieve all further primes through fixed z by CRT; the density within the progression is a positive Euler product bounded below independently of z. For p>z the number of c≤T in this progression with p²|c is at most T/(M p²)+O(1) per prime p≤sqrt T, so the proportion of missed squares is O(sum_{p>z}p^(−2))+o(1) as T→∞ for fixed M. Choose z large. This proves there are squarefree ordinary integers in that cylinder. Such a c has r_k=c once M_k>c. For every K, choosing k sufficiently late with h(p_k)≥c gives an extension of the cylinder meeting the height condition. Thus each open union defining L(h) is dense.

Also B is residual in X: for any fixed row n and any initial cylinder, choose a fresh prime q>n beyond the cylinder and prescribe x_q=−n! mod q², a permitted nonzero digit. This determines a smaller cylinder witnessing the row. The countable intersection over rows is therefore residual by Baire. The set of positive ordinary integer profiles is countable and meager (the product has no isolated points), so even noninteger members of B∩L(h) form a residual set. Thus every row can be spoiled despite recurrent canonical approximants of arbitrarily slowly divergent height, provided the approximating scales may be sparse.

**The all-good side.** There is an absolute sufficiently large C such that G∩L(Y^C) is residual in G. Fix any initial cylinder in G through P, with modulus M_P and allowable residue a. Count 1≤c≤Y^C in the progression a mod M_P that avoid all D_p for P<p≤Y. Writing c=a+M_P t, the parameter interval has length H=Y^C/M_P+O(1); each p>P is coprime to M_P, so its forbidden-class count in t is exactly rho(p)=|D_p|≤2p−1. The dimension-two fundamental-lemma calculation of [finite-prime screen](factorial-finite-prime-screen.md) applies uniformly in this interval: use level D=H^(2/5), class-count aggregate error O(H^(4/5) log H), and multiplicative sieve error O(exp(−log D/log Y)). For C sufficiently large absolute, with P fixed and Y→∞, this relative error is <1/2. The expected main term is H V(P,Y), V(P,Y)=prod_{P<p≤Y}(1−rho(p)/p²), with V(P,Y)≫_P(log Y)^−2, so the error is negligible relative to it. Thus at all sufficiently large Y this progression contains a positive representative ≤Y^C passing every test through Y (and Y^C<M_Y). Since subsequent allowed digits in G are individually nonempty, it extends to a point of G. Each height-union is consequently dense in G; Baire proves the residual assertion, again after deleting the countable integer profiles if desired.

The two opposite types of profinite behavior both have recurrent polynomial-height approximants, but the coherence theorem of section 1 requires much stronger continuity or frequency to imply a genuine integer.

## 3. Exact Hausdorff dimension at recurrent exponential heights

Let 0<theta<1 and write L_theta=L(h) with h(p_k)=M_k^theta (so h is defined on prime cutoff scales). Then

dim_H(G∩L_theta)=dim_H(B∩L_theta)=theta.        (1)

Each statement holds inside any fixed nonempty initial cylinder of the corresponding space (for B, any cylinder in X). For theta=1, both dimensions are 1. This is distinct from the earlier [contact-schedule dimension note](factorial-profinite-contact-dimension.md) result about imposing fixed prime-coordinate contact schedules: here the restriction is on the magnitude of coupled CRT representatives at infinitely many scales.

Upper bound theta: at level k there are at most floor(M_k^theta) cylinders satisfying the height inequality, each of diameter ≤M_k^(−1). For any s>theta the sum over all k≥K of their s-costs is bounded by sum_{k≥K} M_k^(theta−s)→0 since M_k≥4^k. As L_theta is a limsup of these cylinders, Hausdorff-Cantelli gives the upper bound in either subspace.

We give the lower bound with intermediate scales controlled explicitly. Fix 0<s<t<theta. Pick a constant delta with 0<delta<theta, e.g. delta=theta/2. We will choose very rapidly increasing prime levels P_0<P_1<P_2<... and all permitted children satisfying the low-height condition at each P_j.

We use the following uniform counting fact. If P≤Y, a mod M_P is a fixed compatible residue and T=M_Y^theta, and M_P≤M_Y^(theta−delta), then the number of integers 1≤r≤T matching a mod M_P and satisfying all factorial local restrictions at P<p≤Y equals

(1+o(1)) T/M_P * V(P,Y),                       (2)

uniformly in P,a in that range as Y→∞. The parameter interval has length H=T/M_P+O(1)≥(1/2)M_Y^delta. Thus Y=H^{o(1)} uniformly and the dimension-two fundamental lemma quoted above gives (2), with bounded class aggregate error O(H^(4/5) log H) and V(P,Y)≫(log Y)^−2. The same is true for nonzero-only restrictions at the intervening primes, with V replaced by prod(1−p^−2) (bounded below uniformly). In the all-good case Mertens also gives uniformly
V(P,Z)^−1 ≪ (log(2Z)/log(2P))²
for any P<Z; the uniformity follows from rho(p)≤2p−1 and the corresponding dimension-two product bound. Finite small-prime constants are harmless.

### Lower bound in G

Start from the chosen fixed prefix at P_0. Given a level-P parent, select as its children all allowed residues at a far larger level Y whose canonical rep is ≤M_Y^theta. Count (2) makes the child number ≍ M_Y^theta V(P,Y)/M_P uniformly over parents, once Y sufficiently large relative to P. Take the nested compact product of these levels and give each child an equal conditional share of its parent mass. All infinite branches are in G∩L_theta.

Choose Y=P_j large enough at each stage that every child mass is ≤M_Y^(−t). The first parent mass can be one (finitely many starting levels only). Inductively a parent has mass ≤M_P^(−t), hence every child mass is at most

C(log Y)² M_P^(1−t) M_Y^(−theta) ≤ M_Y^(−t)

for sufficiently large Y, because theta>t and P is already fixed.

Now take any intermediate prefix cylinder at level Z, P<Z≤Y, lying within a retained parent. If M_Z≤M_Y^(theta−delta), then by (2) with prefix Z, the number of children in it is at most a constant times M_Y^theta V(Z,Y)/M_Z (zero if incompatible). Dividing by the parent count gives conditional mass ≤C (M_P/M_Z) V(P,Z)^−1. Mertens bounds this by C_s (M_P/M_Z)^s: indeed V(P,Z)^−1 ≪log²(2Z) ≪_s Z^{2(1−s)} ≤(M_Z/M_P)^(1−s) times a fixed constant, since the last new prime Z contributes Z². Multiplying by parent mass gives <=C_s M_P^(s−t) M_Z^(−s) <=C_s M_Z^(−s).

For M_Z>M_Y^(theta−delta), use the trivial count ≤1+M_Y^theta/M_Z for integers ≤M_Y^theta matching the level-Z residue. Hence the cylinder mass is at most

C(log Y)² M_P^(1−t) (M_Z^−1 + M_Y^(−theta)).

After multiplying by M_Z^s its first term is bounded by C(log Y)² M_P^(1−t) M_Y^(−(theta−delta)(1−s)), and its second by C(log Y)² M_P^(1−t) M_Y^(s−theta). Both are ≤1 once Y sufficiently large for the fixed parent scale, and this choice works uniformly in all intermediate cylinders. Thus one uniform Frostman bound mu(C_Z)≤C_s M_Z^(−s) holds at every prime level (enlarge C_s for the initial finitely many levels). Balls at the discrete ultrametric scales are cylinders, and at an intermediate radius they agree with a cylinder whose radius is no larger; the Frostman bound extends to arbitrary radii. It proves dimension ≥s. Send s↑theta.

### Lower bound in B

Fix an arbitrary initial cylinder in X. Ensure stage parent P_{j−1}>j for every j, by choosing levels sufficiently large (finitely many initial rows can instead be scheduled one by one with q chosen larger than them, costing only finite initial factors). At the start of stage j, take q the next prime after P=P_{j−1}, and force the digit x_q=−j! mod q², nonzero because q>j. Thus row j is spoiled. Then choose a sufficiently large Y=P_j and select all low-height child representatives extending this forced level-q residue and having nonzero local classes at every prime q<p≤Y. Use (2) for the nonzero-only restrictions, replacing parent modulus by M_q=M_P q² and V by prod(1−p^−2). These V factors are bounded below by an absolute positive constant, so the same count estimates (or the weaker dimension-two estimates) apply.

All parent mass passes to its unique forced q-digit, increasing the local mass relative to its radius. But q<2P for P≥2 by Bertrand, and M_P~exp(2P), so M_P^(−t) M_q^s=M_P^(s−t) q^(2s) is bounded (even tends to zero). Thus the forced-coordinate cylinder obeys the s-Frostman estimate. After q and before Y the early-cylinder estimate is the same with M_q/M_Z, multiplied by the old parent mass; it gives C_s M_P^(−t) M_q^s M_Z^(−s) ≤ C'_s M_Z^(−s). For late intermediate cylinders, and to reestablish the t-bound on child masses at Y, use exactly the preceding trivial child-count argument with the fixed factor M_P^(−t) M_q in place of M_P^(1−t). Both needed inequalities hold by choosing Y sufficiently large in terms of P,q. This ensures the invariant parent mass bound at Y and the all-level Frostman bound. Each infinite branch has row j spoiled at its stage for every j, and recurrent low representatives at Y levels. Hence dimension ≥s inside B∩L_theta. Send s↑theta.

For theta=1 the upper bound is the ambient dimension one (product of p²−1 alphabets has entropy asymptotic log M_k). The previous lower bound for every theta'<1 gives dimension one in both enlarged L_1 sets by monotonicity. This proves (1).

For polynomial heights log h(Y)=O(log Y), the same cylinder cover puts L(h) in dimension zero, despite its being residual relative to G for large C and residual in X for every divergent h. More generally subfull theta heights quantify how much dimension is lost by recurrent integer-like representatives, while no theorem here bridges the coherence gap in section 1.

## 4. Scope and relationship to previous results

The earlier [contact-schedule dimension note](factorial-profinite-contact-dimension.md) computes dimension of independent local contact schedules; it does not constrain canonical representatives of the *coupled* CRT digits at growing prime cutoffs. The earlier [finite-prime screen](factorial-finite-prime-screen.md) supplies the dimension-two finite count used here, and the exact ordinary/profinite square-contact distinctions remain those of [Haar translate laws](haar-translates-powers-factorials.md) and [profinite squarefree comparators](factorial-profinite-squarefree-comparators.md). The present result shows that full dimensionality alone, Baire genericity, and recurrent small canonical representatives all fail to imply an actual good integer: the same height condition is compatible with diametrically opposite profinite squarefree behavior. Positive lower frequency of polynomial-low levels or a persistent subfull-height bound would instead imply eventual constancy and hence a positive integer. Such coherent profiles are not produced by the known finite factorial sieve.

No ordinary fixed shift is constructed. In particular even the divergent/convergent local image-series alternatives do not follow from this dimension theorem. It only narrows the finite-to-infinite obstruction.
