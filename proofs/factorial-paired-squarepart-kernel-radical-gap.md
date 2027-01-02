# Stronger radical transfer gap for repeated actual factorial owners in a common squarepart/kernel residue profile

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. No resolution of the fixed-shift cases of Erdős #1102 is claimed.

Direct improvement of the cubic paired gap in the [CF midpoint theorem](factorial-literal-Pell-midpoint-continuant-exact-erasure.md). The new input is the exact squarefree support of the factorial transfer interval, not a local order bound. Gives a much stronger gap for genuinely high repeated owners, but does not apply to isolated generic owners.

Fix a positive c, s=±1, and large integer rows n<m. Let F_i=i!/c=D_i A_i² with D_i squarefree, A_i>0. Suppose p>m is an actual common exterior owner with p^(2e)|F_i+s at both rows, e>=1. Put q=p^e. Assume the additional actual residue profile
    A_n≡A_m mod q,  D_n≡D_m mod q.                    (1)
In particular this holds for two negative canonical-length-four actual squareowner rows: in that CF profile the independently audited midpoint identity gives A_i≡D_i≡1 mod z_i, and p^e|z_i because the depth is at least 2e. More generally all that is needed is (1), even without any CF hypothesis.

Let h=m−n, K=m!/n!=prod_(j=1)^h(n+j), and write D_n=g d, D_m=g f, g=gcd(D_n,D_m), with coprime squarefree d,f. Then R=A_m/A_n is an integer by monotonicity of the floored half-factorial valuations after the fixed normalization. The exact transfer identity
    K=R² f/d
implies d|R because d squarefree. Write R=d u, S=f u, so
    K=d f u²=R S.
By (1) and p>m all ratios are units modulo q, hence
    d≡f mod q,   R≡S≡1 mod q,   K≡1 mod q².          (2)

## 1. Exact radical obstruction, including a stronger high-height gap

For h>=2, the product K of at least two consecutive positive integers is not a perfect square by the classical Erdős–Selfridge theorem (product of at least two consecutive positive integers is not a perfect power; in this square case the older classical result also suffices). Consequently d f>1. As d,f are coprime, d=f would force d=f=1, so they are unequal. Equation (2) now gives |d−f|>=q. Hence
    rad(K) >= d f >= max(d,f) >= q+1.                 (3)
In fact d f is the squarefree kernel of K itself, not merely a divisor of rad(K), so the stronger exact necessary inequality is sf(K)>=q+1. This is a direct consequence of actual factorial squarepart/kernel residue agreement; the ordinary same-owner p² divisibility alone does not imply it.

Use K=h! binom(m,h), an exact identity, and the elementary Chebyshev estimate theta(h)=sum_(prime ell<=h) log ell=O(h). Then
    log rad(K) <= theta(h)+log binom(m,h)
                <= h log(e m/h)+O(h).
Thus for n,m in [X,2X], with an absolute constant C>e,
    log(q+1) <= h log(C X/h).                          (4)
This includes all h>=2, even if the cubic product argument required h>=4. For h=1, K=m<p^(2e), contradiction already from ordinary contact K≡1 modulo p^(2e) and K>1. So no omitted actual pair at lag1.

There are two useful consequences of (4).

* Fix beta in (0,1), assume log q>=X^beta. The elementary bound h>=log(q+1)/log(CX) implies log h>=(beta−o(1))log X. Substituting into (4) yields
    h >= log(q+1)/((1−beta+o(1)) log X).              (5)
The o(1) may be taken O(loglog X/log X) for fixed beta. This improves the previous cubic gap coefficient 3 when beta>2/3, without any hypothesis on the cofactor factor count.
* Fix delta>0, assume log q>=delta X. Writing y=h/X, (4) gives delta<=y log(C/y). Since y log(C/y) tends to0 as y tends to0, h>=c_delta X for a positive constant depending only on delta. Thus an actual owner p with p^e>=exp(delta X) can have only O_delta(1) rows of this same residue profile in a dyadic interval. In particular this is a genuinely linear rather than X/log X gap in the high-height negative canonical-length-four sector. The bound applies only within the profile (1); the residues may vary between other rows and no global occupancy claim follows.

## 2. Balanced product obstruction complementary to the radical bound

For h>=4, as in the prior audited cubic gap, 4 divides K so R,S>1 (if R=1 or S=1 then K respectively f or d would be squarefree). Write R=1+q a,S=1+q b for positive integers a,b. From (2), q divides a+b; hence max(a,b)>=q/2 and max(R,S)>=q²/2. Since R/S=d/f and d f divides rad(K),
    max(R,S)/min(R,S) <= d f <= rad(K).
Consequently
    K rad(K) >= max(R,S)^2 >= q^4/4.                 (6)
Together with log K<=h log(2X) and the above radical upper bound,
    4 log q−log4 <= h(2 log X−log h+O(1)).
For log q>=X^beta, beta in (0,1), the first bound already implies log h>=(beta−o(1))log X, giving a further lower coefficient 4/(2−beta+o(1)). The radical bound (5) is at least as strong for beta>=2/3, but (6) is an independently exact complementary product restriction. The old K>=1+q³ still applies for h>=4 and can be combined with both new inequalities.

The key difference from an order-only comparison is that the reduced squarefree kernel ratio of TWO actual rows is tied to the literal radical of a short factorial interval. An arbitrary integer of size K would not have the binomial-support bound for rad(K), and a pair of arbitrary residue constraints without the shared D profile need not force d≠f or d≡f modulo q. This remains a paired restriction and does not exclude even one isolated owner.

## 3. A broader near-rational squarepart-residue transfer, without a separate D profile

The exact radical obstruction actually needs only a sufficiently small rational residue for the squarepart RATIO; no independently specified kernel residue is necessary. Retain the two actual rows, common owner modulus q=p^e and h=m−n, with R=A_m/A_n and reduced kernel ratio f/d as above. Suppose
    R≡a/b mod q
for coprime integers a,b with b>0, p not dividing ab, and H=max(|a|,b). This can be any chosen small rational representative (including a negative sign), and does not require R itself to be small. Since K=R² f/d≡1 mod q² by the ordinary actual same-owner transfer, already modulo q it follows that
    a² f≡b² d mod q.
For h>=2, the integer a² f−b² d is NONZERO. Otherwise f/d=(b/a)² is a rational square, and coprime squarefree d,f would equal 1, making K=R² a square contrary to the classical consecutive-product theorem. Hence
    q <= |a² f−b² d| <= H² max(d,f),
    sf(K)=d f >= q/H².                                 (7)
Here the upper bound on the absolute difference of the two nonnegative integers is their maximum, so no extraneous factor two is needed. This proves the genuine profile-dependent gap
    log q−2 log H <= h log(C X/h)                     (8)
whenever both rows lie in [X,2X]. It recovers the earlier (4) with H=1 up to its harmless strict +1. No separate congruence on D_n,D_m has been assumed; it is forced via the ordinary transfer because a small rational ratio has square inverse as its kernel ratio modulo q.

For example if H<=q^(1/2−epsilon) for fixed epsilon>0 and log q>=delta X, equation (8) yields h>=c_(epsilon,delta) X; thus the linear gap is stable under near-rational squarepart residue ratios of quite substantial height. If log q>=X^beta, it yields coefficient (2epsilon)/(1−beta+o(1)) in (5) after the same logarithmic estimate (using any preliminary lower bound from (8), or the usual h log X>=2 log q). One cannot deduce a positive bound from an arbitrary Dirichlet rational representative of height about sqrt q, since that would make the right margin vanish. The arithmetic restriction H genuinely below sqrt q is essential.

A convenient exact application is to any pair of actual rows in the small-erasure CF midpoint branch whose positive upper-right prefix residues v_n,v_m obey A_i≡v_i modulo their respective z_i (the exact earlier midpoint identity). If q divides both z_i, the squarepart ratio R is congruent to v_m/v_n modulo q. Reduce this ratio to coprime a,b, which are p-units because gcd(A_i,z_i)=1. The new bound applies with its REDUCED rational height H, even if neither v_i individually equals the other or is particularly small. This includes profiles with unequal full square erasures and unequal D residues, extending beyond the strict period-four shared-residue branch. No assertion that all actual ratios have H below the threshold is made; such a statement would itself be a new distribution theorem about literal owner rows.
