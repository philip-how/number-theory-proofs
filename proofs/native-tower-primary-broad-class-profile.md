# Tower-primary annihilation and broad tame/wild class support for actual native owners

AI-assisted research proof, 27 December 2026. This extends the companion quantitative relative-class stabilization theorem to all fixed odd tower primes, with a growing band of tame and wild Galois projections. It is a restriction on actual ideal classes, not a rational squarefreeness theorem; no priority claim is made.

## A. The tower-primary obstruction needs no regularity or exact class-control theorem

Fix dyadic C>=2 and an odd prime r, K_j=Q(zeta_(C r^j)), j>=1. Let K_infty be their union, Gamma=Gal(K_infty/K_1)≅Z_r, tau a topological generator, and A_j the r-primary class group. Since C is coprime to r, each prime over r is totally ramified at each step K_(j+1)/K_j (locally, adjoining the r^j roots of unity is totally ramified over the fixed unramified cyclotomic C-part). In particular the extension is ramified. The norm A_(j+1)→A_j is surjective: by Chebotarev and trivial intersection of the Hilbert class field of K_j with the ramified cyclic prime-degree extension K_(j+1), every class is represented by a prime that splits in K_(j+1), hence is a norm. Primary decomposition then gives the same surjectivity on the r-primary subgroup and, since complex conjugation commutes with norms and 2 is invertible, on its minus part.

Write X^- = inverse limit under norms of the minus r-primary class groups. The projection X^-→A_j^- is surjective for every j (inverse limit of finite surjective systems). It is equivariant for Gamma, whose subgroup Gamma^(r^(j-1)) acts trivially on A_j. Therefore

 (tau^(r^(j-1))-1)X^- maps to zero in A_j^-.                   (A.1)

This inclusion is all we need; exact equality with the coinvariant kernel, which can be more delicate when several primes ramify, is not assumed.

By the Iwasawa structure theorem and Ferrero–Washington [The Iwasawa invariant mu_p vanishes for abelian number fields, Ann. Math. 109 (1979), 377–395](https://annals.math.princeton.edu/1979/190-2/p05), X^- is a finitely generated Z_r-module (mu=0). We give the torsion-free argument for completeness. Extension of ideals from K_j to K_(j+1) is injective on minus r-primary class groups. For a capitulating class represented by an ideal I, choose a generator a of I O_(K_(j+1)); the cocycle sigma→sigma(a)/a in units yields an injection of the capitulation kernel into H^1(G,E_L) (if it is a coboundary, a times an appropriate unit belongs to K_j, and injectivity of ideal extension makes I principal). This injection respects complex conjugation. For G=Gal(K_(j+1)/K_j), complex conjugation acts trivially on G because the fields are abelian. It acts trivially on the quotient E_L/mu_L of units by roots of unity: a unit divided by its conjugate is a root by Kronecker (all complex absolute values one). Hence H^1(G,E_L/mu_L) has trivial minus r-primary part. The long exact sequence in unit cohomology reduces the minus r-primary part of H^1(G,E_L) to that of H^1(G,mu_L), which is zero. Indeed the prime-to-r root-of-unity part has zero cohomology for an r-group. On the cyclic r-primary part mu_(r^(j+1)), a generator of G acts by raising to 1+u r^j with u a unit modulo r. The norm operator acts by exponent r modulo r^(j+1) (expand and use odd r), so its kernel is mu_r. The image of sigma-1 is exactly mu_r as well. The cyclic H^1=ker norm/(sigma-1) formula gives zero. This proves the claimed injection on minus classes.

If X^- had nonzero torsion, its r-torsion subgroup would be finite because X^- is finitely generated over Z_r. Choose a nonzero x of order r; a sufficiently small open subgroup of Gamma acts trivially on this finite torsion group by continuity. For all sufficiently large j the projection x_j of x to A_j^- is nonzero. Extension composed with norm on the cyclic step is the sum of automorphisms, so j_(j+1,j)(x_j)=r x_(j+1)=0 because the last tower subgroup fixes x. This contradicts injectivity on minus classes. Thus X^- is torsion-free, hence finite free over Z_r. This is the usual Iwasawa minus no-finite-submodule property here proved directly.

For 0<=l<=j-2 let H_l be the order-r^l subgroup of Gal(K_j/K_1), let N_l be its sum operator, and put

 E_l=r N_l−N_(l+1).

On the infinite module use the explicit lifts N_l=Σ_(a=0)^(r^l−1) tau^(a r^(j−1−l)), T=tau^(r^(j−l−2)), and N(T)=1+T+...+T^(r−1). These have N_l N(T)=N_(l+1) exactly as group-ring endomorphisms. By continuity the action of a sufficiently high power tau^(r^s) on the finite space X^-/r X^- is trivial. Thus whenever j−l is sufficiently large (depending only on the fixed C,r tower), T=I+r B on the free Z_r-module. Expand

 N(I+rB)=r I + Σ_(k=1)^(r−1) binom(r,k+1) r^k B^k.

Every term beyond rI is divisible by r², since r is odd, so N(T)=r U with U≡I mod r invertible. The integral polynomial Q(T)=(r−N(T))/(T−1) has Q(1)=−r(r−1)/2 divisible by r. Hence Q(T)=r V for an integral endomorphism of X^- when T≡I mod r. All these operators commute with tau and with each other (including U^-1). It follows that

 E_l=N_l(T−I)r V
     =N_l(T−I)N(T) U^-1 V
     =(tau^(r^(j−1))−1) U^-1 V.                                (A.2)

By (A.1), E_l annihilates A_j^- **at the tower prime r**, uniformly for all l with j−l sufficiently large. This conclusion needs neither regularity of r nor exact coinvariant control nor a bounded correction. It is an exact identity in the endomorphism ring of the free minus Iwasawa module followed by a surjective projection. Ferrero–Washington is the only deep tower-r input.

## B. Nonvanishing of every odd tame rational component through a growing band of high wild levels

Keep the above fixed C,r, let n=r^j and alpha=2-U zeta_n with U primitive C-th root. A true native owner p has exact order Cn for 2 and corresponding prime P in alpha, to depth h=v_p(2^(Cn)-1). The owning fixed limb is alpha unless C=4, in which case it is the appropriate one of the two fixed Aurifeuillian limbs, and we call its support at actual native rational primes the native support. (Ramified primes are left separate.) The result below applies to every actual native square owner h>=2, and to ordinary native owners h=1 when their limb has at least two distinct native rational prime factors. All statements are for sufficiently large j, uniformly in p and h.

Write Gal(K_j/Q)=Delta × Gamma_j with Delta of order D=phi(C)(r−1), and Gamma_j the cyclic wild group of order r^(j−1). This decomposition is canonical by the standard Teichmuller decomposition on the r-part and the coprime C-part. Complex conjugation c lies in Delta because Gamma_j has odd order. Let O be a rational Galois orbit of odd one-dimensional characters of Delta (chi(c)=−1). Put

 Theta_O=Σ_(delta∈Delta) c_O(delta) delta,
 c_O(delta)=Σ_(chi∈O) chi(delta)^(-1).

These coefficients are rational algebraic integers, hence ordinary integers; c_O(c delta)=−c_O(delta) and |c_O(delta)|<=|O|<=D. At the identity c_O(1)=|O|. Over any coefficient field of characteristic zero containing the character values, Theta_O acts as D on the characters in O and zero on all other tame characters, by character orthogonality. Also r does not divide |O|: if chi has order d_O, then |O|=phi(d_O), with d_O dividing D or its exponent; each prime divisor q of d_O divides phi(C)(r−1), hence q<=r−1 (or q=2), so every factor q^(a−1)(q−1) of phi(d_O) is prime to r.

Define y_(O,l)=Theta_O E_l[P] in the ideal class group. We assert that for all 0<=l<=L(n),

 y_(O,l)!=0, where L(n)=floor(log_r((log log n)/(2 B log 9)))
 and B=2 D²(r−1)+D r/2.                                         (B.1)

This L tends to infinity as log_r log log n+O_(C,r)(1), and is eventually below j−2. The threshold chosen is a convenient uniform one, not optimal.

Suppose the class were zero. In the corresponding signed principal relation among P's Galois orbit, exponent e_(delta,g)=c_O(delta) f_l(g), where f_l is r−1 on H_l, −1 on H_(l+1)\H_l, zero elsewhere. Because Theta_O is odd, e_(c delta,g)=−e_(delta,g); the anti-invariant exponent differences are exactly 2e. Their positive normalized width in the [prime-power multi-orientation sparse profile theorem](fermat-native-element-divisor-rigidity.md#7-sparse-multi-orientation-principal-ideal-relations-and-a-fixed-ray-class-group-obstruction) is at most

 K ≤ (sum_sigma |e_sigma|)/h + #{positive e_sigma}
   ≤ [2 D²(r−1)/h + D r/2] r^l
   ≤ B r^l ≤ (log log n)/(2 log 9).

Indeed sum_g |f_l(g)|=2(r−1)r^l, sum_delta |c_O(delta)|<=D², and positive and negative e's pair off under c. Here all other native owners, absent from the relation, have zero exponent. So the prime-power sparse theorem applies uniformly: the normalized differences by native depth must be integers constant over all native primes within the same orientation and fixed limb.

At the identity orientation the positive difference is 2|O|(r−1), between 1 and 2D(r−1). If there is another native rational prime in the same limb, its normalized difference is zero, contradicting the positive normalized difference at P. This covers all mixed cases, including h=1. In the pure-native case (only one actual native rational prime in the limb), if r|h the distinguished positive difference is prime to r (as just noted, r∤|O|), so its division by h is nonintegral. It remains to handle pure-native h>=2 with r not dividing h and h bounded by 2D(r−1).

We show that on this fixed tower, for each fixed prime ell!=r, a pure-native depth h is not divisible by ell at all sufficiently large j, even if ramified primes also divide the limb. Every nonnative prime divisor of alpha lies over r: at a prime not dividing Cn the root of unity reduces to a primitive Cn-th root, so a prime divisor of alpha there is native; at 2 alpha is a unit. For C=4 its limbs divide alpha, so the same assertion holds. When L_own is pure in native support, its ideal is P^h R with R supported solely over r. All primes over r are fixed by the wild Galois group because they are totally ramified over K_1. The wild conjugates of this fixed limb are consistent, in C=4 because U and its square-root coefficient are fixed. Thus h([P_sigma]−[P_tau])=0 for wild sigma,tau. For distinct wild sigma,tau, these class differences have exact order h: any relation a([P_sigma]−[P_tau])=0 with 0<a<h has positive anti-invariant difference a at sigma and bar tau, normalized width at most two, and nonintegral a/h; impossible by the same profile theorem (wild automorphisms, of odd order, are never conjugate to each other by multiplication with c).

If a fixed ell!=r divides h, put a=h/ell. The r^(j-1) classes a([P_sigma]−[P_id]) indexed by wild sigma are pairwise distinct, each killed by ell. But Washington shows the ell-primary class-group order on the fixed abelian cyclotomic Z_r extension is bounded independently of j. This excludes every fixed ell!=r as a divisor of h at all sufficiently large j. In particular a pure-native h>=2 coprime to r must eventually exceed 2D(r−1), by taking the finite set of primes up to that bound. The positive normalized difference at the identity is then strictly between 0 and 1, again impossible. Thus all cases in the assertion are proved. Nonnative ramified powers need not be principal and were not discarded in this argument.

This proves nonvanishing (B.1) simultaneously for every odd rational tame character orbit and every l in a growing high wild band, for all the stated actual owners. It is stronger than merely distinguishing two conjugate classes.

## C. Consequence: large-prime constituents at every one of these tame/wild components

The element y_(O,l) is anti-invariant because Theta_O is odd. By (A.2), its r-primary projection is zero for all l in (B.1), since j−l tends to infinity. For any fixed prime ell!=r dividing 2D, Washington's stabilization of the full ell-primary class group on the fixed tower implies that high wild tower subgroups act trivially on it: extension is injective by the norm-extension identity (degree a power of r prime to ell), and equal cardinalities give surjectivity. For l in (B.1), H_l and H_(l+1) are entirely in such high subgroups, so E_l acts as r*r^l−r^(l+1)=0 there. Hence some odd ell not dividing rD occurs in the order of each nonzero y_(O,l), and we may count only such ell. As y_(O,l) is obtained by a group-ring operator on [P], its order divides the order of [P].

Let s=j−l and ell be one of these primes. In the ell-primary class group, E_l/r^(l+1) is the primitive wild projector onto characters trivial on H_l and nontrivial on H_(l+1). Orthogonality follows by evaluating the two subgroup sums on each character of the cyclic Gamma_j; the group order is invertible at ell. Hence the ell-component of y_(O,l) is fixed by H_l and has zero sum over H_(l+1)/H_l. It is the extension of an ell-primary minus class from K_s: extend its norm down from K_j to K_s, which is N_l acting as r^l on an H_l-fixed element; multiplication by r^l is invertible. Extension is injective by norm-extension identity, so its class down to K_s is nonzero and not fixed by the last subgroup Gal(K_s/K_(s−1)); otherwise its norm sum would equal r times that nonzero element. Thus the ell-primary minus class group at level s has not yet stabilized.

By the [uniform quantitative Washington argument](native-uniform-relative-class-square-root.md), for every fixed eta>0 we have

 s <= (2+eta) v_r(ell^(r−1)−1) + O_(C,r,eta)(1).

And by the p-adic Subspace Theorem bound in that proof, v_r(ell^(r−1)−1) <= (1+eta) log_r ell for all sufficiently large ell. Since s>=j−L(n)=j−O(log log log n), ell grows uniformly; taking eta small proves that for every fixed delta>0, for sufficiently large n,

 ell >= n^(1/2−delta).                                        (C.1)

In particular this removes the regularity restriction from the square-root-rank class-order prime result for every fixed odd r and every fixed dyadic C, including irregular r and C with multiple ramified primes. It holds for each odd rational tame orbit O and each high wild level s in the growing band, not just some top-layer prime.

There is also a rank requirement. Let B be the subgroup of the class group generated by the full Galois orbit of [P]. Fix a prime ell not dividing rD, and let B_ell be its ell-primary subgroup. For each pair (O,l) whose y_(O,l) has nonzero ell-primary component, the product of the two commuting idempotents (Theta_O/D)*(E_l/r^(l+1)) gives a nonzero direct summand B_(O,l,ell) of B_ell. Distinct pairs give orthogonal summands, by character orthogonality for the tame and cyclic wild groups, so they are independent. Its nonzero reduction modulo ell (a finite ell-group has nonzero quotient by ell if nonzero) is a module over F_ell[Delta×Gamma_j]. Since ell does not divide the group order, over the algebraic closure it decomposes into characters whose tame character belongs to O and whose wild character has exact order r^(s−1). Every tame character in O has the same order d_O, and d_O is prime to r, so these combined characters have order d_O r^(s−1). Frobenius over F_ell acts on their values by raising to ell; its orbit size is exactly

 f_(O,s,ell)=ord_(d_O r^(s−1))(ell).

Because the module is defined over F_ell, its dimension is a positive multiple of this degree, in particular at least it. The ell-rank of a finite abelian ell-group equals the dimension of its ell-torsion subgroup, hence ranks of subgroups are bounded by the ambient group's rank. The summands for all active pairs thus yield

 rank_ell(B_ell^-) >= Σ_(active O,l at this ell) ord_(d_O r^(j−l−1))(ell).      (C.2)

All summands here are minus because the tame types are odd. This is also a lower bound for the rank of the full minus ell-class group and a lower bound for v_ell of the relative class number. In particular each summand forces at least ord_(r^(s−1))(ell) dimensions, with exact formula ord_r(ell)*r^max(0,s−1−b_ell). For a near-threshold ell (log_r ell about s/2), the forced rank is about r^(s/2−o(s)); for an arbitrary ell it is at least r^(s−1)/ell^(1+eta) by the same Subspace bound on b_ell. A single ell may supply several different pairs, but then the ranks add; no claim of distinct primes at different pairs is made.

## D. A depth-sensitive order bound at each component when actual native support is mixed

If the owning limb has at least two distinct native rational prime factors, no positive multiple of the relation used in B can satisfy sparse profile rigidity (the other owner remains absent, giving zero ratio). For m_(O,l)=order(y_(O,l)), repeat the K calculation with coefficient vector multiplied by m_(O,l), obtaining

 K ≤ [2 D²(r−1) m_(O,l)/h + D r/2] r^l.

If K were ≤T(n)=(log log n)/(2 log9), the principal relation would violate the constant profile. Thus

 m_(O,l)/h > [T(n)/r^l − D r/2]/[2 D²(r−1)].                   (D.1)

For l sufficiently below the top bound in (B.1), this forces orders growing at least as h loglog n/r^l, independent of p size. Similarly take g=[P/bar P] and the norm-like vector N_l g. A positive multiple relation of it has positive anti-invariant difference 2a at r^l wild orientations, so K=r^l ceil(2a/h)≤r^l(2a/h+1). Hence for m_l=order(N_l g),

 m_l/h > [T(n)/r^l − 1]/2.                                     (D.2)

The order of N_l g is the order of the norm of g down to K_(j−l) if its prime-to-r part is considered (extension injective at non-tower primes); no such identity for the tower-primary part is assumed. (D.1)–(D.2) are lower bounds for actual Galois-projected and norm-extended class orders, not for the rational cofactor itself.

The broad tame/wild profile and square-root-rank prime restriction constrain native mixed square owners of all heights in all fixed dyadic odd-prime-power rays. They do not exclude such owners; class groups can have the required large prime components and ranks. Erdős #1102 fixed-shift squarefree infinitude remains open.
