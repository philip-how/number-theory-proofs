# Fixed-lag polynomial-width exclusion at rational factorial anchors

22 December 2026. Unconditional constraints on two genuine factorial square contacts; independently AI-checked. No result excluding arbitrary isolated square owners or proving fixed-shift squarefree infinitude. No abc input.

## Theorem (lags 3 and 4)

Fix coprime integers 0<a<b and nonzero integers c,d. Let p tend through primes and let n,n+h be physical positive factorial rows with p>n+h, where h is fixed. Suppose
    p² | n!+c,    p² | (n+h)!+d.
At h=3 there is a constant κ>0 depending only on a,b,c,d such that every sufficiently large such p must satisfy
    |n-ap/b| ≥ κ p^(3/5).
At h=4 the analogous conclusion holds with exponent 2/5, except the exact central rational transfer a/b=1/2, n=(p-5)/2, d/c=9/16. Thus for the same fixed shift c=d, or either sign of the same fixed nonzero shift d=±c, no exception occurs. For fixed finite menus take the minimum of the finitely many positive constants. There is no assumed splitting progression for p. In particular there are no such pairs in any window of width o(p^(3/5)) or o(p^(2/5)), respectively.

This improves the elementary truncation exponents 1/(h-1) for both fixed lags, and is different from the [prior aggregate rational-anchor count](factorial-growing-rational-anchor-square-count.md), which estimates multiple lags through marker prime divisors. It extends the allowed width at a single fixed lag without averaging over p, but does not imply absence of one actual hit in the window.

### Common expansion

For sufficiently large p the shifts and b are p-units. Transfer of the actual factorial congruences gives
    c P_h(n) ≡ d (mod p²),    P_h(T)=∏_{j=1}^h(T+j).
Put r=bn-ap (integer), u=r+b(h+1)/2, and
    F_h(u)=∏_{j=1}^h [u+b(j-(h+1)/2)],
    A=c F_h(u)-d b^h,    C=c F_h'(u).
The rational centered coordinate u lies in (1/2)Z; A,C are integers because u is the indicated translate of the integer r. Taylor expansion of b^h P_h(n) at r gives
    A+apC=q p²,                                  (1)
where q is an integer. If |u|=o(p), then
    |q| ≪ (1+|u|)^(h-1)/p.                        (2)
All implied constants in this note depend only on the fixed data. Indeed the terms A/p² and a C/p are O((1+|u|)^h/p²) and O((1+|u|)^(h-1)/p), and the first is absorbed by the second.

For an unbounded u with |u|=o(p), q=0 is impossible: C has nonzero leading coefficient and |A/C|=O(|u|)=o(p), contradicting (1). For bounded u there are only finitely many possible half-integer values, so q=0 on a sequence p→∞ requires A=C=0. This case is treated explicitly for each lag. For q≠0 equation (1) implies the perfect-square condition
    Δ=a²C²+4qA=(2qp-aC)².                         (3)
We use a rational approximate square root L whose denominator is bounded by a fixed integer independent of u and q. A signed integer square root of Δ with the same sign as L must equal L whenever |sqrt_signed(Δ)-L| is less than the reciprocal of that denominator. The exact difference is |Δ-L²|/(sqrt(Δ)+|L|). The integer square root exists by (3); no square-value distribution theorem is invoked.

### Lag three

Here u=r+2b is integral,
    F_3=u³-b²u,    C=c(3u²-b²),    A=c(u³-b²u)-db³.
The derivative C cannot vanish for rational u, because 3u²=b² is impossible. Thus q=0 is impossible for all sufficiently large p in |u|=o(p), by the common argument.

Take
    k=2q/(3a),    ell=-k²/(6ac),    L=aC+ku+ell.
Matching the fourth-, third-, and second-degree coefficients gives the exact residual
    Δ-L² = R_1 u + R_0,
    R_1 = k(k²-12a²c²b²)/(3ac),
    R_0 = -4qdb³+2acb²ell-ell².
For q≠0, R_1≠0: k is nonzero rational and k²=12a²c²b² would give a rational square root of 12. As |q| grows, |R_1| ≍ |q|³, and |R_0|=O((1+|q|)^4). Thus any exact residual root satisfies |u|=O(1+|q|), including the finitely many bounded nonzero q.

On |u|≥K(1+|q|)^3 for sufficiently large fixed K, |L| ≍ |u|² and
    |sqrt_signed(Δ)-L|
      ≪ (|q|+|q|³)/|u|+(|q|+q²+q⁴)/u².
The right side is smaller than any given fixed reciprocal denominator by choosing K large. The denominator of L is fixed since u,q are integers and a,c are fixed nonzero integers. Therefore equality sqrt_signed(Δ)=L follows, and the exact root bound in the preceding paragraph contradicts that large-u hypothesis. We have proved
    |u| ≪ (1+|q|)^3.                              (4)
By q≠0 and (2), u is unbounded and |q|≤C |u|²/p; also 1+|q|≤2|q|. Combining with (4) gives |u| ≪ |u|^6/p³, hence |u| ≫ p^(3/5). Since u=b(n-ap/b)+2b, this proves the theorem. Formally, to establish the stated uniform κ, it suffices to consider |u|=o(p) sequences: if no positive κ worked, one could choose a sequence with |u|/p^(3/5)→0. The derived lower bound contradicts it.

### Lag four

Here set alpha=5b²/2 and beta=9b⁴/16, so
    F_4=u⁴-alpha u²+beta,   C=c(4u³-2alpha u).
At q=0 the common argument reduces to A=C=0. The only rational critical point is u=0: the others satisfy u²=5b²/4, impossible rationally. Then d/c=beta/b⁴=9/16, and r=-5b/2. Since gcd(r,b)=1 (r≡-ap mod b, p>b), b=2 and a=1. This is exactly the central rational transfer exception stated above. It is not claimed that an actual pair exists at every such prime, only that this relative transfer argument cannot exclude it.

For q≠0 take k=q/(2a) and L=aC+ku. Direct cancellation yields
    Δ-L² = (-2qc alpha-k²)u²+4q(c beta-d b⁴).       (5)
If this residual is not identically zero, any exact root is uniformly bounded independently of q. Indeed when its u² coefficient vanishes its nonzero constant cannot have a root, and otherwise that coefficient is ≍q² for large |q|, while the constant is O(|q|); finitely many bounded q remain.

On |u|≥K(1+|q|)², |L|≍|u|³ and
    |sqrt_signed(Δ)-L| ≪ (|q|+q²)/|u|+|q|/|u|³.
The same fixed-denominator spacing applies to u∈(1/2)Z, hence Δ=L² must hold at u. In the nonidentical-residual case this contradicts the exact root bound for sufficiently large K, so |u|≪(1+|q|)². By (2) and q≠0 this gives |u|≪|u|^6/p², or |u|≫p^(2/5).

It remains to eliminate the identically zero residual (5). For q≠0 this happens exactly for
    q=-8a²c alpha = -20a²c b²,   d/c=9/16.
Here 2qp-aC=±L. The minus sign gives p=-u/(4a), impossible on |u|=o(p). The plus sign gives
    p=aC/q+u/(4a)=-u³/(5a b²)+u/(2a).
With U=2u∈Z this is
    40 a b² p = U(10 b²-U²).
For p→∞ the relation forces |U|≍p^(1/3) and both factors U,10b²-U² are nonzero integers of absolute magnitude <p. Neither can be divisible by the prime p, contradiction. This eliminates the exceptional q≠0 square-polynomial case for all fixed nonzero c,d, including the ratio 9/16. Only the already stated q=0 central rational transfer is left untouched. Since u=b(n-ap/b)+5b/2, the width theorem follows as for lag3.

## Basic extension for every fixed h≥5 (audited)

For fixed h≥5 write centered F_h(u)=u^h+A_2 u^(h-2)+O_h,b(u^(h-4)), where A_2 is minus the sum of squares of the positive centered roots and is nonzero. Use A,C from above and q≠0. Take
    L=aC+2qu/(ah).
Then
    Δ-L²=4q(A-u C/h)-4q²u²/(a²h²).
The first term has degree h-2 and leading coefficient (8q c A_2/h), nonzero. On |u|≫1+|q|, |L|≍|u|^(h-1) and the square-root difference is
    O(|q|/|u|+q²/|u|^(h-3)), 
which can be made smaller than the fixed reciprocal denominator by a sufficiently large constant in |u|≥K(1+|q|) (h≥5). The exact residual cannot vanish in this range: its leading term has magnitude ≍|q||u|^(h-2), the remaining first-term powers cost O(|q|(1+|u|)^(h-4)), and the last term costs O(q²u²), whose ratio to the leading term is O(|q|/|u|^(h-4)) and small for K large. Thus |u|≪1+|q|. By (2), q≠0 gives |u|≫p^(1/(h-2)).

At q=0 there may be exact rational double roots for arbitrary shift ratio; unless separately classifying rational critical points, simply state that this extension applies provided A=C=0 is absent. In particular it is absent for the same fixed shift c=d or d=±c at every b≥2: writing F_h as ∏(r+bi), each factor is coprime to b, so c F_h=d b^h cannot hold if d/c=±1. The result then excludes these fixed-lag pairs for |n-ap/b|=o(p^(1/(h-2))) for every fixed h≥5. The more elaborate h≥6 improvements considered live are not part of this checkpoint's proved/public theorem.

