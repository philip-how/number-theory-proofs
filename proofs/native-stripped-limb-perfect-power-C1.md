# Perfect-power obstruction for stripped native limbs on fixed prime-power rays, and the C=1 extension

*AI-assisted proof note, 27 December 2026.* This uses the sparse ideal-profile theorem and the arithmetic class-order constraints in the companion notes. It does not prove squarefree infinitude, and classical perfect-power results cover a number of its rational-value consequences. The purpose is to relate actual primitive owners, including all-depth pure-support profiles, to high-layer ideal-class action.

## 1. C=1 (the odd-rank factor of the minus shift)

All prime-power-rank sparse-divisor results in [fermat-native-element-divisor-rigidity.md](fermat-native-element-divisor-rigidity.md) and the class relation bounds in [fermat-native-class-orbit-relations.md](fermat-native-class-orbit-relations.md) extend to C=1. In this case take U=1, F=Q, K=Q(zeta_n), n=r^j odd prime power, and alpha=2-zeta_n. Here are the checks for the minor differences.

The relative minimal polynomial is Phi_n, so the same fiber kernel, modal variance bound and torsion-character lifting work with coefficient field F=Q. After specialization of the torsion character, E=Q(zeta_(r^v)) has odd conductor, eta is an odd-order root, and the lifted binomial A=2-eta Y^ell is irreducible: the Kummer degree argument in Section 3 of the cited element-divisor note leaves only the potential square root sqrt(2/eta) in E; existence of that square root would give sqrt 2 in E since eta is an odd-order square. This is impossible, because an odd-conductor cyclotomic field is unramified at 2, while Q(sqrt 2) is ramified there. Equivalently adjoining i to such an E would not contain a primitive eighth root (degree comparison). Thus there is no split limb and no C=4 alternative.

Also 2alpha+zeta_n bar alpha=3, so a common prime divisor of alpha and bar alpha lies above 3. At such a prime, the prime-to-3 order of zeta_n would have to be 2, since zeta_n would reduce to -1. But its order n is odd. This is impossible; hence alpha and bar alpha are coprime. Thus there is no ramified lambda exception either. In fact a nonnative prime divisor of alpha could lie only over r (alpha is a unit at 2 and other residue characteristics preserve the primitive order); at r, zeta_n reduces to 1 so alpha reduces to 1, excluding it. Consequently all rational primes dividing Norm(alpha)=Phi_n(2) are native of exact order n for 2.

The height-free divisor classification now states: uniformly for all sufficiently large odd prime powers n and for integral gamma|alpha^t with t<=(1-epsilon)log log n/log9, gamma is a unit times alpha^k (0<=k<=t). In particular alpha is irreducible as an element (not necessarily a prime element), and a singleton owner class P with h=v_p(Phi_n(2)) has class order m obeying m/h >=(1-o(1))loglog n/log9 unless the entire alpha ideal is pure P^h, in which case m=h. The exact multi-orientation sparse profile theorem likewise holds with one native limb per orientation, using F=Q in the same lifted norm proof.

The constant-house recurrence theorem also extends without change except for its optional cyclotomic-polynomial filter at the one small rank n=3. The Fourier owner is primitive of odd order n and a=2. The unfiltered bound works for all n; the filter (1+X)(1+X+X²) is a unit modulo every actual native prime at primitive n-th root orientations for n>3 (not a claim of global algebraic-unit status). Thus the same logarithmic class-order bounds for polynomial-height owners hold on all large ranks C=1.

Finally the tower-primary annihilation and broad tame/wild profile note [native-tower-primary-broad-class-profile.md](native-tower-primary-broad-class-profile.md) applies verbatim: the tower K_j=Q(zeta_(r^j)) is the same field tower as C=2, its tame group is the r−1 cyclic group, and the odd rational tame projectors and high wild projectors depend only on these fields. Their nonvanishing uses exactly the native profile just established. Hence the same universal class-order prime bound ell>=n^(1/2−delta) for each fixed delta>0 and sufficiently large n applies to every actual native square owner of Phi_n(2) and every ordinary native owner in mixed native support.

For the fixed minus shift 2^(r^j)−1, its factors Phi_(r^a)(2), 1<=a<=j, have pairwise disjoint rational prime support by the exact order statement. Thus the sequence is squarefree at a given rank precisely when every preceding primitive factor is squarefree. A mixed native square owner of any high factor is subject to the class-order restriction, but this does not show that such a factor or all preceding ones are squarefree.

## 2. Arbitrary fixed C and r: stripped limbs and their high-rank perfect powers

Fix now any dyadic C>=1, odd prime r, n=r^j with j tending to infinity, U primitive C-th root (U=1 for C=1), and alpha=2-U zeta_n. A fixed limb L means alpha unless C=4, in which case it means either of the two fixed Aurifeuillian factors zeta_n^w±rho, where w=(n+1)/2 and rho^2=2/U in Q(i). Define the stripped rational norm

 N = |Norm_(K/Q)(L)| / r^e,     e=v_r(Norm_(K/Q)(L)).

The value N is an integer; it removes only any ramified support. Every remaining prime is a true native prime p of exact order Cn for 2 (exact n if C=1), splitting completely with precisely one owner in alpha and at most one limb. We prove the following high-rank obstruction by the new class-profile mechanism:

**For each fixed C,r, all sufficiently large j, neither stripped rational limb norm is a nontrivial perfect power.** Here there is one norm unless C=4. In particular no high-rank limb can be supported on only one actual native rational prime to depth at least two, even if the limb also has ramified prime factors.

This perfect-power conclusion is not presented as a new general Diophantine finiteness statement: the classical Schinzel–Tijdeman theorem [On the equation y^m=P(x), Acta Arith. 31 (1976), 199–204](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf) and standard fixed-exponent methods already cover many such fixed-polynomial perfect-power cases; Nagell–Ljunggren covers particular cyclotomic norms. To see the fixed-polynomial shape even in the C=4 case, write m=n/r and rho^m=c x with c in {±1±i} depending only on m modulo 8, and x=2^((m−1)/2). Then the rational norm of the limb is Phi_r(c x) Phi_r(bar c x). Its two root sets are disjoint because c/bar c has order four, whereas the ratios of r-th roots have odd order; the resulting integer polynomial has distinct roots. Removing the bounded ramified factor r^e leaves a finite family of rational polynomials. Thus no novelty claim is made for finiteness consequences already within classical superelliptic methods. The present argument supplies a uniform mechanism tied to actual prime ideals and eliminates every exponent by the new square-root-rank class-order bound. It is independent of a complete classification of classical equations.

### 2.1. Turning a hypothetical rational power into a root ideal

Suppose for large j that N=y^q with integers y>=2,q>=2. Write p_i for all distinct actual native primes of this limb, h_i their full native depth, and P_i their owning ideals. The exponents h_i are each divisible by q because each has relative residue degree one and exactly one owning prime. Thus (L)=R A^q with

 A=prod_i P_i^(h_i/q),

where R is the ideal supported over r. All these ramified primes are fixed by the wild tower group Gamma_j, since K_j/K_1 is totally ramified at every prime over r. The fixed limb's wild conjugates stay within the same limb family; in C=4 the constant rho is fixed by wild conjugation. Therefore for its wild conjugates A_sigma,

 q([A_sigma]−[A_tau])=0 for all wild sigma,tau.

For distinct wild sigma,tau, this class difference has exact order q for sufficiently large n. Indeed if 0<a<q made it principal, then the signed native relation among the P_i orbits has positive anti-invariant exponents a h_i/q at orientation sigma and bar tau, so normalized ratio a/q is strictly between zero and one. Its positive normalized width is at most two, independently of a,q,h_i and number of p_i. The sparse multi-orientation theorem (either the prime-power version or the all-rank version) forbids it. Hence the difference has order q.

For any fixed prime ell!=r dividing q, put a=q/ell. The r^(j−1) classes a([A_sigma]−[A_id]) for wild sigma are pairwise distinct and all killed by ell. Indeed the difference between the classes indexed by sigma,tau is a multiple of an exact order-q element, giving a nonzero order-ell element when sigma!=tau. This contradicts Washington's bounded ell-primary class orders on the fixed abelian tower for all sufficiently large j. Thus every fixed ell!=r is eventually excluded from the hypothetical exponent q. This conclusion is uniform in y and all native depths.

### 2.2. A top wild projection forces a large prime dividing q

Let Gamma_j be the order-r^(j−1) wild group, and H its last order-r subgroup. Put N_H=sum_(sigma∈H) sigma and E_0=r-N_H. In the class group q E_0[A]=0: q[A]=−[R] from the principal limb and [R] is fixed by H, so E_0[R]=0.

To have an anti-invariant projected element, use g=[A/bar A]. Then q E_0 g=0 as well. The signed native exponent relation if E_0 g were zero has exponent at (i,sigma) equal to (r−1)h_i/q for sigma=id, −h_i/q at other sigma∈H, and the negative at conjugate orientations. Its normalized anti-invariant differences are 2(r−1)/q and −2/q at the two kinds of wild orientations, and the negations at their conjugates. The normalized positive width is

 ceil(2(r−1)/q) + (r−1) ceil(2/q) <=2(r−1)

for q>=2, a constant depending only on r, regardless of all h_i and number of native primes. If q>2, the ratio 2/q at any nonidentity wild orientation is nonintegral, contradicting sparse profile rigidity. Thus E_0 g!=0 for every q>2; the possible case q=2 was already excluded for sufficiently large j by the preceding fixed-ell argument with ell=2!=r. This also handles q divisible by the tower prime r: since r odd, 2/q is then nonintegral.

By Section A of the tower-primary broad-profile note, E_0 annihilates the r-primary minus class group at all sufficiently high levels; consequently E_0 g has no r-primary component. Its 2-primary component is also zero at high levels by fixed-2 Washington stabilization, since the last wild subgroup acts trivially there and E_0 sends every fixed class to zero. The nonzero class E_0 g therefore has a nonzero component at some odd ell!=r, and ell must divide q. Since N_H E_0=0, this nonzero ell-primary minus class is not fixed by H (otherwise N_H acts by r, invertible at ell). The uniform quantitative relative-class stabilization theorem [native-uniform-relative-class-square-root.md](native-uniform-relative-class-square-root.md) now gives

 j <= (2+eta) v_r(ell^(r−1)-1) + O_(C,r,eta)(1)

for every fixed eta>0. Its p-adic Subspace theorem bound on the Fermat valuation yields for every fixed delta>0 and all sufficiently large n

 q >= ell >= n^(1/2−delta).                                      (P.1)

This applies to an arbitrary perfect power y^q, not merely a rational prime power. In particular the small-exponent case q=r was handled without any regularity assumption on r.

### 2.3. A logarithmic upper bound for q by the rational norm shape

The ramified exponent e is bounded uniformly in j. At each prime over r, zeta_n reduces to one. If 2-U is nonzero modulo the corresponding prime of F=Q(U), then alpha is a unit there. Otherwise v_(P)(2-U)>=phi(n), because r is totally ramified in the r^j cyclotomic part over F, while v_(P)(1-zeta_n)=1. Since alpha=(2-U)+U(1-zeta_n), its valuation is exactly one at such a prime (for phi(n)>1). Thus every prime over r dividing alpha, and hence a limb L dividing alpha, has valuation one at most. The sum of residue degrees of the primes of F over r is phi(C), unchanged in the totally ramified extension, so

 0<= e <= phi(C).                                                (P.2)

For the full limb alpha,

 Norm_(K/Q)(alpha)=Phi_(C r^j)(2)=Phi_(Cr)(2^(r^(j-1))).

The fixed polynomial Phi_(Cr) is monic of degree phi(C)(r-1), so this positive integer equals 2^M(1+O_(C,r)(2^(-n/r))), where M=phi(C)phi(n). For C=1 the same identity holds. For C=4 one Aurifeuillian limb L=zeta_n^w±rho has relative norm over Q(i), up to a root-of-unity factor, Phi_n(±rho), whose rational norm is |Phi_n(±rho)|². Since |rho|=sqrt(2),

 Phi_n(±rho)=( (±rho)^n−1 )/( (±rho)^(n/r)−1 )
            =(±rho)^phi(n) (1+O_r(2^(-n/(2r)))).

Thus in this case |Norm L|=2^M(1+O_r(2^(-n/(2r)))) with M=phi(n). The implicit constants are fixed. Every limb norm is odd because it divides the odd Norm alpha, and grows unboundedly, so the stated relative error is nonzero for sufficiently large n (the integer is not the even 2^M).

Under the hypothetical power y^q, let

 Lambda=q log y + e log r − M log 2 = log(|Norm L| / 2^M).

The preceding estimates show Lambda!=0 and log|Lambda| <= -c_(C,r)n + O_(C,r)(1) for some fixed positive c (such as any c<log2/(2r)). Also q log y=log |Norm L|−e log r<=C_(C,r)n, so q<=C'n and log y<=C'n/q; M=O_(C,r)(n), and e is fixed-bounded by (P.2). Since y has only native prime divisors, it is coprime to 2r. Apply Matveev's real logarithmic-form bound, [An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II, Izv. Math. 64 (2000), 1217–1269, Corollary 2.3](https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf), to the positive rational bases y,r,2 (or y,2 if e=0). Their degree is one; heights are their logarithms; the coefficient bound is O_(C,r)(n). The result yields

 log |Lambda| > -C''_(C,r) (log y) log n
             >= -C'''_(C,r) (n/q) log n.

Comparing with the exponentially small upper bound gives q=O_(C,r)(log n), contradicting (P.1) with any fixed delta<1/2. This proves the stated perfect-power obstruction for all fixed C and r.

In particular a large class-prime component has been turned here into an actual arithmetic contradiction under a *pure* (or entire perfect-power) hypothesis. The key missing step toward squarefreeness remains the mixed case: one h_i>=2 does not make the other native exponents divisible by a common q, so the root ideal A of the entire limb cannot generally be formed. We do not infer that any fixed-shift sequence, or even any one fixed ray, has infinitely many squarefree terms.

## 3. Exact arithmetic diagnostics

The companion BigInt checker, `checks/native-stripped-limb-perfect-power-C1-check.js`, verifies 90 full cyclotomic norm quotients and 90 exact ramified valuations (C in {1,2,4,8,16,32}, r in {3,5,7,11,13}, 1<=j<=3), 30 Gaussian limb norm identities and exact fixed-polynomial phase identities, and 19,440 normalized root-ideal width checks. These checks verify formulas only, not the asymptotic class-profile theorem or any search for unknown native owners.
