# Actual all-depth native owner: mirrored source separation via smaller root fields

31 December 2026. This extends the square-owner mirror-pair reconstruction result to every fixed depth h≥2. It is a structural source-separation theorem, not arbitrary singleton exclusion.

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D. Let p≡1 modD, mathfrak p an actual split owner of a−ζ for an integer a with p^h|a^d+1 and ζ≡a mod mathfrak p^h. At p∤D the selected owner is unique, the other prime ideals of K above p see unit a−ζ. For each ideal class of K choose once an integral ideal J representing its inverse; for the class of mathfrak p choose this J and a balanced generator V of mathfrak p J. This is possible by finiteness of the class group and the cocompact Dirichlet logarithmic unit lattice; the absolute values of every embedding of V are comparable to p^{1/d} with constants depending only on K and the finitely many J. For sufficiently large p all J are prime to p. Set W=V^h, giving the actual owner ideal mathfrak p^h times the fixed bank J^h.

For g an odd reduced exponent modulo D let σ_gζ=ζ^g. Fix a mirror pair g,g'=2−g, distinct modulo D and neither equal to 1. Such pairs exist for all D≥8, e.g. g=3, g'=D−1. Both nonowner places σ_g^{-1}mathfrak p and σ_g'^{-1}mathfrak p have the actual p-adic source (a−ζ)/W defined and a unit. Transport these to mathfrak p by σ_g and σ_g'; because a is rational and congruent to ζ at the owner to depth h, the transported residues are
\[
 S_g=(\zeta-\zeta^g)/(\sigma_g V)^h,\quad
 S_{g'}=(\zeta-\zeta^{g'})/(\sigma_{g'} V)^h\pmod{\mathfrak p^h}.
\]
Every residue here is identified with a rational residue modp^h since p splits completely. The constants in the two numerators have ratio
\[
 R=\frac{\zeta-\zeta^g}{\zeta-\zeta^{2-g}}=-\zeta^{g-1},
\]
a root of unity of order dividing D/2.

## The smaller root field and sharp reconstruction restriction

The common-residue exclusion extends to odd depths as well and often gives stronger separation at even depths. Fix h≥2 and write h=2^a m with m odd. This time choose a fixed inverse ideal-class representative J of mathfrak p, a balanced integer V generating mathfrak p J, and W=V^h with bounded bank J^h. Thus |σ V| is comparable to p^{1/d} and the unique owner in (W) has depth h. All nonowner source reductions at the mirror pair use V^h in the denominator rather than V². Assume actual a^d+1 divisible by p^h, and p sufficiently large so it is prime to all fixed banks and to D h.

For g'=2−g, the ratio of numerator constants is R=−ζ^{g−1}, a root of unity of order dividing D/2. Every hth root ξ of R has order dividing (D/2)h, hence is contained, together with K, in the fixed cyclotomic field
[
 E=\mathbb Q(\zeta_{\operatorname{lcm}(D,(D/2)h)}).
]
Its relative degree is exactly
[
 e=[E:K]=2^{\max(0,a-1)}\varphi(m)<h.
]
Indeed with a=0 the lcm is Dm and φ(m)<m=h, since h≥2 odd; with a≥1 it is D 2^{a−1}m and e≤h/2. Thus the root field is genuinely smaller in relative degree than the actual repeated-owner depth.

Put A=σ_g V, B=σ_g' V, and S_g=(ζ−ζ^g)/A^h, S_g'=(ζ−ζ^g')/B^h. Suppose their transported residues were equal modulo mathfrak p^{e+1}, which is a valid level ≤h. Then
[
 \prod_{\xi^h=R}(A-\xi B)=A^h-RB^h
]
vanishes to depth e+1 at every prime of E above mathfrak p. At each such prime A,B are units, all roots ξ of X^h−R have distinct reductions (p∤h D; the roots are units), and the extension is unramified since p∤Dh. Exactly one factor has full valuation ≥e+1 there. Its absolute norm in E, if nonzero, is ≥p^{e+1}, but it is at most C_{D,h}p^e, since the balance of V gives house O(p^{1/d}) and [E:Q]=d e. For sufficiently large p this is impossible. Exact factor vanishing A=ξ B is also impossible: ξ is a root of unity, while the ideals of A and B have different sole owner primes above p in K, and remain supported on disjoint primes above p after extension to E. Therefore S_g and S_g' are distinct already modulo p^{e+1}, in particular modulo the true depth p^h, for every fixed h≥2. No shared rational reconstruction at any height is possible for these canonical generators.

Similarly let u,v∈O_K have house ≤H, v a unit at mathfrak p, and suppose
[
 (u/v)^h\equiv S_g/S_{g'} \pmod{\mathfrak p^h}.
]
Then the same factorization of (uA)^h−R(vB)^h applies. If the selected factor uA−ξ vB is nonzero, its norm is at least p^h and at most C H^{de}p^e, giving H≥c p^{(h/e−1)/d}. If it vanishes exactly, its ideal valuation at σ_g mathfrak p forces v divisible by that prime and hence H^d≥p; also ξ=uA/(vB) belongs to K. Consequently the general lower bound is H≥c p^{min(1,h/e−1)/d}. For all even h this gives at least p^{1/d}, since e≤h/2; when R has an hth root in K the explicit fraction ξ B/A realizes H≪p^{1/d}, giving sharpness. If R has no hth root in K the stronger nonvanishing branch bound applies. For odd h with gcd(h,p−1)=1 the selected local root necessarily equals the unique hth root of R already in K: the other roots differ by nontrivial odd roots of unity, whose reductions cannot be in F_p. At a chosen prime above mathfrak p the congruence fixes a residue in F_p; hence the selected factor belongs to K itself and its norm bound uses e=1. This gives the sharp H≥c p^{1/d}, and even distinction already mod p². The hth root in K exists in the odd case since exponentiation by h permutes μ_D.

A more explicit local refinement uses actual rank. If ord_p(2)=D r and k=(p−1)/(D r), put ν=v_2(g−1+D/2) (with the root order interpretation if the integer is zero), so R has order 2^(t−ν). For R to possess an hth root modulo p it is necessary that a≤ν+v_2(k), when r odd. Otherwise the two source residues differ already modulo p by their hth-power class. When a local root exists, its order divides gcd((D/2)h,p−1); replacing E by the field generated by K and this particular root lowers the bound e whenever p excludes some of the odd or higher dyadic root orders. This refinement uses only the fact that reduction preserves prime-to-p root orders and that the congruence root equals a residue already in F_p. No assumed distribution of actual Wieferich owners is involved.

The original even-depth result uses W=V² with V generating mathfrak p^b J instead: it gives the different sharp *square*-root reconstruction scale p^{b/d}. The present full-power generator gives the hth-root ratio scale and a possibly stronger distinction modulus. Both are valid canonical compensated generators, and source residues necessarily depend on the choice of W. These are structural pointwise source constraints, not contradictions to the existence of any owner.
