# Unrestricted rough ranks and cyclotomic height for cross-color actual owners

This is a local group/height extension of the [consecutive-power disjoint-palette construction](dyadic-consecutive-power-palettes-local-private-owner-cover.md). No hypothesis on the distribution of Wieferich primes is used. All shifts are fixed before the prime-row parameter X tends to infinity.

## 1. Arbitrary finite roughness of shared ranks

Fix odd B>1, R>=2, a finite prime cutoff U>=3, and put Q=product_(ell<=U prime) ell. Take distinct fixed offsets b_s=Q^s, s=1,...,R, and M=Q^R. Fix U0>M+R. As in the disjoint-palette theorem set K0=product_(3<=q<=U0 prime) q(q-1). Choose pairwise disjoint finite test sets of primes greater than U0 with arbitrarily large reciprocal sums for each color. Solve
    a=0 mod Q^(R+1),
    a=-b_s mod every prescribed test prime of color s,
by CRT and take a>=M. Put u_s=a+b_s, k_s=K0 u_s, c_s=B^(k_s). Define T_s as the complete set of prime divisors of u_s exceeding U0. These contain their test sets and are disjoint because a prime common to two u_s divides the nonzero b_s-b_t of absolute value <M<U0. Thus the disjoint-palette theorem applies with these exponents (all prime factors of k_s in S0∪T_s and k_s divisible by K0 and every test). Set the predetermined ordinary-prime clearance height C0=3+2M and rank ceiling C=6+4M. Its quantitative test threshold can be achieved by taking reciprocal sums sufficiently large, and growing-index truncation is chosen only after the now fixed exponents. The requirement a=0 modulo Q^(R+1) does not conflict with any tests, and yields
    v_ell(u_s)=s  for EVERY prime ell<=U.

Consider any actual prime p common to distinct colors s,t, on any rows r,r' that are sufficiently large primes (in particular larger than U). Set d=ord_p(2). Necessarily p∤2B. For odd ell<=U, let alpha=v_ell(d), beta=v_ell(ord_p(B^(K0))). The actual signed contact modulo p, 2^r=-B^(K0 u_s), has ell-primary order ell^alpha on the left because r is a prime >U. The same order on the right is ell^max(beta-s,0), as the sign contributes no odd-primary part. Likewise alpha=max(beta-t,0). Since s≠t, equality forces alpha=0. Hence no odd prime <=U divides d.

At ell=2, r,r' odd. For alpha=v_2(d), beta=v_2(ord_p(B^(K0))), the 2-primary component of B^(K0 u_s) has exact order 2^max(beta-s,0). Multiplying it by -1 gives exact order 2 when max(beta-s,0)=0, trivial order when max(beta-s,0)=1, and preserves order for max(beta-s,0)>=2. Thus alpha=0 requires beta=s+1=t+1, impossible; alpha>=2 requires beta=s+alpha=t+alpha, impossible. Consequently alpha=1, and beta<=min(s,t). We have unconditionally
    d=2d0, with every prime factor of d0 exceeding U.
The assertion is for actual first-power contacts, hence also genuine square owners, with unrestricted index and all ranks. In particular for i=(p-1)/d, every small odd-primary part of p-1 lies entirely in i, and the 2-primary part has v_2(p-1)=1+v_2(i). This cannot hold with v_2(i)=1: it would make p≡5 mod8 while 2 is a quadratic residue. If i is odd then p≡3 mod8 (2 has full 2-primary order); if 4|i then p≡1 mod8.

## 2. Local bank and joint-rank bound independent of the huge CRT center

Partition the common palette bank into fixed windows of length X/a, one retaining density at least 1-epsilon relative to prime rows. This is exactly the companion proof (a is fixed). For two distinct labels (r,s),(r',t) in the selected window sharing p², the joint lattice of 2²,B^(-2K0) modulo p² has determinant index D dividing the nonzero
    Delta=r u_t-r' u_s.
Nonzero follows from primitivity of the positive vectors (r,u_s) and (r',u_t), since the prime rows eventually exceed a+M. As in the companion, |Delta|<=(2+2M)X. Ordinary p would divide D and hence p<=C0X, contrary to simultaneous clearance. Thus p is base-two Wieferich. For cross-color sharing, p>U0, p∤K0, and p cannot divide both u_s and u_t (their difference <M), so Fermat quotients of the two contacts force p also base-B Wieferich. Reduction on the group is injective, hence D is its tame order. The prior rank ceiling d< C X and palette constraints apply.

A stronger exact relationship holds between the joint order D and d. In the cyclic quotient G/<2²>, the class of B^(2K0) has order J=D/ord_p(2²)=D/(d/2) for the cross-color rough-rank case of Section 1. Both u_s,u_t annihilate this class; hence J divides gcd(u_s,u_t), and that gcd divides b_t-b_s. In the original consecutive-offset construction (b_s=s), J<=R-1; for adjacent colors J=1. The proof is equally valid in the tame group for any first-power pair. For the original consecutive offsets, without assuming v_2(d)=1, replace d/2 by d/gcd(d,2). Also, any prime ell dividing one u_s but not u_t and distinct from r,r' is absent from D, since Delta mod ell is nonzero; in particular EVERY high-prime palette test factor of either color is absent.

For the Q^s offsets, for every ell<=U the terms of Delta have different ell-valuations s and t, since the rows are prime >U. Therefore v_ell(Delta)=min(s,t) exactly. As d/2 is U-rough and divides D|Delta,
    d<=2|Delta|/Q^min(s,t).
This adds a pairwise rank reduction to the exact roughness; neither constant depends on a.

## 3. Cyclotomic height from actual pair sharing, for any fixed offsets

This part works with either consecutive offsets b_s=s or the preceding Q^s offsets. For actual labels with rows r'≥r, put delta=r'-r and E=K0|b_t-b_s|. If s≠t, division of the two sign relations modulo p² gives either
    p² | 2^delta - B^E  or  p² | 2^delta B^E - 1,
according to whether b_t>b_s or b_t<b_s. Both are nonzero integers (for delta=0 use B^E-1), because B is odd >1 and delta>=0. In particular the huge common a cancels completely.

For delta>0 let g=gcd(delta,E), so g>=2 because prime rows are odd and K0 even. All prime divisors of g belong to the fixed prime support of E, contained in S0 for these constructions since |b_t-b_s|<U0. For a square owner in the screened bank p>U0, so p∤g2B. In the difference case set A=2^(delta/g), C'=B^(E/g). Factor A^g-C'^g into homogeneous cyclotomic factors Phi_e(A,C'), e|g. In the product case set A=2^(delta/g) B^(E/g), C'=1, and do the same. A,C' are p-units. Since T^g-1 is separable modulo p (p∤g), its distinct cyclotomic factors for e|g have disjoint roots in F_p, so divisibility at p is in exactly one factor. Thus p² divides a single factor. The elementary root-of-unity bound |Phi_e(A,C')|<=(|A|+|C'|)^phi(e), and phi(e)<=phi(g) for e|g, imply
    log p <= [phi(g)/(2g)] delta log 2 + O_(B,K0,M)(1).
The implied constant is independent of delta and a: g divides the fixed E, and the B contribution to log(|A|+|C'|) times phi(g) is bounded by E log B plus O(g). As g even, phi(g)/g<=1/2, giving in particular
    log p <= (delta log2)/4 + O_(B,K0,M)(1).
The same bound for delta=0 follows from p dividing the fixed B^E-1. A same-color shared owner instead has d dividing nonzero delta by ordinary sign congruence, so d<=delta. (The square height bound for same-color sharing is not needed.)

As a consequence every pair of DIFFERENT-COLOR labels sharing a prime-square owner p needs row separation at least
    delta >= (4/log2) log p - O_(B,K0,M)(1).
For a fixed parameter L|K0 with the two rows congruent modulo L, g is divisible by L for cross colors, and phi(g)/g<=phi(L)/L. Hence the coefficient 4 can be replaced by 2L/phi(L) in that pairwise separation inequality. These bounds apply even to unrestricted native common-W owners.

## 4. Small logarithmic windows: complete high-rank privacy outside all index menus

Take fixed 0<gamma<=1, 0<h<4gamma/log2. Subdivide the selected X/a-window into integer intervals of length floor(h log X) (endpoint pieces may be included). Pigeonhole, as in the local bank proof, gives an interval with at least (1-epsilon+o(1))h retained prime rows. For sufficiently large X, EVERY actual square owner in this interval with d>=X^gamma is private among the complete Cartesian row/color label bank, with no index restriction or unknown-W exception. Indeed same-color sharing requires d<=h log X, impossible; cross-color sharing requires p<=const X^(h log2/4), contradicting p>d>=X^gamma. The result applies to every such interval, not only the one found by averaging.

In the macroscopic case d>=theta X for fixed theta>0, take gamma=1 in the window size bound: the strict exponent margin still gives privacy. By choosing h between 5 and 4/log2=5.77078... and epsilon sufficiently small, integer rounding of the lower occupancy bound guarantees at least SIX rows in such a window for all sufficiently large X. In particular all macroscopic rank actual square owners of these at least 6R labels are mutually private, irrespective of index. More generally if gamma>log2/4 then a choice h>1 and sufficiently small epsilon ensures at least two rows with all d>=X^gamma owners private. The threshold 4 arises from guaranteed parity of prime-row differences and the disjoint cyclotomic factors, not a probabilistic argument.

## Scope

This supplies exact roughness and height/separation constraints on shared owners without any effective joint-index bound, along with small blocks where every high-rank owner is private. It is not a universal bound on high-index isolated-owner abundance: property P says each label has a square owner, but does not force any label to have one in the high-rank range. Low ranks and isolated native owners remain, and no fixed-shift squarefree-infinitude result is proved.