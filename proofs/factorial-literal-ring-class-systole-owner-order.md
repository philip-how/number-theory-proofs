# Exact literal shifted-factorial ring-class systole and repeated-owner order laws

2 January 2027. AI-assisted proof note. For a positive fixed shift, the natural imaginary quadratic order has an exact minimum for its actual oriented factor ideals. This differs from the cofactor-product Pell field: the order and its discriminant depend only on the literal factorial and fixed normalization, not on its factorization. The minimum and the resulting exact owner order restrictions are unconditional at all heights. They do not exclude arbitrary isolated squareowners.

## 1. Literal order and prime-to-conductor restriction

Fix c≥1, and for sufficiently large n put F=n!/c, N=F+1. All primes q≤n divide F and N is coprime to F. Write F=D A² with D squarefree. The imaginary quadratic order O=Z[w], w=√(−F)=A√(−D), has discriminant −4F and conductor A or 2A in the maximal order of K=Q√(−D). Every actual rational prime q|N satisfies q>n and is prime to that conductor. It splits in O, since w²≡1 mod q, q odd, and the two distinct orientations are w≡−1 or +1. Define the invertible prime ideal 𝔮=(q,1+w) in O of the first orientation. If h_q=v_q(N), then the two branches modulo q^h are distinct and (1+w) lies on precisely 𝔮 with full depth h_q, because Norm(1+w)=N and its conjugate differs by 2w (or the sum is 2). Thus

    (α)=∏_(q|N) 𝔮^{h_q},   α=1+w,    𝔮̄𝔮=(q).

All ideals below are invertible and prime-to-conductor; their factorization and norms agree with extension to the maximal order. Pic(O) is the invertible ideal class group (ordinary, not a ray class group).

## 2. Exact signed relation systole

For any nonzero integral vector e_q on the actual primes, suppose ∏ [𝔮]^{e_q}=1 in Pic(O). Multiply the fractional ideal product by ∏_(e_q<0) q^(−e_q) to obtain the integral ideal

    𝕀=∏_(e_q>0)𝔮^{e_q} ∏_(e_q<0)𝔮̄^(−e_q).

Its norm M=∏q^{|e_q|} and it is primitive (no rational prime ideal (q) divides it). Since 𝕀 is principal, 𝕀=(γ) with γ=x+yw in O: an integral principal ideal is contained in O, hence its generator lies in O. Norm(γ)=x²+F y²=M.

The primitive ideal cannot have a rational generator (y=0), as a rational element has both orientations at every dividing split prime. Nor can x=0, since then F divides its norm, contrary to all supported primes exceeding n. Thus x,y are nonzero integers and M≥F+1=N. Equality forces |x|=|y|=1 and hence γ=±α or ±ᾱ. Unique invertible prime-ideal factorization gives e_q=±h_q with the same sign on all q. Conversely these two vectors are genuine relations. In particular the exact weighted ℓ1 minimum of the nonzero relation lattice is

    min Σ_q |e_q| log q = log N,

and the only vectors realizing it are ±(h_q). This is sharper than the generic maximal-order bound log(D/4), with log N∼n log n versus log D∼(log2)n.

Corollaries: every distinct pair of exponent vectors whose weighted distance is <log N has distinct classes. If signed relation norm M<N+n²−1, then y=±1 (as F≫n²), and |x|<n. For |x|≥2, any actual q|M divides x²−1 (because F≡−1 mod q), impossible since q>n and |x±1|≤n. Thus the only nonzero relations of norm below N+n²−1 remain the two actual full vectors. We make no stronger second-minimum claim without larger support arguments.

## 3. Proper-factor class order is strictly greater than twice the relevant depth

Let d>1 be a proper divisor of N, and let 𝔞_d=∏𝔮^{v_q(d)} be its actual orientation. Denote its class order by k. From (2), k>1 and d^k≥N. In fact k≥3 unless d²=N, in which genuine case k=2.

If k=2, write 𝔞_d²=(x+yw), so x,y≠0 and x²+F y²=d². At the actual q branch, w≡−1 mod q^{h_q}; as the principal element has valuation 2v_q(d), we get q^{v_q(d)}|x−y. Therefore d|x−y. Equality x=y would make the norm a multiple of N but the ideal would include all actual orientations; more directly γ=yα would have all q|N in its support and at least their full multiplicities. Since d<N, some q has v_q(d)<h_q; γ=yα with primitive ideal forces |y|=1 (a nonunit rational y would give both orientations). Then d²=N. This is the one exceptional case where d is the exact square root of N and indeed 𝔞_d²=(α). Exclude that exact case in the following order statements. Otherwise x−y≠0. Cauchy gives (x−y)²≤(1+1/F)d²<4d², hence x−y=±d. Substitution yields

    d²=(y±d)²+F y²=d²±2dy+N y²,

so (N/d)y=∓2, impossible since N/d>1 is odd. Therefore k≥3 except the genuine d²=N case. In that case k=2 exactly by the systole, not a contradiction.

Now let p^h∥N and C=N/p^h>1. Write r=ord([𝔭]). Systole implies p^r≥N and r>h. For γ=x+yw generating 𝔭^r, the selected branch is w≡−1 mod p^h, so p^h|x−y. Equality x=y is impossible because γ=yα would contain every cofactor prime. Thus p^h≤|x−y|≤sqrt((1+1/F)p^r), ruling out r<2h. If r=2h, x−y=±p^h and C y=∓2, impossible. Consequently every non-pure-power actual owner satisfies

    ord_Pic(O)([𝔭]) ≥ 2h+1.

This is a direct actual-oriented congruence law, not a generic class capacity estimate.

## 4. Two-digit strengthening toward dominant owners

Set P=p^h. For r≥2h+1 as above, write x−y=kP. Since γ is supported exclusively on one prime above p, p∤y (otherwise p|x and the conjugate orientation would divide γ). Norm identity gives

    p^(r−h)=C y²+2ky+k² P,
    C y+2k≡0 mod P.

The second follows as p∤y. If C y+2k=0, the first gives p^(r−2h)=k², hence k divisible by p since r>2h, contradicting p∤y and p∤C. Thus |C y+2k|≥P. But exact Cauchy yields

    |C y+2k|² = |2x/P+(C−2/P)y|²
               ≤ (4/P²+(C−2/P)²/F)(x²+F y²)
               = (C²/F) p^r.

The final equality uses F=PC−1. Therefore the actual order obeys

    p^r ≥ F P²/C² = P³/C−P²/C².

In particular r ≥ 3h−log_p C+log_p(1−1/N) (round up to an integer). In particular for C<p, integrality gives C≤p−1<p(1−1/N), hence r≥3h. At the precise boundary C=p(1−1/N) one would have r≥3h−1, but that boundary is not an integer here. If C is very small relative to P, the class order is substantially larger than the naive h lower bound; exact inequality is preferable to casual rounding.

## 5. Complementary order and rational approximation

Let 𝔞 be the full oriented complement of p^h, Norm𝔞=C. Since [𝔞]=[𝔭]^(−h), its order k=r/gcd(r,h). The systole gives C^k≥N (if C>1). Unlike the maximal-order version, this gains the full n log n scale. Thus

    r/gcd(r,h) ≥ log N / log C.

There is a more refined residue-sensitive inequality. For any positive integers a,m, compare γ^a (norm p^(ar)) with α^m (norm N^m). Both lie on the same actual branch at p, at depths ar and mh. Write γ^a=X+Yw and α^m=U+Vw. Then p^min(ar,mh)|XV−YU because conjugate coordinates of both are p-units and the selected root is defined modulo the smaller depth. The integer determinant is nonzero: if zero, the two elements are rational multiples and the asymmetric cofactor prime orientation in α^m could not disappear from γ^a. Archimedean Cauchy in the vectors (X,√F Y), (U,√F V) gives

    |XV−YU| ≤ p^(ar/2) N^(m/2)/√F.

Hence necessarily

    |ar−mh| log p + m log C ≥ log F.

For a=1 and m nearest r/h (positive, since r>2h), |r−mh|≤h/2. Consequently

    (r/h+1/2) log C ≥ log F−(h/2)log p,
    r ≥ h[log F−(h/2)log p]/log C − h/2.

For a chosen so that h|ar, this recovers near the complementary order bound. The exact all-a,m inequality can be stronger if r has a favorable residue modulo h. For h=2 the gain is modest, and none of these lower bounds contradicts the class number of this large order.

## Scope

These laws use the literal order Z[√(−n!/c)] and the exact one-sided ideal factorization of 1+√(−n!/c). The shortest relation law is specific to the actual norm; it is not the assertion that an arbitrary abstract ray bank can have high rank. However the ring class group has size on the order of √F times arithmetic factors, leaving huge capacity for the orders in (3)–(5). No arbitrary p² rarity, no fixed-shift squarefree infinity. Exact normalized squares (and pure-power rows for the single-owner law) have not been excluded by these arguments.

## 6. Sharper direct lattice separation (no local determinant needed)

All inequalities in Sections 3–5 for a singleton can in fact be sharpened by the exact systole itself. The order relation vector ar at p and the actual multiple m(h_q) are both in the relation lattice, so their difference is a nonzero relation. If a,m≥1 and C>1, it cannot equal ±(h_q): its cofactor coordinates equal −m h_q, which forces m=1 and the negative sign in any equality, but then the p coordinate equation ar−h=−h forces ar=0. Thus the strict exact law is

    |ar−mh| log p + m log C > log N      (all integers a,m≥1).

Taking a=m=1 (and r>h) gives r>2h directly. Taking a=1,m=2 then gives the sharper p^r > p^(3h)/C (instead of F p^(2h)/C²), in particular r≥3h if C≤p. Taking a=h/gcd(r,h), m=r/gcd(r,h), gives strict r/gcd(r,h) > log N/log C. For residue-sensitive rounding write r=jh+d, 0≤d<h; comparing m=j and m=j+1 gives respectively

    (j−1) log C > (h−d) log p,
    j log C > d log p.

At h=2, if r is odd this yields r>2 log p/log C+3, and if r is even the stronger r>4 log p/log C+2. All follow exactly from lattice separation and preserve the nontrivial-cofactor hypothesis. The determinant proof in Section 5 is an independent weaker bound and may be omitted when this concise argument is used.

## General actual divisor and whole square-part order

For any proper divisor d=∏p^b_p of N, 0≤b_p≤h_p, with oriented ring class order k, the relation lattice gives for every integer m

    Σ_p |k b_p−m h_p| log p ≥ log N

unless k b_p=m h_p for all p (the exact proportional zero vector); equality occurs only at the ±full vectors. In particular a nontrivial proper d has class order at least 3 unless d²=N: if k=2 then the coordinates 2b_p−h_p have absolute values ≤h_p; the only permitted nonzero vectors at that weighted length are ±(h_p), which would give d=N or d=1. This is a direct sharpening/simplification of Section 3.

Write N=T z² with T squarefree, and suppose z>1, T>1. The oriented ideal of z has some ring class order k. If k is even, choosing m=k/2 leaves precisely the nonzero vector −(k/2)(h_p mod 2). It cannot equal ±full actual exponents because at an even-depth prime the parity coordinate is zero while h_p>0; if there are no even-depth primes, a mixed odd-depth profile h_p>1 also cannot have equality unless all h_p equal k/2 (the exact proportional power case). To avoid overstatement, the uniform conclusion uses non-strict systole:

    (k/2) log T ≥ log N,   k ≥ 2 log N/log T.

If k is odd, set m=(k−1)/2; the vector equals b_p−m(h_p mod2), with b_p=floor(h_p/2). It cannot vanish at any even-depth actual p. More generally if it vanishes identically then all nonzero h_p equal k (odd), i.e. N is an exact kth power of its squarefree kernel; that is a genuine proportional exceptional case. Outside it, the triangle inequality bounds the weighted length by log z + m log T, so

    k ≥ 3 + 2 log z/log T = 2 + log N/log T.

This gives whole-square-part class order pressure when T is small, with the exact large repeated-prime case retained; no assertion that the proportional perfect-power exceptions are impossible. The exact vector inequality is usually more informative than the coarse odd-order bound.
