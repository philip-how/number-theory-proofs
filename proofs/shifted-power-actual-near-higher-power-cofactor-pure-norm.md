# Effective pure-norm obstruction for actual near-perfect higher-power cofactors

1 January 2027. AI-assisted proof note. New classical elementary extension of the near-square Pell method to every fixed removed-power depth r≥3. It uses the higher pure radical field but no unit group, irrationality theorem, abc, or effective Subspace Theorem. The earlier quadratic near-square proof is distinct; the key new step here is vanishing of all degree≥2 reduced coefficients from conjugate bounds. This restricts actual depth-r owners whose entire cofactor is near a compatible rth power; arbitrary singleton square divisors remain open.

## 1. Theorem and exact denominator

Fix integer base A≥2, a fixed nonzero integer c coprime to A, and integer r≥3. Suppose actual positive integers n,z,M satisfy

    A^n+c=z^r M>0, z>1.

Let j∈{0,…,r−1} be such that n+j is divisible by r, and set

    X=A^((n+j)/r), D=A^j M, N=−A^j c.

Then X^r−D z^r=N. Suppose D=u^r+B, where u≥2 is an integer, B≠0 integer, b=|B|≤u^r/2. For sufficiently large n (effective depending only on A,c,r), X>u, and define k=floor(log X/log u)≥1. For every prime l|b let a_l=v_l(b), h_l=v_l(u), and set

    Q=∏_{l|b} l^floor(k a_l−(k−1)(r−1) min(h_l,a_l/r)).
                                                            (1)

Then there is an effective constant C_{A,c,r}>1 such that every such actual solution must satisfy

    u ≤ C_{A,c,r}^k Q.                                    (2)

In particular Q≤b^k, so u>(C b)^k excludes the profile. More precisely,

    b≤Q≤ b^k / gcd(b,u^r)^((k−1)(r−1)/r).                (3)

The gcd refinement can give up to an r-fold improvement of the residual exponent when k grows. No primality or squarefreeness condition on z or M is imposed. The coprimality gcd(A,c)=1 is used only to eliminate the final trivial scale z|X; for positive odd c and A=2 it always holds. If A,c share factors, the same argument gives a bounded trivial z with z^r|c (and z|X) instead of contradiction, leaving the stated effective inequality for z exceeding that fixed bound.

Consequences (fixed constants, strict margins):

* If u≥A^(δ n) with any fixed 0<δ≤1/r, and 0<b≤u^β where β<rδ, there are no actual such z>1 for large n. This is a positive-power moving-residual window of the compatible rth-power cofactor.
* If b is bounded, exclusion already holds when u≥exp(K√n) for suitably large fixed K; more generally it suffices that (log u)²>log X · log(Cb).
* If b|u^r, then Q≤b^((k+r−1)/r), so the stronger sufficient exclusion is u>C^k b^((k+r−1)/r). In any fixed normalization range k≤K this admits every b≤u^β with β<r/(K+r−1), compared with β<1/K without gcd information. For k unbounded the exact (1) is the statement.
* B=0 is excluded separately for large n by factoring the fixed nonzero difference of two integer rth powers.

These assertions hold for either sign of c and B, and every fixed r≥3 (odd or even).

## 2. Pure field degree and normalization

All constants depending on A,c,r may absorb the finite possibilities for N=−A^j c. Since z>1 and D≥u^r/2, X^r≥2^(r−1)u^r−|N|. Thus X≤u would bound X in terms of N,r only; for large n we have X>u and k≥1, with

    u^k≤X<u^(k+1).

For large X, D cannot be a nontrivial dth power for any divisor d>1 of r. Indeed then X^r−D z^r=N is the difference of two distinct positive integer dth powers, giving |N|≥X^(r(d−1)/d) and bounding X. Thus gcd(r,{v_l(D):l prime})=1. If θ=D^(1/r)>0, the minimal polynomial over Q has degree d0≤r and roots among θ ζ_r^i. At any rational prime l, all these conjugates have the same valuation v_l(D)/r in a fixed algebraic closure of Q_l (roots of unity are units); its rational nonzero constant coefficient implies d0 v_l(D)/r is integral. Consequently the least common multiple of the denominators r/gcd(r,v_l(D)) divides d0; this lcm is r. Hence d0=r. This elementary irreducibility argument avoids any assumption that a single local ramification degree divides the global degree.

Work in K=Q(θ), with full power basis 1,θ,…,θ^(r−1). Put

    α=X−zθ, λ=u−θ, β=α λ^−k.

Norm α=N, Norm λ=−B. All are nonzero. Since b≤u^r/2, θ/u∈[2^(-1/r),(3/2)^(1/r)], in particular bounded above and below by constants. For embeddings indexed by i=0,…,r−1, θ_i=ζ_r^i θ. At i≠0, the finite nontrivial roots of unity and this fixed compact interval imply |u−θ_i|≥c_r u with a positive effective c_r. Also |X−zθ_i|≤X+zθ≤C_{r,N} X because (zθ)^r=X^r−N. Hence

    |β_i| ≤ C_{r,N} c_r^(-k) X/u^k < C_{r,N} c_r^(-k) u.

At the real embedding i=0, rationalizing differences of rth powers gives

    |α_0|=|N|/(X^(r−1)+X^(r−2) zθ+…+(zθ)^(r−1))
          ≤ |N|/X^(r−1),
    |λ_0|=b/(u^(r−1)+u^(r−2)θ+…+θ^(r−1))
          ≥ b/(C_r u^(r−1)).

Thus |β_0|≤|N| C_r^k b^−k (u^k/X)^(r−1)≤|N| C_r^k. Combining, for a fixed effective H>1 all conjugates satisfy |β_i|≤H^k u (after raising H to absorb fixed constants and k≥1).

## 3. Exact rational denominator

The inverse λ has elementary expression

    λ^−1=−B^−1 ∑_{t=0}^{r−1} u^(r−1−t) θ^t,

and therefore λ^−k lies in b^−k Z[θ]. To sharpen locally, fix l|b and write a=v_l(b), h=v_l(u), h'=min(h,a/r). Since D=u^r+B, v_l(D)≥min(rh,a)=r h'. Before reducing powers of θ, a term of the numerator of λ^−k has total θ exponent J (0≤J≤k(r−1)) and coefficient divisible by u^(k(r−1)−J). Reducing θ^J=D^floor(J/r) θ^(J mod r), the coefficient has valuation at least

    h'[k(r−1)−J] + r h' floor(J/r)
     = h'[k(r−1)−(J mod r)]
     ≥ (k−1)(r−1)h'.

This remains true for a sum of terms. Thus denominator exponent at l is at most floor(ka−(k−1)(r−1)h'), an integer ≤ka and ≥a because h'≤a/r. Multiplication by the integral α introduces no further denominators. Consequently all power-basis coefficients of β lie in (1/Q) Z, for Q of (1). Multiplying local bounds gives (3), since ∑ min(h,a/r)log l=(1/r)log gcd(b,u^r).

## 4. Vanishing of higher coefficients, then elementary norm gap

Write β=∑_{t=0}^{r−1} β_t θ^t. The discrete Fourier inversion over its r embeddings gives

    β_t θ^t = (1/r) ∑_{i=0}^{r−1} β_i ζ_r^(−it).

Hence |β_t|≤H_1^k u^(1−t) for some fixed effective H_1, by θ≍_r u. In particular for every t≥2, |β_t|≤H_1^k/u. If u>C^k Q with C chosen sufficiently large, then |Qβ_t|<1 and these integer coefficients all vanish. Thus β=x−yθ for rationals x,y with Qx,Qy integers, |y|≤H_1^k.

Norm β=N/(-B)^k gives

    (Qx)^r − (u Qy)^r = B (Qy)^r + Q^r N/(-B)^k.        (4)

If y=0 then β is rational. Otherwise put Y=Qy nonzero integer. Unless (Qx)^r=(uY)^r, the absolute difference of these two integer rth powers is at least (u|Y|)^(r−1): compare the closest distinct integer absolute values, using K^r−(K−1)^r≥K^(r−1) for K≥1; for odd r opposite signs give an even larger gap. Divide (4) by |Y|^(r−1). Since b≤Q≤b^k,

    u^(r−1) ≤ b |Y| + |N| Q^r / (b^k |Y|^(r−1))
             ≤ b H_1^k Q + |N| Q^(r−1)
             ≤ (H_1^k+|N|) Q^(r−1)

using r−1≥2. This contradicts u>C^k Q for C sufficiently large. Thus equality of rth powers holds. For odd r this means x=uy; for even r it means x=±uy. Consequently the exact original α is one of

    s λ^k,     s λ^(k+1),
    s λ^k (u+θ)  (the last only for even r),

where s is a nonzero rational (absorbing any sign). This is the higher-norm analogue of the two quadratic Pell reduced lines.

## 5. No nontrivial pure-power orbit can be linear

By definition α=X−zθ is linear in θ. We show the above exact orbits with power degree≥2 are impossible when u>C^k Q, by comparing one higher power-basis coefficient.

For λ^m, m=k or k+1, if m≥2 choose the coefficient of θ². Expansion and reduction modulo θ^r=D give it as u^(m−2) times a polynomial F(D/u^r), where

    F(T)=∑_{l≥0, 2+r l≤m} (−1)^(2+r l) binom(m,2+r l) T^l.

It is a nonzero integer polynomial because its constant term binom(m,2) is nonzero. The sum of magnitudes of its coefficients is at most 2^m, and degree at most m/r. This proves nonlinearity as long as F(D/u^r)≠0.

For the extra even-r case, λ^k(u+θ) has total power degree m=k+1. Expand (1−T)^k(1+T); its coefficient at T² is k(k−3)/2, nonzero for every k≥1 except k=3. If k=3 choose T³ instead, with coefficient 2, admissible because even r≥4. Reducing powers of θ as above, this selected coefficient is u^(m−t) G(D/u^r) for degree t=2 or3, with integer polynomial G having the indicated nonzero constant, coefficient magnitude sum ≤2^m, and degree ≤m/r. Thus again only a root near 1 could make the orbit linear.

In either polynomial F or G, substitute T=1+ε. The shifted polynomial has integer coefficients whose absolute sum is at most 2^m·2^(m/r)≤4^m by binomial expansion. Let its first nonzero coefficient have exponent j_0 and magnitude≥1. For 0<|ε|<1/(2·4^m) the tail after factoring ε^j_0 has absolute <1/2, so the polynomial cannot vanish. Here ε=B/u^r≠0 and u>C^k Q≥C^k b imply |ε|<1/(C^k u^(r−1))<C^(−kr). As m≤k+1, k≥1 and r≥3, choose effective C≥64 to ensure C^(−kr)<1/(2·4^(k+1)). Consequently every listed orbit of degree≥2 has a nonzero higher basis coefficient, contradicted by the actual α linear.

The only remaining possibility is m=1, α=sλ (k≥1, and the extra even orbit has degree at least 2). Comparing coefficients gives X=s u and z=s, so z divides X. Since z^r divides A^n+c and gcd(A,c)=1, gcd(z,A)=1, hence gcd(z,X)=1 and z=1, contradiction. If gcd(A,c)>1 then z|X and the exact norm line gives N=−B z^r, so z^r divides fixed N. Also all l|z divide A, and for sufficiently large n the actual v_l(A^n+c)=v_l(c) at every prime of A dividing c (primes of A not dividing c cannot divide z). Hence z^r|c for large n. This isolates the fixed trivial-scale caveat even without coprimality.

This proves (2). The explicit size-window consequences follow from k≤log X/log u≤1/(rδ)+o(1) under exponential u and fixed δ, or directly from k≤log X/log u in the subexponential inequality. No asymptotic assumption on k is needed in the exact argument.

## 6. Scope

These are actual rth-power cofactor near-perfect profiles in the rth-power owner problem. For r≥3 they include genuine higher-depth square owners, but not arbitrary depth-two squareowners. The main depth-two near-square advance is the separate balanced Pell denominator note above. No generic absence of squareowners or fixed-shift squarefree infinitude is inferred.
