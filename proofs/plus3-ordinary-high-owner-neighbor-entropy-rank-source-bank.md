# Entropy amplification of the actual +3 neighboring rational wild-source bank

31 December 2026. Strengthens the 11:16:15 same-shift neighboring theorem, and replaces its Yu input by elementary valuation-class entropy. It concerns genuine prime factors of actual neighboring 2^m+3 rows, not projection primes. No assertion of further repeated factors or original singleton exclusion.

Let n→∞, and p>n an actual ordinary square owner p²|N_n=2^n+3. Set Q_p(x) the Fermat quotient mod p for local units. Let R be the good prime offsets r∈[epsilon n,n−1], epsilon fixed 0<epsilon<1−log2, for which both N_(n±r) are coprime to original N_n. As in the preceding elementary proof, |R|≥(1−epsilon−log2−o(1))n/log n, and
    Q_p(N_(n+r))−Q_p(N_(n−r))=r Q_p(2) modp
is pairwise distinct on R. Only use source primes l with Q_p(l)≠0 in these genuine rows. Put
    d_l=ord_l(2),  T=log n, U=loglog n, V=logloglog n.
There exists an absolute small constant c0>0 (depending at most on epsilon in the good-offset proportion) such that at least
    ≫ T³/(U V³)
distinct fresh source primes l occur in these actual neighboring rows with
    d_l > D0 = c0 T²/V².
In particular l>D0, and all satisfy Q_p(l)≠0, i.e. full p-primary rational unit order modulo p². No squarefree cofactor hypothesis on original N needed. The count and order cutoff are uniform in every genuine ordinary p>n. None of these new l is asserted to be Wieferich or ordinary to base2 itself, and the high original singletons remain possible.

## 1. Entropy setup

Use natural-log Shannon entropy and choose r uniformly from finite R, size M~Theta(n/log n). For each source l define V_l^±(r)=v_l(N_(n±r)), and E_l=V_l^+−V_l^−. All these are bounded nonnegative valuations or signed differences respectively, involving only finitely many actual prime factors of the finite row menu. The source vector (E_l)_l determines the left side of the injective Fermat quotient difference, so its entropy is exactly log M=(1−o(1))log n. By entropy subadditivity and E_l a function of the two valuations,
    log M ≤ sum_l H(E_l) ≤ sum_l ( H(V_l^+) + H(V_l^−) ).    (1)
For a single sign the following uniform bound holds:
    H(V_l^±) ≪ Psi(d_l) + b_n log n,
       Psi(d)=log(2 phi(d))/phi(d),  b_n=log(2n)/sqrt n,     (2)
with stronger H(V_l^±)≪b_n log n if d_l>sqrt n. All constants depend only on the fixed good-offset lower proportion, not on l or p. This substantially improves the maximum-value tuple count in the previous note.

## 2. Exact valuation baseline and residues

Fix a source l≥5, and let a mod d_l be its actual tame contact exponent; d_l>1. Choose representative a≥1. Let s=v_l(2^(d_l)−1)≥1, u=v_l(2^a+3)≥1. On any tame contact class m=a+d_l k with arbitrary integer k producing m positive, difference 2^m−2^a has depth≥s, because LTE for the unit 2^d_l (negative k also works). If u<s, every valuation in this class equals u; if u≥s, every valuation is at least s and at each deeper level s+j (j≥1) the true hit class, when nonempty, is a single residue modulo d_l l^j by the exact lifted multiplicative order. Define baseline b=min(u,s), hit indicator I=1_{V>0}, and extra variable E=V−b I≥0. When u<s, E≡0. Otherwise E≥j is at most one class of r modulo d_l l^j for each sign, since m=n±r. No assertion that deeper classes are always populated is required.

The random variable r is a prime integer in an interval of length n. A reduced residue class of modulus t≤sqrt n contains at most O(n/(phi(t)log n)) such primes by Brun–Titchmarsh; a nonreduced class contains at most one prime (if it contains any, that prime equals its gcd with modulus). These counts may be divided by M≫n/log n to give probability O(1/phi(t)), since the exceptional one-prime probability is smaller than this for t≤sqrt n. For t>sqrt n, the integer progression count gives probability≤O((sqrt n+1)/M)=O(b_n). This holds after restricting to the actual good subset R.

If d_l>sqrt n, contact probability≤O(b_n); V takes values between 0 and O(n) (trivial log row size divided by log l), so H(V)≤h(O(b_n))+O(b_n)log(O(n))=O(b_n log n), where h is binary entropy. This proves the stronger high-order case.

If d_l≤sqrt n, choose largest J≥0 with d_l l^J≤sqrt n. Let x=1/phi(d_l). Then P(I=1)≤Cx, and for 1≤j≤J, P(E≥j)≤C' x/l^j because gcd(d_l,l)=1 and phi(l^j)=l^(j−1)(l−1)≥(4/5)l^j. Also P(E≥J+1)≤C b_n by the high modulus integer count. The same inequalities are trivial in E≡0 case.

## 3. Entropy proof of (2)

The baseline b is deterministic, so V is determined by (I,E). For d_l small with Cx not small, H(I)≤log2; otherwise H(I)≤O(x log(2/x)). In either case H(I)≪log(2phi(d_l))/phi(d_l)=Psi(d_l), adjusting absolute constants for bounded phi.

Truncate E to E0=min(E,J+1). It is determined by its J+1 binary indicators 1_{E≥j}. Their entropy sum bounds H(E0). For j≤J, use the geometric probability upper bound C' x/l^j (truncate at 1). The sum of their binary entropies is O(x log(2/x)): if x sufficiently small that all C'x/l^j≤1/2, use h(z)≤z log(e/z) and geometric series sum_{j≥1}l^−j and sum j l^−j log l, uniformly l≥5; if x≥fixed threshold only finitely many initial j can exceed1/2 and contribute O(1), and the geometric tail O(1), absorbed uniformly by x log(2/x) for that range. The last indicator has entropy O(b_n log n). The tail E−E0 is nonzero with probability≤O(b_n) and takes at most O(n) values, again entropy O(b_n log n). Hence H(E)≤H(E0)+H(E−E0)≪Psi(d_l)+b_n log n. Combining proves (2). This argument requires no bound on s, no ordinary assumption at l, and no linear form valuation input. An actual common-Wieferich contact may have an enormous fixed baseline, but that baseline adds no entropy beyond the hit indicator.

## 4. Rank entropy budget and enlarged source count

For supporting l with d_l≤Y, elementary rank-two collision product gives
    sum_{d_l≤Y} log l ≪ Y^(3/2).
Indeed the two multiplicatively independent rational bases 2,−3 reduce into group of order d_l≤Y. Take exponent box of side ceil sqrtY, collide two monomials, and multiply all nonzero fixed-base relation numerators of height exp(O(sqrtY)); O(Y) such markers. In a dyadic d-band [D,2D], each l≥d+1 contributes log l≥log D; hence #l≪D^(3/2)/log(2D). Also phi(d)≫d/loglog(3d) gives Psi(d)≪log(2d)loglog(3d)/d. Summing (2) over d_l≤D0 with D0 as in statement yields
    sum_{l source,d_l≤D0}(H(V_l^+)+H(V_l^−))
       ≪ sqrt(D0) loglog(3D0) + D0^(3/2) b_n log n.
The first is O(sqrt(c0) T), since loglog D0~V, the second o(1) (D0 polylogarithmic, b_n decays). Choose sufficiently small fixed c0 so total ≤(1/2+o(1)) log n. Thus by (1) the source primes with d_l>D0 must supply ≥(1/2−o(1))log n entropy.

For each such l with d_l≤sqrt n, from (2) and the monotone bound log(2d)loglog(3d)/d for sufficiently large d,
    H(V_l^+)+H(V_l^−)
       ≪ log(2D0)loglog(3D0)/D0 + b_n log n
       ≪ U V³/T².
For d_l>sqrt n, the stronger case of (2) is smaller than this. Divide required entropy by this universal per-source bound to get ≥const T³/(U V³) distinct l with d_l>D0. All are actual neighboring fixed +3 prime factors and Q_p(l)≠0 by the chosen coordinates; l∤N_n because good offset rows are coprime to N_n.

This closes the proof. It is a direct necessary structural theorem around every high ordinary square owner, with large actual fresh reciprocal wild orders and a polylogarithmic tame rank floor. It does not make any of the freshly extracted l repeated or provide a contradiction to the existence of original owner p.
