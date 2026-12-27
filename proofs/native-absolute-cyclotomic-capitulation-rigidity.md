# Native class-profile rigidity under absolute cyclotomic principalization

*AI-assisted research proof, 27 December 2026.* This is a uniform obstruction to principalization of actual native prime ideals in abelian extensions of the rational field. It is not a statement about principalization in arbitrary number fields, and does not contradict the Hilbert class-field principal ideal theorem. No priority claim without specialist review.

Let z be primitive of order N>=3, K=Q(z), alpha=2-z. Let

 K'=K(rho),   rho²=2/z,   B_-=1-rho, B_+=1+rho.

The square root belongs to a cyclotomic field (sqrt 2 times a root of unity), so K'/Q is abelian and [K':K]<=2. The product B_-B_+=-alpha/z. The factors are integral and coprime: their difference 2rho has all prime support over 2, where alpha is a unit. Call these the two universal limbs. If N=Cn with C dyadic (possibly C=1), n odd, then K'=K exactly when C=4, as checked below; in that case the universal limbs are associates of the two fixed Aurifeuillian limbs in K.

## 1. Absolute small-house norm lemma

Let E/Q be **any finite abelian extension containing K**, with no bound on its conductor or degree. Let beta=prod_sigma (2-sigma(z))^k_sigma, with sigma in Gal(K/Q), k_sigma nonnegative integers, k=sum k_sigma>=1. Let q in O_E satisfy

 q bar q = beta bar beta.

Assume, for any fixed epsilon>0 and sufficiently large N (uniform in E and in the exponents),

 1<=k<=(1-epsilon) log log N/(2 log 9).

Then in a finite cyclotomic field M containing E and K', q is a unit times a product of factors among the full elements alpha_sigma=2-sigma(z), their individual universal limbs 1±sqrt(2/sigma(z)), and the complex conjugates of these, with multiplicities drawn from the multiset of factors of beta bar beta. More precisely a full alpha_sigma in the product counts as both its universal limbs, and its conjugate as both conjugate limbs. This statement holds for all q with the given exact norm identity, not only class generators.

The proof is the Loxton–Mann norm lifting in [native-cyclotomic-all-rank-element-divisor-rigidity.md](native-cyclotomic-all-rank-element-divisor-rigidity.md), but we spell out why the ambient field need not equal K.

Abelian E is a CM field here because it contains K with N>2. Complex conjugation commutes with its embeddings, so every complex absolute value of q equals that of beta and is <=3^k. Loxton, [Acta Arith. 22 (1972), Theorem 1](https://doi.org/10.4064/aa-22-1-69-85), writes q as a sum of S<=B_delta 9^((1+delta)k) roots of unity, for each fixed delta>0. We do **not** need to prune these roots into E or K: choose a cyclotomic M containing E, K', and all the S roots xi_i. The Kronecker–Weber theorem gives such an M; its conductor is wholly unrestricted. It is the order N of each distinguished binomial anchor, not the ambient conductor, that enters the lifting bound.

Use additive free lattice generators x_i for the S roots xi_i, and independent g_sigma for each k_sigma>0, mapping to sigma(z) of exact order N. There are at most k active generators g_sigma. Write Q=sum_i[x_i], D_sigma=2-[g_sigma]. The norm difference

 Q Q* - prod_sigma (D_sigma D_sigma*)^k_sigma

has a rational-coefficient term list of length L<=S²+prod_sigma(2 k_sigma+1)<=S²+3^k, with root-of-unity evaluation zero. Partition this list into minimal rational zero-sum sublists (repeated roots, if any, may be retained). By Mann, [Mathematika 12 (1965), 107–117, Theorem 1](https://doi.org/10.1112/S0025579300005210), each ratio between roots in a minimal sublist has order dividing R=prod_(p prime<=L)p. For each sublist impose every lattice relation R(v-v0)=0, with a chosen reference exponent v0 from that sublist. These relations preserve the actual evaluation exactly. Let G be the finitely generated abelian quotient and T its torsion subgroup.

The integer relation matrix after removing the common factor R has rows of Euclidean norm at most 4+2k: Q terms are differences x_i-x_j, target exponents have sum of absolute coefficients <=k among g_sigma. Smith normal form and Hadamard bound imply

 exp(T) <= R (4+2k)^(S+k).

For positive relation rank, the largest Smith invariant of the unscaled matrix is at most their product (the maximal-minor gcd), bounded by Hadamard; multiplying by R multiplies each nonzero invariant by R. In rank zero the bound is trivial. By Chebyshev, log R=O(L). Choosing delta small enough that (1+delta)(1-epsilon)<1, we obtain log exp(T)=o(log N), uniformly in the ambient field M. Since every g_sigma maps to a root of exact order N, each g_sigma has nonzero image in G/T.

Split G into its free part and T; specialize T using its actual root-of-unity character into the cyclotomic subfield F0 of M it generates. In each minimal sublist, all exponent differences are torsion by the imposed relations, so its specialized coefficient sum is precisely its actual original zero sum times a monomial divided by one nonzero root of unity. Thus it vanishes exactly. We obtain an ordinary Laurent polynomial identity over F0,

 Q_lift Q_lift* = prod_sigma (A_sigma A_sigma*)^k_sigma,

where A_sigma=2-eta_sigma Y_sigma^ell_sigma, eta_sigma a torsion root of unity and Y_sigma the monomial of a primitive free lattice element, ell_sigma>=1. The free directions may be dependent; no independence assumption is made. Evaluation under the actual free-group character into mu(M) sends A_sigma to alpha_sigma and Q_lift to q. Its coefficients are integral since the original coefficients are integers and torsion specialization uses roots of unity.

For each sigma separately, extend its primitive direction to a free basis. The binomial A_sigma is irreducible or splits into exactly two monic factors (up to a root-of-unity scalar) Y_sigma^(ell_sigma/2)±b, where ell_sigma is even and b²=2/eta_sigma lies in F0. The proof is the same cyclotomic Kummer argument as in the cited note: adjoining ell_sigma-th roots of unity and a root-of-unity ell_sigma-th root of eta_sigma^(-1), the splitting extension has degree d dividing ell_sigma, and its cyclic automorphism ratios imply 2^(d/ell_sigma) lies in an abelian field. A denominator ell_sigma/d>2 would generate a non-Galois real pure radical field, impossible in an abelian extension. Thus d>=ell_sigma/2; reducibility requires exactly the two Kummer orbit binomials of half degree. Each is irreducible also in the whole Laurent ring. Under specialization to M, the square of b/Y_sigma^(ell_sigma/2) is 2/sigma(z), so the two split factors specialize up to roots of unity to the universal limbs of that orientation. There is **no** restriction to C=4 at the lifting stage: a bigger abelian M can contain these universal roots even when K does not.

In the Laurent UFD write the target as a multiset of its irreducible factors, including all stars and repeated factors, and absorb the scalar units from the binomial factorizations. Different orientations might share associated factors, and an opposite orientation can share a star factor; we do not assume otherwise. Unique factorization says Q_lift is a scalar times a Laurent monomial times some submultiset product. In choosing an occurrence of an associated factor, retain its actual primitive integral representative. Each factor and star has content-one coefficient ideal; hence their product has content one by local Gauss at every prime of O_(F0). The integral Q_lift forces its scalar e to be integral. Comparing coefficient contents of Q_lift Q_lift* with the content-one target gives v_q(e)+v_q(conj e)=0 at every prime q of O_(F0), with both terms nonnegative. Thus e is a unit; its specialization and that of a Laurent monomial are units. Evaluating establishes the lemma.

## 2. Absolute element divisors and the fixed universal splitting field

Let gamma be any integral divisor of alpha^t in O_E in the same t range. Apply Section 1 to beta=alpha^t, q=(alpha^t/gamma)bar gamma. For this single anchor, the lift has either one irreducible binomial or two disjoint reciprocal-conjugate pairs (the corresponding roots have moduli 2^(1/ell) and 2^(-1/ell), respectively). Therefore the more precise evaluated formula is

 q = unit * B_-^(t-k_-) B_+^(t-k_+) bar B_-^k_- bar B_+^k_+,

with integers 0<=k_±<=t; in the irreducible lift take k_-=k_+.

Only primes over 3 can divide both alpha and bar alpha, since 2 alpha+z bar alpha=3. Such primes occur only when N=2*3^j, as reduction of z has order exactly two, while its prime-to-3 order is preserved. Thus unless this exception occurs, the two universal limbs are coprime to both conjugate limbs. In all cases, comparing valuations at primes away from that common support in M gives

 v_Q(gamma)=k_± v_Q(B_±)                                      (1)

when Q belongs to the corresponding limb, and zero outside alpha. We used here that gamma divides alpha^t and bar gamma has zero valuation at all non-common primes dividing alpha. This equality descends to E K' by cancellation of relative ramification indices.

If E contains K', then away from the common support gamma has exactly the ideal of B_-^k_- B_+^k_+. If N is not 2*3^j there is no common support at all and gamma is associated in E to this product. If E does not contain K', the quadratic extension E K'/E has its nontrivial automorphism swapping the two B limbs. The ideal of gamma extended from E is invariant under that automorphism. There are primes outside the common support dividing either universal limb for sufficiently large N: when K'!=K, Norm_(K'/K)(B_±)=-alpha/z, so their rational norm grows like that of alpha, whose possible 3-part in N=2*3^j is exactly 3; when K'=K (C=4) their norms grow by the cyclotomic norm formula. Hence (1) and invariance imply k_-=k_+. Consequently, except at the common 3-support, gamma has exactly the ideal of alpha^k in E; if that common support is absent, it is associated in E to alpha^k. This classifies divisors in **every** abelian extension by the same fixed two universal limbs, with the common-support limitation explicitly retained.

The criterion K'=K is the square-root test for sqrt(2/z). Writing N=Cn, C dyadic and n odd, the odd root factor has a square root already in K. For C>=8, sqrt2 belongs to K, and sqrt(2/U) would imply a primitive 2C-th root in K, impossible by the cyclotomic degree ratio. For C=2 or 1, sqrt(-2) or sqrt2 in K would, after adjoining i, force a primitive eighth root in Q(zeta_(4n)), again degree ratio two. For C=4, sqrt(2/U)=1±i explicitly belongs to K. This proves the criterion. The norm-growth assertions just used follow from the cyclotomic product formula |Phi_N(2)|>=c·2^phi(N); for C=4, the two fixed limb relative norms have |Phi_n(±rho0)| with |rho0|=sqrt2 and grow likewise. When N=2*3^j the classically stripped common norm factor is precisely 3.

## 3. Absolute sparse anti-invariant ideal profiles

Let p_i be actual native rational primes of exact order N for 2, and P_(i,sigma)=sigma(P_i) the prime owning alpha_sigma in K, with native depth h_i=v_(p_i)(2^N-1). Let

 (prod_(i,sigma) P_(i,sigma)^e_(i,sigma)) O_E = (gamma)

be any finite signed fractional ideal relation that becomes principal in the abelian extension E, with gamma in E*. All absent exponents are zero. Put delta_(i,sigma)=e_(i,sigma)-e_(i,bar sigma), k_sigma=max_i ceil(max(delta_(i,sigma),0)/h_i), and k=sum k_sigma. If k=0 the relation is conjugation-symmetric and we assert nothing. In the range of Section 1 for k>=1, the following **absolute native profile theorem** holds:

delta_(i,sigma)/h_i is an integer and is constant over all native primes i in the same fixed K-limb at orientation sigma (the full alpha_sigma except C=4, or its two fixed C=4 limbs, ignoring ramified support), including primes absent from the relation.

Indeed take beta=prod alpha_sigma^k_sigma and q=beta bar gamma/gamma. At a prime Q of E over P_(i,sigma), with relative ramification index e_Q, its valuation is

 v_Q(q)=e_Q (k_sigma h_i-delta_(i,sigma))>=0.

Nonnative primes have zero valuation of gamma and bar gamma and nonnegative valuation of beta. Thus q integral and q bar q=beta bar beta. Apply Section 1. Compare valuations in M at any prime Q above P_(i,sigma), with ramification factors now measured from K. Since p_i is native, it splits completely in K, and the primitive root giving 2 at P_(i,sigma) is unique. Hence among all full alpha orientations, exactly alpha_sigma has positive valuation at Q; conjugate factors contribute only if their orientation is sigma. Its two universal limbs are coprime at the odd prime Q, and the unique contributing limb has valuation e_Q h_i. Therefore the specialized multiset product of Section 1 gives v_Q(q)/(e_Q h_i) as a nonnegative integer constant across all Q in the same **universal** limb of that orientation. The left side is k_sigma-delta_(i,sigma)/h_i, independent of which prime Q over P_(i,sigma) was chosen.

When K'=K, these are the fixed C=4 limbs, proving the claim. When K'!=K, every native P_(i,sigma) splits into two primes in K', one in each universal limb of alpha_sigma: the nontrivial automorphism of K'/K interchanges the universal limbs of every orientation (the entire extension is abelian over Q), so if there were only one prime above P it would have equal valuations on both, impossible because their product has positive valuation and they are coprime. In the quadratic extension there are exactly two primes. Extensions of both to M exist; the same k_sigma−delta/h_i must therefore equal the universal-limb counts for both limbs. As this holds for every native i, the count is constant across the full K-limb. This proves the absolute profile theorem, including arbitrary ramification in the larger field. No comparison at ramified nonnative primes is needed.

## 4. Absolute native class orders and persistence through all abelian extensions

Let P be the actual owner of a native rational p of depth h>=2. For any finite abelian E/Q containing K, consider the extended ideal class [P O_E], of finite order m_E. A principal power P^m O_E satisfies the absolute profile theorem with k=ceil(m/h) (positive exponent at the identity), whenever k is in range. Therefore if the owning K-limb has another distinct native rational prime, no such power is principal for

 m/h <= (1−epsilon) log log N/(2 log 9)−1

for all sufficiently large N. More generally no such small power is principal when h does not divide m, even with just one native support prime. This is independent of the degree and ramification of E. In particular **every actual native square owner h>=2, whether mixed or pure, cannot be principalized as an individual ideal by any finite abelian extension of Q** once N is sufficiently large: apply the absolute profile theorem to m=1, k=1, since 1/h is nonintegral. It is an obstruction to abelian principalization, not to principalization in arbitrary number-field extensions (the ordinary Hilbert class-field principal ideal theorem is unaffected).

The same absolute profile applies to the sparse signed relations used in [native-tower-primary-broad-class-profile.md](native-tower-primary-broad-class-profile.md). On each fixed C,r prime-power ray, all of the tame/wild projected classes in that note's top band with l<=L(n)-1 remain nonzero **after extension to every abelian E/Q containing K** (reducing the band by one level gives a factor 1/r of slack in the normalized width, as required by the absolute logarithmic threshold; the band still grows and its highest layer l=0 is included) (replace any purported zero class by the corresponding principal relation in E and apply Section 3). The proof of their nonvanishing for mixed support is unchanged. The pure-native square case also follows by the exact positive depth argument there: unbounded h is larger than the bounded positive coefficient and r-divisible h cannot divide the distinguished prime-to-r coefficient; the bounded other-prime depth cases were already excluded in the base field by Washington. Thus for every actual native square owner at sufficiently high ranks on any fixed C,r ray, the class after extension to every E still contains a joint tame/wild projection with nonzero image. Its source in the base K has no r-primary component by tower-primary annihilation and no stabilized small-prime components by [native-uniform-relative-class-square-root.md](native-uniform-relative-class-square-root.md); those zero components remain zero after extension. Any surviving prime-primary component of this projected class must therefore be at a prime ell>=n^(1/2-delta) for every fixed delta>0 and sufficiently large n, by the same base-field stabilization argument. Since extension and Galois group-ring operators commute (automorphism lifts are immaterial on ideals extended from K), the order of the projected image divides the order of [P O_E]. So the square-root-rank class-order prime lower bound persists uniformly in E, not just in K. Moreover, the image of the Galois orbit module of [P] in Cl(E) inherits its Gal(K/Q) action because the kernel of extension is Galois-stable and choices of lifts act identically on extended ideals. Each indicated joint tame/wild profile has nonzero image; the prime-to-group-order character decomposition and Frobenius-orbit rank lower bound of that broad-profile note apply to the image module as well, with ranks adding across orthogonal components.

Equivalently, take the direct limit of ideal class groups over all finite abelian extensions of Q containing K under extension of ideals. The base class [P] has finite order, and its image orders over this directed family are divisors of that order, nonincreasing under further extension. Their minimum is attained by some E and equals the order in the direct limit: a relation becomes zero in the limit precisely when it becomes zero in some finite stage. Thus native square-owner class images in the absolute cyclotomic class-group direct limit retain a prime factor at least n^(1/2-delta) on the fixed rays, and the mixed-limb class order lower bound of the preceding paragraph holds there as well. We make no assertion about the whole direct limit or general capitulation phenomena unrelated to these actual native profiles. In particular persistence of a large odd prime of the anti-invariant class order at a prime ell not dividing the conductor also follows from a more general elementary Kummer observation (below); the additional content here is the simultaneous native profiles and element divisors in arbitrary abelian extensions, including comparisons at conductor primes.

These conclusions are uniform obstructions in abelian extensions of Q. They still do not exclude native square owners whose class order and nonabelian principalization can accommodate the constraints. Neither fixed-shift squarefree infinitude nor the unrestricted singleton problem is solved.

## 5. A general elementary check on the large odd-prime persistence

For perspective, let K be CM abelian over Q and let ell be odd with mu_ell not contained in K. Every anti-invariant ell-primary ideal class in K injects under extension to any finite abelian E/Q containing K. This fact can be seen directly and does not require the native norm classification. Suppose a nontrivial such class [a] has order ell^e and becomes principal in E, with generators a0 in K of a^(ell^e) and gamma in E of a O_E. The quotient gamma^(ell^e)/a0 is a unit. Dividing by its conjugate gives

 (gamma/bar gamma)^(ell^e)=(a0/bar a0)·xi

for a root of unity xi (Kronecker). Absorb an ell^e-th root of xi into a larger cyclotomic extension; hence an ell-th root beta of a0/bar a0 lies in some abelian extension of Q containing K and mu_ell. In that extension, let tau be any automorphism fixing K(mu_ell), and choose sigma fixing K but nontrivial on mu_ell (possible since mu_ell is not contained in K). Both act on beta by multiplication by ell-th roots; their commutativity forces tau(beta)=beta, since tau fixes these roots and sigma acts on them by a nonidentity exponent modulo ell. Thus beta belongs to K(mu_ell). This field has degree prime to ell over K; taking its norm and using Bezout shows that a0/bar a0 is an ell-th power in K itself. Its principal ideal is (a/bar a)^(ell^e), so freeness of the fractional ideal group forces (a/bar a)^(ell^(e-1)) principal. The anti-invariant assumption gives [a/bar a]=[a]^2, contradicting its exact ell^e order (ell odd). Thus injection holds. In the fixed dyadic r-power ray, the large odd primes ell!=r are not conductor primes, so their persistence can also be deduced this way. This observation by itself does not establish the absolute small-divisor classification or the absolute normalized native profile theorem above.
