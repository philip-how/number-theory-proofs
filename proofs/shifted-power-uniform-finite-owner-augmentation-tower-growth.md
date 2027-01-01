# Uniform finite actual-owner augmentation versus a large unliftable bank

1 January 2027. Strengthens the fixed-progression asymptotic alternative in the generalized signed-shift frozen portfolio note. The key is uniformity in an arbitrarily growing frozen step D, rather than the D≪polylog H restriction of the deep-character entropy estimate. This finite result uses the older factor-label mass-pruning mechanism, adapted to the exact compatible/unliftable split; it does not give the deep p-order source signature. Consequence: conditional explicit augmentation tower bounds and at least log-star growing simultaneous repeat counts and bad-run lengths. Not generic singleton exclusion.

Fix independent coprime a≥2, signed |c|≥2, M_m=a^m+c. Let some actual finite exact depth profile be frozen by a congruence on the base exponent; we focus on ONE target offset r, so target exponent m is in a fixed residue u mod D, 0≤u<D, D any integer ≥1, possibly enormous. All selected target prime valuations are exact constant on this residue; the step also preserves every prior selected depth profile at all other specified offsets (via their true periods) once the base exponent is sufficiently large that all those rows are defined and positive. Include the target's exact 2-depth in the frozen profile if relevant (a odd), otherwise 2 is absent. No bound on selected target depth size or D. Take the smallest sufficiently large positive TARGET exponent in this residue, bounded by u+D+O_(a,c)(D). This is used only for a target logmass bound, even if its corresponding base exponent m−r is not positive. Every target exact valuation holds there by periodicity of its own row. The product S of all selected target prime powers therefore satisfies

    log S ≪_(a,c) D,

because it divides that actual target row. This holds even with other-position constraints in the step. The target's selected repeated primes are those one intends to keep when augmenting its repeated-prime count.

For any H→∞, consider the two finite menus

    direct: a^(u+Dk)+c,   reciprocal: c a^(−u+Dk)+1,   1≤k≤H.

Use absolute values for nonpositive reciprocal terms, discard O_(a,c)(1) initial terms if necessary. All primes dividing either menu are at most

    X_H = C_(a,c) a^(D(H+1)),

and both reciprocal and direct terms preserve all selected target exact valuations. For reciprocal this uses a^(−(−u+Dk))=a^(u−Dk)≡a^u modulo their full period at each selected prime power: multiplying c+a^(−m) by the local unit a^m gives the reciprocal term. Every reciprocal tame or lifted contact transfers to an actual positive original exponent congruent to u mod D by negating its exponent and adding a suitable multiple of the lcm of D and its full local order.

Then, uniformly in all D and frozen profile, ONE of the following holds:

(A) A genuinely new square-capable prime l≤X_H can augment the target's actual repeated-prime count while preserving the entire frozen profiles (at all offsets and target). There are infinitely many actual positive exponent choices realizing the augmented target exact depth and every old exact depth. For an ordinary l∤D this new exact depth may be ANY chosen e≥2.

(B) There are at least

    2H − O_(a,c)(H/sqrt(log H))

distinct genuine unliftable native primes l≤X_H contacting the original target progression. Each has Q_l(a)=0, Q_l(c)≠0 and all its contacts globally have exact depth one. These are actual ordinary-family contacts even if they were extracted through a reciprocal row.

There is an analogous variant requiring the new augmenting prime to be ORDINARY: replace B by the bank of all genuine base-a native (Wieferich) supporting primes on that original progression, with the same uniform count (common-native repeated primes then also allowed in B).

## 1. Augmentation eligibility and a uniform exception budget

If any nonselected ordinary prime l∤D contacts either menu, its actual tame class transfers to the target progression and can be lifted to any chosen exact repeated depth by CRT (gcd(D,d_l l^e)=gcd(D,d_l)); this gives A. If any nonselected prime l already has actual depth≥2 in either menu, its exact repeated depth transfers and is compatible with the frozen target progression because both congruences hold at its actual direct exponent or negative reciprocal exponent; this also gives A. Preserving the target progression D preserves every old exact profile at all other offsets, and the new l is distinct from every already selected repeated prime at the target. There is no need to exclude a prime used previously at a DIFFERENT offset if it was not yet selected at this target.

If A fails, all nonselected primes dividing D have at most depth1 on the entire menus. All remaining odd nonselected primes outside D are necessarily genuine unliftable native, by the ordinary/common-native dichotomy: a native supporting prime with Q_l(c)=0 has its tame contact already repeated (would give A), and if Q_l(c)≠0 no depth2 is ever possible. Primes dividing ac do not occur, and 2 has fixed target depth or is absent. Thus the logmass of the selected and l|D exception palettes, even across all 2H rows, is uniformly

    O(H log S + H log D) = O_(a,c)(D H).

No dependence on the number of selected primes or their exact depths. All other factors of these menus are individual unliftable native primes each to exact depth1.

## 2. Uniform private deletion and low-rank retained mass

Write J for the number of distinct such primes l supporting either finite menu; they are all genuinely unliftable native contacts of the original target AP and ≤X_H. If J≥2H there is nothing to prove. Otherwise for each l write rho_l=ord_l(a^D)=d_l/gcd(d_l,D).

If rho_l>2H, the prime hits at most one row across both menus: two same-family hits require rho_l dividing their k difference, and one direct plus one reciprocal hit requires rho_l dividing their k sum (sum of actual exponents is D(k+k')). Delete that row if any. This removes at most J rows. For rho_l≤2H, its remaining contacts total O(H/rho_l), and its retained logmass is

    O(H log l/rho_l) ≤ O(D H log l/d_l) ≪_(a,c) D H/log l,

because l's tame group contains the independent bases a and −c and rank-two collision gives d_l≫_(a,c)(log l)^2. Summing over J≤2H distinct primes yields O_(a,c)(D H²/log H), by sorting distinct primes and splitting the first sqrt H (cost O(D H sqrt H)) and remaining primes (individual 1/log l=O(1/log H)). This and the uniform selected/exception budget bound the total logmass of retained rows.

If R rows retain after deletion, there are at most two per k. Their log sizes are ≫_(a,c) D k for k≥C_(a,c), since the original exponents are u+Dk or −u+Dk with 0≤u<D and fixed coefficient terms. Hence the sum of their log sizes is ≫_(a,c) D R²−O_(a,c)(D), by ordering the k values and discarding O(1) initial rows. Comparison gives R=O_(a,c)(H/sqrt(log H)). Since R≥2H−J−O_(a,c)(1), bank B has J≥2H−O_(a,c)(H/sqrt(log H)). This is finite and uniform in moving D, unlike an asymptotic with fixed-D implied constants.

## 3. Ordinary-only variant with arbitrary common-native actual depths

If we seek an ORDINARY augmenting new prime, all nonselected ordinary primes outside D cannot contact the menus unless A holds; ordinary l|D that already repeats also gives A. Common-native repeated factors may instead remain as bank B, including those dividing D if necessary. For native l∤D use depth-sensitive pruning: s_l=min(v_l(a^(l−1)−1),v_l(c^(l−1)−1)) is the native baseline, with s_l log l≪_(a,c)sqrt(d_l) by reducing the subgroup generated by a and −c mod l^s_l (both Teichmüller there). Extra depth j≥1 has full order period d_l l^j and reduced period rho_l l^j because l∤D. Delete at most one row per native prime at the earliest possible depth with reduced period>2H. Retained mass ≤O(H s_l log l/rho_l + H log l/[rho_l(l−1)])≪_(a,c)D H/log l as before.

For native l|D, instead use the reduced base G=a^D and its tame order rho_l. Its native depth s'_l=v_l(G^rho_l−1)=v_l(a^(d_l)−1)+v_l(D) (as l∤d_l). An actual target contact has baseline no larger than this; if target depth at a tame representative is smaller, all its hits have that fixed baseline; if not, extra periods rho_l l^j again hold. Both direct and reciprocal target share the contact structure (sign changes k, with same reduced order and compatible baseline). Delete at the first reduced-period level exceeding 2H as above. Their total retained baseline mass is O(H sum_(l|D)s'_l log l)≪_a D H, since
    s'_l log l ≤ d_l log a + v_l(D)log l,
    sum_(l|D) d_l ≤ sum_(l|D) l ≤ O(D).
The last elementary inequality holds for the distinct prime factors of D (their product ≤D, and sum≤product except trivial bounded cases). The retained extra layers contribute at most O(H sum_(l|D) log l/(l−1))≪H log D. Include these l among the native bank J when charging one high-order deletion per prime. This maintains the same J≥2H−O(H/sqrtlogH) conclusion with the actual native bank. Fixed selected depths/2 and unselected ordinary l|D simple still cost O(D H). Thus the uniform ordinary-only variant is valid without a bound on the number of native divisors of D or their depths.

## 4. Explicit conditional augmentation step under sublogarithmic native count

Suppose for this fixed a,c the GLOBAL genuine unliftable contact count satisfies W_unlift(X)≪(log X)^alpha for some fixed 0≤alpha<1. For any fixed eta>0 choose H of order C D^(alpha/(1−alpha)+eta) with a sufficiently large constant for bounded D. Then W_unlift(X_H)≪(D H)^alpha=o(H), so B is impossible (and the finite small-D cases covered choosing H sufficiently large). Thus A holds for an augmenting prime ≤exp(O_(a,c)(D H)).

For ordinary new l we may select exact depth e=2, new exact preservation period ≤l^(e+1); for a native or ordinary already repeated contact of actual displayed exact depth v, ensure that depth by the full period ord_(l^(v+1))(a)≤l^(v+1). Since l^v divides its actual direct or reciprocal term, log(l^(v+1))≤2 log X_H=O_(a,c)(D H). The corresponding new frozen step D' is an lcm of D and that exact-depth period (may also include l if desired); CRT compatibility was proved in §1. Consequently for this hypothesis one actual augmentation is possible while maintaining every old target and other-offset prescribed exact depth, with

    D' ≤ exp(C D^beta),       beta=1/(1−alpha)+eta,

for constants depending on a,c,alpha,eta and the counting bound. No unknown extra dependence on the existing selected profile.

Under the stronger hypothesis W_all-native(X)≪(log X)^alpha on ALL actual native supporting contact primes, the ordinary-only variant gives the same result with arbitrary preassigned bounded new exact ordinary depths e≥2 (constant C may depend on their bound). Under mere unliftable sparseness the new depth is either chosen ordinary or the genuine actual repeated depth of a common-native contact.

## 5. Consequences for repeat counts and long runs up to an exponent bound

Iterate §4, starting from a fixed genuine initial residue and any finite frozen profiles. A single step can increase the selected repeated-prime count at one target offset by one. The CRT gives an exponent residue for the target m, which is translated back to the base exponent m−r; choose a sufficiently large positive base representative in that resulting residue modulo D' so all specified rows are defined and positive. For fixed offsets this costs at most D'+O_(a,c,offsets)(1), because all profiles hold on the class. Thus after j augmentations the current step satisfies D_(j+1)≤exp(C D_j^beta), and a suitable base exponent n≪D_j (for fixed offsets) supports the designated profiles.

For fixed C,beta this recurrence increases log* D by at most an absolute fixed number (e.g. 3 for all sufficiently large D), since log(C D^beta)≪log D and eventually C D^beta≤exp(D). Consequently there is a fixed c'>0 such that for every sufficiently large N the maximum number of distinct repeated primes in some genuine shifted row with exponent ≤N is ≥c' log* N: iterate j=floor(c' log* N) augmentations at the SAME target offset, choose c' small enough that log* D_j+O(1)<log* N (and absorb fixed initial thresholds), so the actual positive representative is ≤N.

Likewise iterate at consecutive offsets r=0,1,...,j−1, demanding one repeated prime at each new offset and retaining all earlier exact depths. Apply the uniform augmentation step at the target residue n+r modulo D, which is independent of the offset size; then translate the resulting congruence back to the base exponent n. Since these offsets are all nonnegative, the final base representative can be chosen sufficiently positive with n≤D_j+O_(a,c)(1) so all rows are defined and positive. This avoids requiring that the smallest positive representative of an intermediate TARGET residue correspond to a positive base. For the inverse log-star estimate use N/2 to allow j trailing exponents. Thus conditionally the longest block of consecutive nonsquarefree shifted rows among exponents ≤N grows at least as c' log* N. This is a weak but explicit effective-height consequence under the sublogarithmic W_unlift bound. Arbitrary finite bad patterns were already obtained qualitatively with the weaker o(log X) hypothesis in the generalized note.

No statement of squarefree infinitude, of absence of isolated first hits, or of an unconditional upper bound on the native unliftable count is claimed. The quantitative uniform finite alternative itself is unconditional.