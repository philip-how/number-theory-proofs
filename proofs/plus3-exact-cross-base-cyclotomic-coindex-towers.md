# Exact cross-base cyclotomic coindex towers detecting the actual +3 owner depth

31 December 2026. The source primes here are actual factors of explicitly specified shifted-power/cyclotomic values; no independent random phase or hypothetical source bank is substituted. The three banks' linear coindex difference recovers the stripped original cofactor, at every increasing p-power layer. This does not exclude an arbitrary singleton owner.

Fix an odd prime p>5 ordinary to base 2, d=ord_p(2), a prime exponent n>5 with n≠p, and an actual positive finite depth h=v_p(2^n+3)>=1. Put s=−3. Let L be one of 1,2,4. Fix an auxiliary integer r=prod_i ell_i^{a_i}, where ell_i are distinct odd primes coprime to L n p, a_i>=1, and each ell_i≡1 mod d. Allow r=1 (empty product). Define
 t_i=v_p(ell_i−1),  t=sum_i t_i,
 W=prod_i ell_i^{a_i−1}(ell_i−1),
so v_p(W)=t. For every j>=1 put
 C_{n,j}=Phi_{L n p^j r}(2), C_{2,j}=Phi_{L p^j r}(2), C_{s,j}=Phi_{L p^j r}(s).
All three are positive p-adic units and congruent to 1 mod p^j. They are genuine positive integers. Define the rational marker ratio
 R_j=C_{n,j} C_{2,j}/C_{s,j}.
Then
 v_p(R_j−1)=h+j−1+t.                                      (1)
In particular every j amplifies the exact original depth, without any genericity assumption on the remaining cofactor of 2^n+3.

For j>max_i t_i (interpret maximum of empty set as 0), all prime divisors of all three values are native, i.e. their orders of the indicated bases modulo q are exactly their respective indices. The sole needed exceptions for the n-bank's native assertion are p>n, as henceforth assumed there; p>5 already suffices to rule out the other fixed prime issues. For all such j with p>n, define the signed linear integer coindex difference
 B_j = sum_{q|C_{n,j}} v_q(C_{n,j})(q−1)/p^j
     + sum_{q|C_{2,j}} v_q(C_{2,j})(q−1)/p^j
     − sum_{q|C_{s,j}} v_q(C_{s,j})(q−1)/p^j .
Every summand is integral, by actual native order. Let ω_s be the Teichmüller root lifting s modulo p, and
 D_s=ω_s Phi'_L(ω_s)/Phi_L(ω_s),  Δ=log_p(2^n/s)=log_p(1−(2^n+3)/3).
Then the following all-j congruence of true prime coindex sums holds:
 B_j ≡ ((p−1)/p) D_s Δ W mod p^j.                         (2)
In particular B_j converges p-adically, with a known error O_p(p^j), to a nonzero constant, and for j>h−1+t its valuation is exactly h−1+t. If h=2 and r=1, writing U=(2^n+3)/p², the first nonzero digit B_j/p mod p, for j>=2, is respectively U/4, U/2, 3U/5 for L=1,2,4. Thus the actual p-stripped cofactor is encoded in three disjoint-color standard cyclotomic banks, not merely in an abstract symbolic target.

A further source theorem: for the original n-bank, if p>85,219 and n<p, then all L=1,2,4 satisfy
 v_p(C_{n,j}−1)=j+t                                     (3)
for every j>=1. If t=0, every such rank L n p^j r contains an actual native prime q with v_p(q−1)=j exactly and v_q(C_{n,j}) not divisible by p. In particular p does not divide that native q's residual index (q−1)/(L n p^j r). These q are distinct across different rank indices; for r=1 the three rays are disjoint (n,p odd). This source existence uses a genuine actual original contact, but only its tame congruence and ordinary p are needed for (3); the full square/depth assumption is used for (1)--(2).

## 1. A local cyclotomic derivative expansion

We use elementary p-adic log/exp on 1+pZ_p, and the Teichmüller decomposition x=ω exp(u_x) for a p-adic unit x with Teich root ω, u_x in pZ_p. Let f(X) be a fixed integral polynomial at the given p, with f(ω) a unit. It may depend on n (degree n is fine): the derivative integrality below depends on p-integral coefficients, not on its degree. Put
 F_ω(Y)=log(f(ω exp(Y))/f(ω))=sum_{m>=1} c_m Y^m
on pZ_p. The mth derivative at zero is the value at ω of (X d/dX)^m log f(X), which for m>=1 is a rational function with integral coefficients and denominator a power of f(X). This follows by differentiating Xf'/f repeatedly. Hence
 v_p(c_m)>=−v_p(m!),  c_1=ω f'(ω)/f(ω).
Equivalently this follows formally by the convergent exponential and logarithm series; differentiation/Taylor is valid in pZ_p.

For any integer N_0 coprime to p r and f=Phi_{N_0}, the elementary cyclotomic identity
 Phi_{N_0 p^j r}(x)=prod_{v|p^j r} Phi_{N_0}(x^v)^{mu(p^j r/v)}
holds because gcd(N_0,p^j r)=1. Where N_0=1 the same identity uses Phi_1=X−1. It follows by Möbius inversion on x^N−1, or from Phi_{N_0 m}(x) times its complementary factors. Every nonzero-weight exponent v is congruent to 1 mod d: p≡1 mod d, and all auxiliary primes ell_i≡1 mod d. If ord_p(x)|d, its Teich root is therefore unchanged under all these v. Suppose f(ω) unit, so the cyclotomic quotient is a principal p-adic unit (all terms equal f(ω) mod p and the Möbius exponents sum zero). Its exact logarithm is
 log Phi_{N_0 p^j r}(x)
 =sum_{m>=1} c_m u_x^m V_m,
 V_m=(p^{jm}−p^{(j−1)m}) prod_i ell_i^{(a_i−1)m}(ell_i^m−1).       (4)
Here v_p(V_1)=j−1+t, and v_p(V_m)>=(j−1)m+t since ell_i^m−1 divisible by ell_i−1. Formula (4) follows by multiplying the two-term differences for each prime and cancelling the constant terms. It works word-for-word for negative integer x as a p-adic unit. All convergence statements are automatic from v_p(c_m)>=−v_p(m!) and v_p(u_x)>=1.

## 2. Exact owner depth and its leading digit

At the actual contact x=2^n and s=−3 share ω_s because x≡s modp. Their principal parameters satisfy u_x=u_s+Δ and v_p(Δ)=h by the p-adic log isometry; both u_x,u_s in pZ_p. For the choice f=Phi_L, L=1,2,4, the value f(ω_s) is a unit for p>5 and
 c_1=D_s ≡ 3/4, 3/2, 9/5 modp, respectively,
so c1 is a unit. Subtract (4) for x and s. Since n is prime coprime to L p r, the cyclotomic product formula gives
 Phi_{L p^j r}(2^n)=Phi_{L p^j r}(2) Phi_{L n p^j r}(2).
(This is the specialization of Phi_m(X^n)=Phi_m(X)Phi_{mn}(X) for prime n∤m.) Thus the resulting logarithm is exactly log R_j.

For m>=1, v_p(u_x^m−u_s^m)>=h+m−1 by factoring the difference. The m=1 term is D_s Δ p^{j−1}(p−1)W, of exact valuation h+j−1+t. Every m>=2 term has valuation at least
 h+m−1+(j−1)m+t−v_p(m!) = h+jm−1+t−v_p(m!).
For p odd and j>=1, (m−1)j−v_p(m!)>=1 when m>=2, so these terms are strictly deeper than the first. In fact they are at least h+2j−1+t, since (m−2)j>=v_p(m!) (m=2 gives 0; m>=3 follows from v_p(m!)<=(m−1)/2<=m−2). We obtain the sharper congruence
 p^(−j) log R_j = ((p−1)/p) D_s Δ W + O_p(p^(h+j−1+t)).        (5)
This proves (1) by log isometry. All denominators are p-units as already observed from reduction f(ω_s), f(ω_2) below. Dividing the leading term by p^{h+j−1+t}, using Δ/p^h ≡−(2^n+3)/(3 p^h) modp and p−1≡−1 modp, explicitly produces the actual stripped-cofactor digit.

## 3. Actual native primes and linear coindex sums

We recall the elementary cyclotomic-prime fact via LTE: if q odd divides Phi_N(x), q∤x, let d_q=ord_q(x). Then either d_q=N (native), or N=d_q q^v for some integer v>=1 and the valuation of Phi_N(x) at q is exactly one. Proof: v_q(x^m−1)=0 unless d_q|m; otherwise it equals v_q(x^{d_q}−1)+v_q(m/d_q) by LTE. In the factorization x^m−1=prod_{D|m}Phi_D(x), these valuations are exactly accounted for by d_q and each d_q q^i with i>=1, forcing all others zero by Möbius inversion. In particular an imprimitive q divides N and its order is N stripped of the whole q-power. This proof applies to negative x as long as the cyclotomic values in question are not zero.

For x=2, all the cyclotomic values are odd (divisors of odd 2^N−1). For x=s=−3 none is divisible by 3 (constant term is 1 at the indices here); none by 2 either, since Phi_N(−3)≡Phi_N(1) mod2 and Phi_N(1) is either 1 or the prime underlying a pure prime-power N, here never 2 as N has factor p>5. Thus all encountered primes are odd.

Assume p>n for the n-bank. If imprimitive q=n, its order would include p^j>n−1, impossible. If imprimitive q=p, its order would be L n r in the n-bank, or L r in marker banks. When r>1, it has some ell_i>=d+1>d and hence exceeds d (and ord_p(s)|d); impossible. When r=1, the n-bank order L n would imply s^L=1 modp, impossible for p>5 since L=1,2,4 and (-3)^L−1 is among −4,8,80. The marker orders L likewise imply 2^L=1 or s^L=1 modp, impossible p>5 (2^4−1=15). If imprimitive q=ell_i, its order contains p^j, hence p^j|ell_i−1, excluded by j>max t_i. The only remaining possible primes in L are 2, already excluded. For q=n or p dividing L or r there is no such ambiguity by assumptions. Thus every source q is native and q≡1 mod p^j.

With q=1+p^j c_q integer, log(q)/p^j≡c_q modp^j for odd p, since all quadratic and higher logarithm terms have valuation at least 2j before division. Sum with actual valuation multiplicities for the three cyclotomic banks and signs. The result is
 B_j≡p^(−j) log R_j modp^j.
Combining with (5) gives (2), since h+j−1+t>=j. It also proves exact v_p(B_j)=h−1+t for j>h−1+t. In the h=2,r=1 case B_j/p modp is D_s U/3 because (p−1)≡−1 and Δ/p²≡−U/3; substitute the three D_s values. No independence or asymptotic distribution of the source primes was used.

One can read (2) equivalently as a whole compatible family of congruences: B_{j+1}≡B_j modp^j throughout the native range, and their limit is a fixed nonzero multiple of the actual logarithm Δ. This supplies algebraic information at every p-adic precision, not just a valuation parity.

## 4. Individual source coindex theorem

For the n-bank alone, apply (4) with N_0=L n, x=2. The unit condition at ω_2 follows from Phi_{L n}(2)=Phi_L(2^n)/Phi_L(2), whose reduction is respectively −4, −2/3, 2 modp for the three L. Its derivative coefficient c1 at ω_2 reduces to
 n s Phi'_L(s)/Phi_L(s)−2 Phi'_L(2)/Phi_L(2),
namely (3n−8)/4, (9n−4)/6, (9n−8)/5, respectively. For each, vanishing implies alpha n−beta≡0 modp with (alpha,beta)=(3,8),(9,4),(9,8). Since n>5 prime and n<p, alpha n−beta=j_0 p with integer 1<=j_0<=alpha−1 (exact equality alpha n=beta impossible). The actual tame relation then gives
 (−3)^alpha≡2^(alpha n)≡2^(beta+j_0) modp.
Thus p divides the nonzero positive integer 3^alpha+2^(beta+j_0), bounded by 3^9+2^16=85,219. For p above this bound all three c1 are units, as claimed.

Ordinariness gives v_p(u_2)=1. In (4) the first term has exact valuation 1+(j−1)+t=j+t. The others have valuation >=jm+t−v_p(m!)>j+t as above. This proves (3), again by the log isometry. If t=0 all j>=1 satisfy the native condition of §3. Then writing each q=1+p^j c_q, their product at actual multiplicities is congruent to 1 + p^j sum v_q(C_{n,j}) c_q mod p^{j+1}. Exact v_p(C_{n,j}−1)=j shows this sum is not 0 modp. At least one summand is nonzero modp, so that q has v_p(q−1)=j and multiplicity not divisible by p. Its order is the full native index L n p^j r and thus its residual index is coprime to p.

For each fixed original p, there are arbitrarily many eligible auxiliaries with t=0: choose primes ell in a fixed reduced class ell≡1 modd, ell≠1 modp and ell∤L n, by Dirichlet (gcd(p,d)=1); or simply take r=1. Varying j and the auxiliary rank choices gives distinct native q because their actual orders differ. This is a mandatory source-prime coindex profile in true cyclotomic factors. It does not claim these new q themselves repeat or act as owners of the fixed shifted family 2^m+3.

## Scope

The exact depth detector (1)--(2) uses actual fixed +3 material, including the full depth and stripped cofactor. The individual source subtheorem (3) alone is a consequence of actual tame contact plus ordinary p. No external squarefree, primitive-divisor-existence, or conjectural distribution theorem is invoked; ordinary source existence here is not claimed (multiplicity may exceed one). No general square-owner contradiction follows from these coindex congruences.