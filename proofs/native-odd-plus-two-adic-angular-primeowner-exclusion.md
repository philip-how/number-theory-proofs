# Two-adic angular contact exclusion at actual odd plus-one owners

2 January 2027. A direct fixed-norm-field restriction complementary to the earlier *real* angular and binary-prime-generator shape bounds. It applies to actual removed even depths of odd plus-one rows, and excludes sufficiently high owner primes whose oriented generator is close to a small rational direction in the TWO-ADIC (not necessarily real) angular coordinate. It is not a generic angular approximation theorem.

## 1. Actual integral norm factorization

Let n>3 be odd, k=(n−1)/2, N=2^n+1, E=Q(s) with s²=−2, O_E=Z[s]. The element α=1+2^k s has norm N; α+barα=2, so their ideals have disjoint odd support. An odd prime p with p^e|N for positive EVEN e therefore splits in E, and its uniquely oriented prime ideal dividing α lies to depth ≥e. The field E is norm-Euclidean: rounding a real representation x+y s to the nearest integers gives norm error at most 1/4+2/4=3/4. Thus let π=a+b s generate the oriented prime, Nπ=p, and write

    α=δ π^e,  δ=u+v s∈O_E,  C=Nδ=N/p^e.

Both a and u are odd because p,C odd. The integer C is not a square: N nonsquare for odd n>3 (if y²=2^n+1 then (y−1)(y+1)=2^n; the sole odd-exponent nontrivial square is n=3). Removing an even p power cannot change nonsquareness. In particular for every nonzero integer f=c+d s, the imaginary coefficient G of δ f^e is nonzero, since an exactly rational δ f^e would have square norm C (c²+2d²)^e, impossible as e is even.

## 2. Exact depth comparison in the local angular ratio

Take any c odd, d integer, and put H²=c²+2d², t=v_2(ad−bc), with t=+infinity if the determinant is zero. In fact that determinant cannot vanish: if a d=b c, the primitive coordinates a,b (gcd=1 since Nπ=p) force f=mπ with integer m, implying H²≥p; such a direction can be allowed formally and handled separately below.

Use the 2-adic valuation on ramified Q_2(s), normalized v_2(2)=1, v_2(s)=1/2. All α,δ,π,f and their conjugates are units because their norms are odd. Set

    Z = (π bar f)/(barπ f).

Then Z−1 has numerator π bar f−barπ f=2s(bc−ad), with unit denominator; hence v_2(Z−1)=t+3/2. For finite t this is >1, and the ordinary convergent 2-adic logarithm/LTE gives

    v_2(Z^e−1)=t+3/2+v_2(e).

This can also be checked by successive squaring: when v_2(Z−1)>1, v_2(Z+1)=1 and an odd multiplier preserves the depth. Similarly α/barα−1 has depth k+3/2 exactly.

The actual identity δπ^e=α gives

    (δ f^e)/(barδ bar f^e) = (α/barα) Z^(−e).

Thus its difference from 1 has depth at least min(k,t+v_2(e))+3/2, with equality if k≠t+v_2(e). Writing δ f^e=F+G s, its own anti ratio minus 1 is 2G s divided by its conjugate unit. Hence

    v_2(G) ≥ min(k,t+v_2(e)),
    with equality if k≠t+v_2(e).                       (1)

For the determinant-zero case Z=1 and directly v_2(G)=k; indeed the same formula holds with t=infinity. Formula (1) is exact two-adic directional transfer from a physical prime owner; no assumed distribution of its generator.

## 3. Actual owner height bound for every dyadic angular direction

Nonzero G is an integer, so |G|≥2^min(k,t+v_2(e)). Its absolute imaginary contribution is bounded by norm:

    2G² ≤ N(δ f^e) = C H^(2e).

Combining gives the all-height obstruction

    p^e · 2^(2 min(k,t+v_2(e))+1) ≤ (2^n+1) H^(2e).     (2)

It is valid through every removed even depth, independently of the real angle between (a,b) and (c,d). If H² is significantly smaller than p, the inequality itself forces t+v_2(e)<k, since 2^(2k+1)=2^n. Thus in that regime the exact equality case of (1) applies without an extra hypothesis and (2) reads

    p^e · 2^(2v_2(ad−bc)+2v_2(e)+1) ≤ (2^n+1) H^(2e).

For example e=2, H=p^o(1), t≥σ log_2 p for fixed 0<σ≤1/2, gives

    p ≤ (2^n+1)^(1/(2+2σ)+o(1)).

At σ=1/2 this excludes prime heights above 2^(n/3+o(n)), exactly analogous to the real small-angle exponent but for a *purely dyadic* angular alignment, including unrestricted real-angle locations. More generally use H≤p^θ to obtain exponent denominator e+2σ−2eθ provided θ<1/2 and the denominator is positive.

A particularly transparent fixed axis case take c=1,d=0. Then t=v_2(b), and (1) gives the exact dyadic valuation of the cofactor imaginary coordinate v as long as t+v_2(e)<k:

    v_2(v)=v_2(b)+v_2(e).

If t+v_2(e)≥k, (2) with H=1 would give p^e≤N/2^n<2, impossible. Thus t+v_2(e)<k NECESSARILY. For h=1 square stripping e=2, the cofactor's imaginary coordinate is exactly one dyadic digit deeper than that of the actual generator. In particular

    p² · 2^(2v_2(b)+3) ≤ 2^n+1.

The symmetric archimedean near-axis theorem uses |b| itself small; this local sector uses high dyadic divisibility of b, possibly with |b| comparable to sqrt(p). Neither implies the other.

## 4. Arbitrary small menus and scope

The inequality (2) holds simultaneously for every odd-denominator rational direction c,d and any collection of directions (even moving with n,p); no count of directions is needed. For instance a generator whose slope b/a is within 2^−t of any menu of rationals with H≤p^θ must obey it for the matched direction. It is complementary to the existing [fixed quadratic real angular contact](proofs/shifted-power-fixed-quadratic-angular-contact.md) inequality, whose determinant is measured by absolute real size |ad−bc| and relies on nonzero integer real form values. Here the same determinant is measured by its exact dyadic valuation, the pure-power physical imaginary coordinate supplies the rigidity, and G≠0 follows from actual nonsquare cofactor. There is no claim that any arbitrary actual native owner has a sufficiently short dyadic angular representative. Elementary simultaneous Dirichlet approximation need not provide t≫2 log_2 H, precisely the barrier at e=2. Thus the theorem is an actual all-height structured owner exclusion, not a proof of squarefree infinitude.

## 5. Mixed real/dyadic angle: bound by reduced determinant via the actual primitive Pell unit

The actual odd plus-one unit gives a further improvement when a short direction approximates both coordinates of π modulo a large dyadic modulus. Retain α,π,δ,n,k,N,p,e from above with e even. Let f=c+d s∈O_E have H²=Nf<p and c odd. Write δ f^e=F+G s. Then

    F≠±1.                                             (3)

Indeed the norm C H^(2e) has the same positive squarefree part D as N, so write it D z² for a positive integer z. If F=±1, the equation D z²=1+2G² holds, with G≠0 by the nonsquare argument in §1. The positive norm-one unit

    (z√D+|G|√2)² = 1+4G²+2z|G|√(2D)

lies in the same quadratic suborder Z[√(2D)] as the actual unit (y√D+2^k√2)² of the original equation D y²=2^n+1. As H²<p, the new norm C H^(2e)<C p^e=N, so |G|<2^k and the new unit is strictly smaller than the actual unit. But the actual norm-one unit is primitive in that suborder for odd binary exponent n>3, by the elementary Pell-index theorem already proved in [prime-unit-shifts-elementary-pell-indices.md](proofs/prime-unit-shifts-elementary-pell-indices.md), its Odd n paragraph with q=2,s=+1. This contradiction proves (3); it requires no maximal real-unit assumption.

Suppose for some integer t≥2 there is an odd rational-integer scalar l with l^e≡1 mod2^t and

    f≡l π mod 2^t O_E.

Then δ f^e≡α mod2^t O_E, so F≡1 mod2^t, yet F≠1 by (3). Consequently

    |F|≥2^t−1.                                        (4)

Let L=ad−bc as before, divisible by 2^t in this situation. Since e is even, reversing f does not affect F, and we can choose its sign so the real angle with π is acute. In the complex embedding the two unit directions differ by at most √2 times the sine of their angle, hence at most 2|L|/(H√p). The difference of their e-th powers is at most e times that distance (telescoping unit-modulus powers). Multiplication by δ of absolute value √C, and using Re(δ π^e)=1, gives the real angular inequality

    |F|/H^e ≤ p^(−e/2) + 2e√C |L|/(H√p).

Now (4), H²<p and t≥2 imply that 2^(t−1)≤ 2e√C |L| H^(e−1)/√p. As N=C p^e, we conclude the sharpened simultaneous obstruction

    p^(e+1) ≤ 16 e² N H^(2e−2) (L/2^t)².              (5)

This measures the reduced signed angular determinant AFTER its forced 2-power divisor, rather than its potentially enormous absolute magnitude. For e=2 and H, |L/2^t| both p^o(1), (5) bounds p≤N^(1/3+o(1)) even when |L| is as large as a positive power of p. More generally with H≤p^θ and |L/2^t|≤p^σ it gives exponent denominator e+1−(2e−2)θ−2σ whenever positive. The scalar l=±1 is the simplest sufficient coordinate congruence; the stated general condition permits larger scalar matches as well.

The exact primitive Pell unit is critical: mere F≠0 or |F|≥1 in the earlier real-angle argument would not permit removing the large dyadic determinant factor. Directional slope agreement alone does not imply the stronger scalar congruence here; (2) remains the appropriate purely angular assertion for slope agreement alone. No universal existence of a short direction with both properties is claimed.

A concrete subheight-coefficient family illustrates the new sector. Suppose the actual oriented generator is expressible as

    π=(1+2^t m)f+2^t g,

with t≥2, arbitrary integer m, and integral f=c+ds of odd norm H²<p. Write g=u+v s. Then f≡π mod2^t and (ad−bc)/2^t=ud−vc. Thus (5) gives

    p^(e+1) ≤16 e² N H^(2e−2)(ud−vc)²,

independent of the unrestricted multiplier m and the dyadic scale t. In particular if H and |ud−vc| are subpowers of p, this family has p≤N^(1/(e+1)+o(1)); it need not have a short binary expansion of the rational prime p itself. The axis specialization f=1 is especially explicit: if a≡1 mod2^t and b=2^t v, then

    p³ ≤64 N v²              (e=2).

This controls highly separated 2-adic/real coordinate profiles even if the actual |b| is large. The determinant cannot be zero under the small norm and primality assumptions.
