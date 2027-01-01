# Almost quadratic logarithmic reciprocal native-bank growth from a full original power menu

1 January 2027. This strengthens the single-shift sparse reciprocal-bank dichotomy by using an entire actual power menu of linear length, prime rows and primitive lattice points. Scope is crucial: the native bank below is the full FIXED RECIPROCAL tame-contact bank, not necessarily also tame-contacting the unpowered original shift. Its counted members really occur in one of the original power-color rows. No isolated repeated original owner is excluded.

Fix odd C>1, A=-2. Let K(Y) count odd primes <=Y supporting recurring square contacts of C^m+2. Let W_rec(Y) count primes p<=Y, p coprime to 2C, for which A belongs to <C mod p>, and Q_p(C)=0, Q_p(2) != 0, where Q denotes the ordinary Fermat quotient modulo p. In particular these are genuine fixed reciprocal tame contacts, native to C and ordinary to 2. A member need not support the unpowered original C shift if ord_p(A)<ord_p(C). Let

    G(X)=(log X)^3/[(loglog X)(logloglog X)^3].

Assume K(Y)=o(G(log Y)). Then for **every fixed eta>1**,

    limsup_(Y->infty) W_rec(Y) (loglog Y)^eta / (log Y)^2 = infinity.     (1)

In particular W_rec(Y) is not O((log Y)^gamma) for any fixed gamma<2. This is stronger than the existing single fixed-original-shift sublinear-log obstruction, but applies to the broader fixed reciprocal bank. It does NOT assert (1) for the narrower W with both unpowered original and reciprocal tame contacts.

## 1. Full power menu and mismatch entropy, even when the shift exceeds the row prime

Choose fixed reduced prime progression R_X={r prime: X<r<=2X, r=r0 mod D0}, and fixed power progression U_X={1<=u<=floor X: u=1 mod M0}, by the modular mismatch proof of the [uniform reciprocal entropy theorem](power-menu-uniform-reciprocal-entropy-intrinsic-order.md). Thus N=2^r+C^u, A^r=C^u mod every prime factor p, Q=ord_(F_p^*/<C>)(A) is 1 or r, and every private factor (Q=r) is 1 modulo r. The exact nonprivate part M(r,u) is the product of the full actual prime powers with Q=1. Then

    M(r,u) = 2+C^u mod r,  M(r,u) != 2+C^u.

For completeness, if 2+C has a prime divisor q !=3, choose r=-1 mod ord_q(A), u=1 mod ord_q(C). Here C=A mod q, ord_q(A)>2, so q divides 2+C^u but not 2^r+C^u. If 2+C=3^k, k>=2, use r=5 mod 6 and u=1 mod ord_9(C). Then N=3 mod9, whereas 2+C^u=0 mod9; hence M cannot equal the target. These choices are fixed for all X and give asymptotically c_C X^2/log X labels. The target need not be smaller than r; do not assert M>=r+target in the current menu.

Remove prime rows with ord_r(C)<X^(1/3). Every such r divides the nonzero integer product of the C^j-1 for j<=X^(1/3), whose log size is O_C(X^(2/3)); thus there are only O_C(X^(2/3)/log X) such rows. This removes o(X^2/log X) labels. On the remaining rows, for any fixed attained integer product m, its necessary congruence C^u=m-2 mod r permits at most 1+X/ord_r(C)=O(X^(2/3)) colors at each r, including when the RHS is zero (no solutions). Therefore on ANY fixed positive-proportion sample of the entire Cartesian labels, after discarding these negligible rows, each M atom has probability O(X^(-1/3)). Indeed there are O(X/log X) row primes, and the sample has size comparable to X^2/log X. It follows that the entropy of M is at least (log X)/3-O(1). The same counting with target C^u=-2 mod r removes all p=r contacts at negligible total label cost. We now always work after both deletions. This atom bound is the replacement for the small-target argument and does not require any upper bound on log M.

**Sparse bank consequence:** no positive-proportion sample of remaining labels can have its whole nonprivate support contained in a finite source set of cardinality o(G(X)) (which may depend on X). Proof by exact lifted index entropy: set D_b=ord_(p^b)(A), E_b=ord_(p^b)(C). A tame Q=1 source has D_1|E_1. At actual contact, r>u and p!=r imply r is coprime to D_1 (otherwise C^u retains >= its r-primary order and A^r does not), hence to every D_b. Then A^r=C^u at depth b forces D_b=ord_(p^b)(C^u) and

    h_b=E_b/D_b=gcd(E_b,u) divides u.

The intrinsic D_b,E_b,h_b are independent of the label. For each compatible color there is at most one phase class of r modulo D_b, reduced if it occurs for r>X>=D_b. At retained D_b<=sqrt X, BT bounds labels with that depth by O((X/h_b)X/(phi(D_b)log X)). Relative probability on a positive-proportion sample is O(1/(h_b phi(D_b)))<=O(1/phi(E_b)), independent of the full power-menu length. For each of the J=o(G(X)) sources, discard all labels with occurrence at the first depth b where D_b>sqrt X. The discarded class at each color contains O(1+sqrt X) integers and includes all later depths. Total discarded labels O(J X^(3/2))=o(X^2/log X).

Write s=min(v_p(A^(p-1)-1),v_p(C^(p-1)-1)); the baseline through depth s is one tame bit. If s_A<s_C, larger depths impossible since D_b does not divide E_b. Otherwise any excess depth s+j has E_b=E_1 p^j. The retained per-source binary entropy sum is O(log(2E_1)/phi(E_1)), using the geometric series over excess depth and phi(E_1 p^j)=phi(E_1)phi(p^j). Constants depend on sample fraction and C only. The rank-two collision inventory of distinct Q=1 supporting primes with E_1<=L is O_C(L^(3/2)/log(2L)); also log p=O_C(sqrt E_1). These are the elementary two-generator collision bounds from the prior uniform entropy note (use monomial boxes in 2,C and the size of their common cyclic group).

For T=kappa(log X)^2/(logloglog X)^2, total entropy of all sources with E_1<=T is O_C(sqrt T loglog(3T)), less than (log X)/12 for sufficiently small fixed kappa depending on the sample fraction. Each source E_1>T contributes at most O(log(2T)loglog(3T)/T), by the standard lower totient bound. The J=o(G(X)) high sources thus contribute o(log X). Subadditivity contradicts entropy >=(log X)/3-O(1). No estimate of the absolute powers in M or product occurrence by log height is required. This extends the earlier uniform entropy argument to all colors 1<=u<=X.

## 2. Prime primitive lattice bound

Fix a tame reciprocal prime p, E=ord_p(C), and choose t with A=C^t mod p. Any contact label lies in the integer lattice

    L={(r,u): t r-u=0 mod E}, det L=E.

All original labels are primitive integer pairs, since r is prime and u<=X<r. For the centered box B=[-2X,2X] x [-X,X], a lattice with rank-one intersection has at most 2 primitive vectors there, and at most 1 positive label; the same bound applies if the intersection has rank zero.

If B contains two independent lattice vectors, normalize by scaling both coordinates by X. The scaled lattice has determinant Delta=E/X^2. A shortest nonzero Euclidean vector v (length lambda) satisfies lambda << sqrt Delta by the planar Minkowski bound. It is primitive in the lattice, so the parallel lattice lines are spaced Delta/lambda. Since an independent lattice vector lies in the normalized box of fixed diameter, Delta/lambda is bounded above by an absolute constant. Also lambda is bounded by this box diameter. The number of parallel lines intersecting the box is O(lambda/Delta); each has O(1/lambda) lattice points. Consequently there are O(X^2/E) points before imposing prime r. This argument remains valid for any shape of the shortest vector.

When the unscaled first coordinate v_r is nonzero and lambda<1/4, q=abs(v_r)<=X lambda<X/4. On each intersecting line the first coordinates lie in an AP of step q, with an interval of at most O(1/lambda) progression positions. A nonreduced class has no prime r>X>q. Brun-Titchmarsh on a containing real interval of length O(q/lambda) gives

    O((1/lambda) (q/phi(q))/log(2+1/lambda))

prime positions; use a sufficiently large absolute constant for the containing interval length so the interval is longer than q. Count at most O(1/lambda) trivially as well. Since q<X and q/phi(q) << loglog(10X), summing over the lines and using lambda << sqrt Delta gives

    # prime labels << (X^2/E) min(1, loglog(10X)/log(2+X^2/E)).     (2)

If lambda>=1/4, the Minkowski bound implies E/X^2 >>1, so the unfiltered count gives (2) directly (the min is 1 up to constants). If v_r=0, the shortest vertical primitive lattice vector is (0,E) unscaled. Then E/X=lambda<<1, all r have at most O(1+X/E)=O(X/E) compatible colors since E=O(X), and there are O(X/log X) prime rows. Their product is at most O(X^2/(E log X)), which also gives (2) since log(2+X^2/E)<=O(log X). Thus (2) holds in the rank-two case without an assumption on t, E or the residual subgroup index. This proof uses BT and the elementary planar lattice spacing; no equidistribution of lattice points in primes is assumed.

## 3. Contradiction at the critical W_rec envelope

Suppose for a fixed eta>1 that W_rec(Y)<< (log Y)^2/(loglog Y)^eta for all sufficiently large Y. The elementary log p << sqrt E collision bound implies the intrinsic rank inventory

    N_W(L)= #{p in W_rec : E_p<=L} << L/(log(2L))^eta.

Indeed all counted p are <=exp(C0 sqrt L), so apply the assumed envelope at that height. Consequently sum over p in W_rec of 1/phi(E_p) converges: sum over dyadic E in [2^j,2^(j+1)) is O(log(j+2)/(j+1)^eta), summable for eta>1.

Choose fixed beta in (0,1), and any fixed D0. For D0<E<=X^beta the tame color-index and BT count in section 1 (with BT available uniformly up to X^beta and constant depending on beta) bounds the relative incidence by O_beta(sum_{E>D0}1/phi(E)). This convergent tail can be made arbitrarily small. For X^beta<E<=2X^2, separate rank-one boxes from rank-two boxes. Rank-one sources hit at most one label each, so their total relative incidence is

    O(N_W(2X^2)/(X^2/log X))=O((log X)^(1-eta))=o(1).

For rank-two boxes, use (2) and the rank inventory. In each dyadic band E in [L,2L), relative incidence is at most

    O_beta((log X)^(1-eta) min(1,loglog(10X)/log(2+X^2/L))).

Across all bands L between X^beta/2 and 2X^2, the sum of the minimum factors is O((loglog X)^2): writing j=max(0,floor log_2(X^2/L)), these factors are O(min(1,loglog X/(1+j))), with j ranging up to O(log X), so harmonic summation gives the claim. Total relative incidence is O_beta((log X)^(1-eta)(loglog X)^2)=o(1).

It follows that for any theta>0, after fixing D0 sufficiently large, all but an asymptotic fraction at most theta/4 of labels have no W_rec source with D0<E<=2X^2. Now if a fraction theta of labels along infinitely many X has no W_rec source with E>2X^2, at least theta/2 of all labels after these removals have their W_rec sources confined to the fixed finite bank E<=D0. Every other nonprivate source belongs to K: if C is ordinary then its reciprocal tame contact lifts to a square; if both A and C are native then their tame contact is already a square. Thus the union of all sources on this sample is of size at most

    N_W(D0)+K(2^(2X)+C^X)=o(G(X)),

as log(2^(2X)+C^X)=O_C(X), with fixed finite first term. This contradicts section 1 sparse-bank entropy. Therefore under the supposed envelope density-one of actual full-menu labels have a genuine W_rec source with E>2X^2.

For such a high-order source, any two contacts imply E divides u r'-u' r. The determinant lies strictly between -2X^2 and 2X^2; hence must be zero. Both pairs are primitive positive, so equal. Therefore selected high-order W_rec sources are distinct across all labels. Each is an actual factor <=2^(2X)+C^X. Thus

    W_rec(2^(2X)+C^X) >>_C X^2/log X,

contradicting the assumed O(X^2/(log X)^eta) for eta>1. This proves (1).

## 4. Scope

The fixed reciprocal bank grows almost quadratically in logarithmic height unless its repeated-contact bank already has substantial cubic-iterated-log growth. The mechanism uses actual contacts of the power shifts C^u, including u up to X, not hypothetical moving integer targets. All W_rec factors are exactly simple in the retained actual rows, as a square relation would force r Q_p(2)=u Q_p(C)=0 mod p, impossible with p!=r. The growth result does not say that any fixed original shift has infinitely many squarefree values or that its private square owners are excluded. In particular it cannot be substituted for the narrower bilateral W bank with E=D; that narrower bank remains the subject of the previous fixed +3 results. The growing-shift labels are unconditional arithmetic data used to constrain one fixed reciprocal family, not an assumed uniform eventual property P threshold.
