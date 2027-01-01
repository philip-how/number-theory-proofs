# Second actual CM curve of discriminant −8 for Fermat square owners

1 January 2027. In every dyadic color with n divisible by 8 there is a second rational elliptic point attached to the SAME shifted integer 2^n+1 and its square kernel, with CM by Q(√−2) instead of Q(i). This yields all-parity actual class/ray restrictions in a genuinely different CM field, a positive root sign, and a smaller preceding opposite-bank cohort. In conjunction with the original CM field this supplies independent simultaneous class constraints (separate proof). It is not an exclusion of arbitrary owners.

## 1. Explicit curve and point, with elementary CM verification

Write n divisible by 8, u=2^{n/4} (an integer square), and

    u⁴+1 = 2^n+1 = T z²,       T odd positive squarefree.

Define the rational elliptic curve and point

    E'_T : y²=x³−4T x²+2T² x,
    P' = ( T (u+1)²/u,  T² z (u+1)/u^{3/2} ).

This is an exact rational point. Indeed with X=u+u^{-1} one has x=T(X+2), the other quadratic factor x²−4Tx+2T²=T²(X²−2)=T²(u⁴+1)/u², and the product equals the square of the displayed y. Equivalently this is the quotient of the rational genus-two point on v²=T(w⁵+w) at (w,v)=(u,Tz√u) by (w,v)→(w^{-1},v/w³), with quotient coordinates X=w+w^{-1}, Y=v(w+1)/w², Y²=T(X+2)(X²−2). The explicit rational point formula is all that is needed.

The base E'_1 has discriminant 2^9 and j=8000. Its CM can be seen without a tabulated j-value: the rational degree-two isogeny with kernel {O,(0,0)} has target y²=x³+8x²+8x. Over K_2=Q(√−2), scaling x by (√−2)² and y by (√−2)³ identifies E'_1 with that target. Compose the normalized 2-isogeny with inverse scaling. The resulting endomorphism has differential √−2, so its square is [−2] by injectivity of the differential map on endomorphisms in characteristic zero. Thus the endomorphism ring contains O_2=Z[√−2], the maximal quadratic integer ring, and this is the full CM order. The twist E'_T inherits these endomorphisms over K_2. The ring O_2 is norm-Euclidean by rounding both coefficients of a+ b√−2 (maximum squared norm 3/4), so every split prime is principal.

Suppose p is an actual native repeated prime, ord_p(2)=2n, h=v_p(2^n+1)≥2. Since n divisible by8, p≡1 mod16, and hence p splits in BOTH K_2 and K_1=Q(i). Choose one prime factor λ of p in O_2. Put b=floor(h/2). In the exact same sense as the original J1728 owner proof, the point P' is non-p-divisible under p²>C n for an absolute constant C; this holds for every sufficiently late native owner. Details follow.

## 2. Exact local depth and global full division

The good quadratic untwist sends P' to E'_1 with

    x0=(u+1)²/u = X+2,
    y0=√T z (u+1)/u^{3/2}.

At p, u⁴≡−1 and u is a unit, as is u+1. In particular v_p(y0)=h/2 (integer b if h even, half-integer b+1/2 if odd). The reduction modulo p of x0 is one of the two nonzero roots of x²−4x+2, since X²−2=(u⁴+1)/u². These roots are distinct and nonzero at odd p, and the actual one lifts by Hensel to an order-two point already rational over Q_p. After translating by this local 2-torsion point, P'_0 is formal on the GOOD E'_1, of exact parameter depth h/2. Indeed y is a local parameter at the simple 2-torsion root; translation to O is an integral formal isomorphism with unit cotangent derivative, so preserves that valuation. Twisting back gives a local 2-torsion translate of actual P', with the following formal interpretation.

If h=2b even, T is a p-unit and E'_T has good reduction at p. Subtract its corresponding local 2-torsion, obtaining a good formal point of depth b. If h=2b+1 odd, the untwist over H=K_{2,λ}(√T) is ramified quadratic; the good translated point is anti-invariant under its sign involution (the 2-torsion translate is fixed and equals its negative). The good formal log has full maximal-ideal domain there (v≥1/2>1/(p−1)), and its anti-invariant scalars are √T O_{K_{2,λ}}. Thus b formal λ-divisions of the good translated point descend uniquely under the quadratic sign, leaving exact residual depth 1/2 on the untwist. Multiplication by any λ^e is invertible on the local rational 2-torsion group (its degree is odd), so the original translate causes NO change to the local Kummer field at any level.

The point is non-torsion because the indicated nonzero translated formal point lies in the injective formal log domain (good p unramified in even case, H ramified of degree 2 in odd case). On the fixed E'_1 its untwisted point is of degree ≤2, has x0 rational of logarithmic height O(n), and hence canonical height O(n). Northcott gives a uniform positive lower bound for non-torsion canonical heights of degree≤2 on this one fixed curve. Thus p²>Cn precludes P' from being p-divisible over Q, and also over K_2 by quadratic trace and Bézout.

The CM λ-adic arguments of the earlier all-parity owner's full translation theorem apply literally to this order: at the selected split connected completion the good formal group is height-one Lubin–Tate, with full torsion inertia on (O_2/λ^e)^×. Opposite good CM line is unramified; odd h twists both lines by the ramified quadratic. On connected tame scalar group the twist map a→a^{1+(p−1)/2} is an automorphism (p≡1 mod4), unchanged on principal units, so full connected inertia holds at both parities. Therefore

    L'_{e}=K_2(E'_T[λ^e]),     Galois group (O_2/λ^e)^×,

has unique connected prime fully totally ramified. For global p-Kummer, good local inertia on the two CM lines has shape diag(a,1); in the odd twist squaring gives diag(a²,1), and conjugation gives diag(1,a²). Choose a²≠1 modp, so product supplies a central scalar minus one invertible. Sah guarantees that the global p-indivisible point remains so over the full torsion tower. Nonzero modp translation image is Galois-stable, and the unequal diagonal inertia plus rational-point conjugation swapping the two lines forces the full image. Closed Nakayama and projection to λ^e give exact connected global degree p^e over L'_e, with actual translations O_2/λ^e. Denote this field M'_e=L'_e(λ^{-e}P').

The earlier local formal λ-division proofs (good unramified base in even h, ramified quadratic untwist in odd h) only used height-one CM, local depth, and local 2-torsion invariant under odd-degree division. All are verified above. Thus at the connected L'_e place the exact relative decomposition=inertia subgroup of M'_e/L'_e is E'_T[λ^m], where

    m=max(0,e−b+1) if h=2b,
    m=max(0,e−b) if h=2b+1.

For clarity, the shorter residual depth-one (even) or depth-one-half (odd) point is not λ-divisible locally before its residual division; the torsion scalar subgroup (index at most two after ramified untwist) has a nontrivial tame scalar, so local Sah and Nakayama give full shorter translations. Normal inertia projects onto torsion inertia, and commutator with an inertia tame scalar minus one unit exhausts all translations. In the odd twist the good/twisted torsion comparison after adjoining H is unramified over L'_e (kernels on inertia equal), so exact p-degree and inertia descend. At the opposite split p-place λ^e is unit derivative on the good formal group; translate local 2-torsion and invert there, and in the odd case descend by the quadratic sign as above. Thus all opposite split p-places split completely even in the bad twist case. Away from p, finite CM potential-good inertia is faithful under mod-λ reduction and determinant controls the other line, so E'_T has good reduction over L'_1 and L'_e; prime-to-residue-characteristic division is unramified there.

In particular, at e≤t=floor((h−1)/2), the full M'_e/L'_e is everywhere unramified, with all p-places split, and exact cyclic degree p^e. At h=2,e=1 local positive break1 conductor2 from the earlier good depth-one formula. At odd h, the exact local ray conductor for every nonzero local Kummer class at level1 is (p+3)/2, as the earlier ramified-twist parameter proof (uniformizer t(S)/t(R)^2 at residual depth1/2) was entirely height-one CM and carries over. For actual odd h≥3 the actual point itself is already unramified at level1.

## 3. Actual S-bank that splits in this second field

Use the actual bank S' consisting of all L'_e places over

    2(2^n+1)(u+1) = 2(2^n+1)(2^{n/4}+1),

omitting selected connected p where ramification is intended, and including opposite p. Then EVERY such place away from p splits in M'_e/L'_e at every e, as follows.

At odd q|2^n+1, u is a unit and q∤u+1. The untwisted x0 reduces to a simple nonzero 2-torsion root, which lifts by Hensel in the local base. If q∤T the actual good point is directly handled by translating local rational 2-torsion. If q|T, the good quadratic untwist after L'_e is unramified since finite twist inertia was killed by adjoining mod-λ torsion. The translated good point is formal there; the unique formal λ^e inverse at q≠p, together with the inverse of the 2-torsion translate, descends under the quadratic sign. Thus a local preimage already lies in L'_e; all others differ by rational torsion.

At odd q|u+1 one has u⁴+1≡2, q∤Tz, and the actual point reduces to (0,0), again a rational 2-torsion point. Its good formal translate has unique λ^e inverse and the 2-torsion lift is unobstructed. Such q lie in the true opposite row 2^n−1 since u+1|u⁴−1=2^n−1; they constitute the SPECIFIC earlier plus color n/4, not an artificial auxiliary set.

At2, T≡1 mod8 so is a 2-adic square. The point's untwisted x0 and y0 valuations are −n/4 and −3n/8, respectively, and it tends to the identity on the fixed E'_1 as n grows. Over one fixed finite local extension of K_2 where E'_1 has good reduction, it therefore belongs to the formal subgroup for all sufficiently large n. Since E'_T already acquires good reduction over L'_1, this reduction-to-identity property descends from the common good-model extension to L'_e (good minimal models are isomorphic over their valuation rings). The formal λ^e inverse has unit derivative at2, so exists directly there. This verifies splitting without requiring an explicit CM endomorphism on the original bad integral model.

Consequently for h≥3 and e≤t=floor((h−1)/2), M'_e/L'_e gives an everywhere-unramified Artin quotient of the actual S'-class group, including BOTH p-places, of exact order p^e. This second bank is contained in the earlier J1728 full actual rank bank, so it may be used as a common bank when combining the two CM families.

## 4. Positive root sign and exact faithful ray Selmer

The fixed E'_1 has good reduction away from 2 (discriminant 2^9). Its root sign is +1 by an elementary 2-isogeny Selmer calculation, as follows. The two rational curves E'_1:y²=x³−4x²+2x and its two-isogenous target y²=x³+8x²+8x have rational 2-torsion {O,(0,0)}, and both associated 2-isogeny Selmer groups have exactly the two classes 1,2. Here the standard isogeny descent parameter is the x squareclass, supported on primes dividing the last coefficient b of x³+a x²+b x (local x valuations are even whenever an odd prime does not divide b). The only possible classes are ±1,±2. For E'_1 negative x is impossible over R since x²−4x+2 positive when x<0. For the target curve, a local x-class −1 at2 would give coprime 2-adic integers m,e and an integral N with

    N²=−m⁴+8m²e²−8e⁴.

If m odd this is 7 modulo8; if m even then e odd and it is 8 modulo16. Both impossible. Class −2 then also impossible because the local class of the rational 2-torsion is 2 and the Kummer image is a group. Classes 1 and 2 are realized by actual points in each curve. The standard exact 2-isogeny Selmer sequence gives Sel_2(E'_1) of size at most 2: the first kernel E'_target[dual φ](Q)/φ(E'_1[2](Q)) already has order two, the entire first isogeny Selmer group, and the other is size two. Since rational 2-torsion exists the size is exactly2. Thus rank0 and Sha[2]=0, hence 2∞-Selmer corank0. The named all-p rational parity theorem of Dokchitser–Dokchitser (Thm1.4/4.19 Ann.Math.172, 2010) gives root sign +1.

The positive odd squarefree T of the actual row satisfies T≡1 mod8. The standard coprime quadratic twist root formula W(E'_T)=W(E'_1)χ_T(−N_E'_1) now gives +1 as N_E'_1 a power of2, χ_T(−1)=χ_T(2)=1. See Radziwill–Soundararajan, *Moments and distribution of central L-values of quadratic twists of elliptic curves*, primary PDF https://www.math.mcgill.ca/radziwill/QuadraticTwists.pdf (p.2), or the standard coprime twist formula; the coprimality hypotheses hold here. No analytic rank assumption is being made.

The earlier direct CM ray-Selmer proof for split p transfers as follows. The connected local λ-Kummer dimension is one, with exact conductor c=2 if T p-unit (even h), or c=(p+3)/2 if ramified T (odd h): in the even good case geometric connected kernel trivial and reduction bijective, entire quotient comes from formal log; in the odd case decompose every point after ramified untwist into a lifted local 2-torsion reduction and anti-invariant formal point, whose log quotient is √T O/λ√T O. For odd h the first χ unit grade of the actual tame torsion field is d=(p+1)/2, because its good uniformizer character is actual χ^d, and d²≡1 mod p−1. Thus this one Kummer line exhausts the local equivariant ray space through conductor c; even good case its grade is1. Opposite place condition is ordinary unramified Kummer in the good case (zero for growing p by Hasse and even group order), or zero in odd twist by unit derivative and anti-invariant formal log. Away p the same faithful finite CM inertia/cohomological descent yields unramified Kummer equality. This identifies exactly

    Hom_G(Cl_{P^c}(L'_1),E'_T[λ]) = Sel_λ(E'_T/K_2).

The comparison with rational p-Selmer uses multiplication by √−2 instead of i: it is an invertible modp CM endomorphism anticommuting with complex conjugation, so plus/minus eigenspaces over K_2 have equal dimensions and the two split half-Selmer groups are exchanged. Hence the faithful ray dimension is the rational p-Selmer dimension, even by W=+1 and the all-p parity theorem (ordinary dimension same parity as p∞ corank by Cassels–Tate and no rational p-torsion). It is nonzero from the globally p-indivisible actual P', hence AT LEAST TWO. At h≥3 the actual ordinary S'-class quotient supplies its nonzero line exactly as above.

## 5. Class killers in the preceding cohort and exact all-height gap

Now fix prime rank n=2^s r, s≥3 and r odd prime, with fixed squarefree seed and largest repeated actual p, so p native. A faithful ordinary OR ray class image at a place in S' is zero unless its K_2-place splits completely in L'_1 (it is fixed by its decomposition stabilizer). At odd q|T away p the finite quadratic twist inertia is nontrivial faithful modλ; at2 there is no complete splitting for growing p by the fixed bounded-degree good-model torsion count as before; opposite split p similarly not complete (good Hasse parity or bad twist inertia). Any other good q in the OWN plus row has even valuation, so q<p by maximality. If q inert rational its K_2-Frobenius is −q by trace0, and complete splitting forces p|q+1 and q≥2p−1. If q split, the Frobenius α∈O_2 has norm q and α=1+λβ with Nβ even, because q,p odd and trace(λβ) an even integer. Thus q≥(√(2p)−1)²>p for large p. Own-side contributions are impossible, as desired. So any ray χ-dimension loss in S' comes only from actual q|u+1, the specific preceding color s−2.

For the following stronger gap take s≥5 and r≡7 mod8. Every q|u+1 has v_2(ord_q2)=s−1≥4, hence q≡1 mod16 and split in both quadratic CM fields. Also Tz²≡2 implies T square modq (2 is square), so the actual E'_T reduction is isomorphic to fixed E'_1 over F_q, commuting with CM. The good E'_1 two-primary Gaussian analogue is especially simple: for ϖ=√−2 its kernel is {O,(0,0)}, and E'_1[ϖ³] consists of its four rational 2-torsion points and four halves of (0,0). Those halves have x=±√2 by the doubling formula (x²−2)²/(4x(x²−4x+2)); their y²=4x−8. At q≡1 mod16, both 2±√2 are squares via (ζ16+ζ16^{-1})² and (ζ16³+ζ16^{-3})², and i∈F_q, so all four halves are rational. Thus ϖ³|α−1, giving N(α−1) divisible8.

If q can kill a ray class, then r|ord_q2 (otherwise fixed seed q cannot split for large p) and q≡p≡1 modr. Write α=1+δβ, δ=λ, or δ=p if BOTH K_2-places split (the conjugate Frobenius condition forces both factors). Put τ=Nδ=p or p², m=Nβ divisible8, and δβ=x+y√−2. Then

    q=1+τm+2x,      x²+2y²=τm,
    2y² ≡ (m/2)(2−m/2) mod r.

For r≡7 mod8, 2 is a quadratic residue and −1 is not. If m/2<g(r), then m/2≥4 and the two positive integers m/2 and m/2−2 are nonzero quadratic residues, impossible. Therefore m≥2g(r) and every such good opposite q satisfies

    q≥(√(2g(r)p)−1)²,
    q≥(√(2g(r))p−1)² if both K_2-places can contribute.

On the previously explicit r≡−1 primorial/Linnik ray g(r)≫logr, this is the same all-height logarithmic gap but within the SPECIFIC lower color s−2. For s=3,4 the basic norm floor and exact S-bank statement above still hold, without the no-exception strengthening (which used q≡1 mod16).

Thus the actual same maximal repeated owner produces a second positive-root CM ray space of dimension≥2, either surviving the specified actual bank or requiring a much larger genuine prime from color s−2. It does not force the space to collapse, and no class-group upper bound is asserted. The simultaneous independence from the original Q(i) construction is addressed separately; fixed +1 squarefree infinitude remains open.
