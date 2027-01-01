# Actual shifted-factorial exterior owners: unrestricted-base logarithmic screens and deep local endpoint blocks

AI-assisted partial research, 1 January 2027. The results here concern genuine actual cofactors of n!+c, with fixed nonzero integer c, and extend the earlier polynomial-base endpoint logarithmic screens to unrestricted moving exterior owner and block-base heights. In particular they reach several stretched-exponential owner regimes on the indicated profiles. They do not say that arbitrary actual cofactors have these profiles or prove fixed-shift squarefree infinitude.

## 1. Fixed-prime logarithmic input

For a nonzero rational number r=a/d in lowest terms write h(r)=log max(|a|,|d|). The primary input is Y. Bugeaud and M. Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), J. Number Theory 61 (1996), 311–342, Corollary 1 (fourth PDF page). For multiplicatively independent positive rational ℓ-units α,β, positive integer exponents e,f, and real H1≥max(h(α),log ℓ), H2≥max(h(β),log ℓ), its rational degree-one, residue-degree-one specialization is
```
 v_ℓ(α^e−β^f) ≤ [24ℓ/(log ℓ)^4] H1 H2
               × max(log(e/H2+f/H1)+loglog ℓ+0.4, 10 log ℓ, 10)^2.
```
All valuations are normalized by v_ℓ(ℓ)=1. We use the refined exponent parameter as displayed, especially its inverse dependence on the assigned logarithmic heights.

We also use the following elementary dependence reduction. If an integer b>1 and a positive rational R are multiplicatively dependent, they have the form b=a^u,R=a^w for integer a≥2,u≥1,w∈Z: take the primitive integer prime-exponent vector of b. If a is an ℓ-unit and a^j≠1, ordinary LTE gives
```
 v_ℓ(a^j−1) ≪ ℓ log a+log(2+|j|)/log ℓ+1.
```
For odd ℓ use the order of a modulo ℓ, at most ℓ−1, then LTE when it divides j (otherwise valuation zero). For ℓ=2 use the odd-base LTE formula; negative j has the same depth as |j|. Constants here are uniform in the varying local prime.

## 2. Actual single exponential endpoint: the fixed-bank product bound

Fix M>0. Let F=n!, N=F+c>0, p>n an actual exterior prime with p²|N, and actual Q=N/p². Suppose
```
 Q=U b^k+V,   U≥1, log U≤M n, b≥2, k≥0, |V|≤Q,
 R=(c−p² V)/(p² U),   A=1+log b,   D=1+h(R).
```
All parameters other than c,M may move, with no bound on p or b. There is κ=κ(c,M)>0 such that for all sufficiently large n,
```
 A D > κ n/(loglog n)^2.                                (1)
```

The exact identity is F/(p²U)=b^k−R, and R≠0 since p²>|c|. As b^k=(Q−V)/U≤2Q, we have k log b≤O(n log n), k≤O(n log n/A), allowing k=0.

Choose a finite bank E of rational primes with Σ_(ℓ∈E)logℓ/(ℓ−1)>2M+2. Legendre gives v_ℓ(F)=n/(ℓ−1)+O_ℓ(log n), and p is coprime to every fixed ℓ∈E eventually. Some such ℓ must have v_ℓ(U)≤v_ℓ(F)/2 (otherwise log U>Mn), so
```
 T=v_ℓ(b^k−R)≥δ n                                      (2)
```
with fixed δ>0.

Assume a violation of (1). Then A,D=o(n) and |v_ℓ(R)|≤h(R)/logℓ=o(n). Consequently the valuations of b^k and R must coincide, g=k v_ℓ(b)=v_ℓ(R)≥0. Put b0=b/ℓ^v_ℓ(b), R0=R/ℓ^g. Both are units, b0 integer with log b0≤log b, h(R0)≤2h(R), and
```
 v_ℓ(b0^k−R0)=T−g≥(δ−o(1))n.
```
If k=0 or b0=1, the elementary rational-height bound for the nonzero difference 1−R0 contradicts this. Otherwise let β=|R0|. Squaring gives b0^(2k)−β² nonzero and of at least the displayed valuation: the possible exceptional R0=−b0^k has depth at most one, and R0=b0^k would contradict F>0.

If b0,β are dependent, the reduction in §1 gives exponent j=2(uk−w) with 0<|j|≤O(n log n), since k log b≤O(n log n), h(β)=o(n). At fixed ℓ the resulting bound O_ℓ(A+log n)=o(n) contradicts (2). In the independent case apply §1 with H1=C_E A,H2=C_E D, exponents 2k,2. Write t=A D and L=n log n. The refined parameter 2k/H2+2/H1≪L/t under the supposed violation. Thus the valuation is ≤C_E' t log²(C_E'' L/t), enlarging fixed constants harmlessly.

For 1≤t≤κ n/(loglog n)^2 the function t log²(C_E'' L/t) is increasing when n large, since its derivative has sign log(C_E'' L/t)−2>0. At the upper endpoint its logarithmic factor is loglog n+2logloglog n+O_κ,E(1)=(1+o(1))loglog n. Hence the valuation is ≤(C_E'+o(1))κ n, contradicting (2) on choosing κ sufficiently small. This proves (1).

Since h(R)≤2log p+log(2+U+|V|)+O_c(1), for b=p a sufficiently small fixed κ' excludes the actual representation when
```
 (1+log p)[1+2log p+log(2+U+|V|)]
          ≤κ' n/(loglog n)^2.
```
For fixed U,V this gives a genuine growing-exponent cofactor exclusion Q=U p^k+V throughout n<p≤exp(κ''sqrt(n)/loglog n), with κ''>0 fixed, not merely polynomial owner height.

## 3. Unrestricted leading height: growing bank and simultaneous trailing-block mass

Keep the representation of §2 but remove the bound on log U. Retain A,D,t=A D, and suppose along a sequence t≤n^(β+o(1)) for fixed 0≤β<1. For every fixed 0<θ<(1−β)/2, uniformly at all primes ℓ≤n^θ,
```
 v_ℓ(U) ≥(1−o(1)) n/ℓ,
 v_ℓ(p² V−c) ≥(1−o(1)) n/ℓ.                            (3)
```
Consequently
```
 liminf log U/log F ≥(1−β)/2,
 liminf log|p² V−c|/log F ≥(1−β)/2.                      (4)
```
Moreover v_ℓ(V)=v_ℓ(c) throughout the bank for large n (p is an ℓ-unit); V=0 is impossible. If log p=o(log F), then liminf log|V|/log F≥(1−β)/2 as well. In that sub-factorial owner-height regime the actual gap in any ordinary nonoverlapping representation 0≤V<b^k satisfies
```
 limsup (k log b−log max(1,V))/log F ≤β.
```
This extends the older polynomial-base statement to product-height exponents; for example log b≤n^α,h(R)≤n^γ with fixed α+γ<1 satisfy the hypothesis (β=α+γ).

For completeness a uniform bound at all ℓ≤n is
```
 T_ℓ=v_ℓ(F/(p²U)) ≤ D/logℓ + C ℓ t (log n)^4.           (5)
```
If T_ℓ≤h(R)/logℓ this is immediate. Otherwise strip the common depth g as in §2, which now satisfies g≤h(R)/logℓ (still exact even for a moving ℓ). If the post-strip value is 1−R0 or the opposite-sign exceptional case, use the elementary bound as above. The dependent case is ≤O(ℓ A+log n), since k log b≤O(n log n) and h(R0)≤2h(R)≤2n eventually. In the independent case assign H1=O(A+logℓ),H2=O(D+logℓ), both at least the necessary logarithmic heights. Then H1H2≪t(log n)^2 and the refined parameter max has size O(log n), as ℓ≤n,k≤O(n log n). The ℓ-dependent coefficient in §1 is at most Cℓ. This proves (5), including the stripped depth.

For ℓ≤n^θ the second term of (5) divided by n/ℓ is O(n^(2θ+β−1+o(1))(log n)^4)=o(1); the first term is also o(n/ℓ). Legendre and p>n give v_ℓ(U)=v_ℓ(F)−T_ℓ≥(1−o)n/ℓ. As p²V−c=−p²UR and |v_ℓ(R)|≤h(R)/logℓ=o(n/ℓ), the second line of (3) follows. For fixed c this depth exceeds v_ℓ(c), yielding v_ℓ(V)=v_ℓ(c) by the exact relation. Weighted Mertens, Σ_(ℓ≤n^θ)logℓ/ℓ=(θ+o(1))log n, gives (4) by letting the fixed θ approach (1−β)/2. With log p=o(log F), height inequality |p²V−c|≤p²|V|+|c| transfers the mass to |V|. In the ordinary gap case Q≥U b^k, so k log b−log V≤log(F+|c|)−log U−log V, proving its bound.

A finer usable local form of (5) is
```
 T_ℓ ≪ D/logℓ+ℓ t(1+W/logℓ)^2,
 W=max(1,log(C n log n/t)).
```
Indeed H1H2≪t(logℓ)^2 for ℓ≥2, and the max in §1 is O(W+logℓ) by the refined k upper bound, yielding the displayed cancellation of logℓ factors. The direct-height/dependent bounds are contained: tW²≫log n since t≤n eventually. Thus any Z→∞, Z≤n with (Z²t/n)(1+W/log Z)^2→0 gives the uniform lower valuations (3) for every ℓ≤Z and log U,log|p²V−c|≥(1−o)n log Z. The monotonicity of x²(1+W/log x)^2 for x≥3 and bounded ℓ=2 comparison give uniformity; the condition also implies Z=o(sqrt n). No such Z is asserted for every near-critical t.

## 4. Exact rational anchor and deep interior-prime perturbations

Now allow an actual h-depth exterior divisor p^h|N, h≥2, Q=N/p^h. Suppose
```
 Q=B0+W0,     B0,W0 integers, q fixed prime,
 T=min(v_q(F),v_q(B0)),
```
with v_q(0)=∞. The discarded block B0 may be enormous and have arbitrary sign. Actual identity
```
 p^h W0−c=F−p^h B0 ≠0
```
has q-depth at least T. Nonzero follows p^h>|c|. It requires no Archimedean control of B0.

Suppose W0=P(p) with P∈Z[T] (here T is a polynomial variable), arbitrary moving degree and coefficients, and G(X)=X^h P(X)−c has an exact integer root a, G=(X−a)^m H(X) with H(a)≠0,m≥1. If p≡a modq and H(a) is a q-unit, then H(p) is a unit and m v_q(p−a)=v_q(G(p))≥T; hence |p−a|≥q^(T/m). If s=v_q(H(a))>0 and v_q(p−a)>s, same argument gives |p−a|≥q^((T−s)/m). Since a^h P(a)=c, |a| is bounded by fixed |c|. In particular q=2 is automatic for odd a and odd exterior p. At h even, P(±1)=c and P'(±1) odd gives a simple unit root and p≥2^T−1.

A broad concrete family is any odd fixed nonzero c, even h≥2, any positive odd U, k≥0, and actual
```
 Q=B0+U p^k+(c+U),    v₂(B0)≥2.
```
Put e=k+h. If e even, the owner polynomial G(p)=U p^e+(c+U)p^h−c≡2U≡2 mod4, contradicting F−p^h B0≡0 mod4. If e odd, G(−1)=0 and G'(−1)=Ue−h(c+U) odd. Thus p+1≥2^min(v₂(F),v₂(B0)). For v₂(B0)≥δ n, fixed 0<δ≤1, all sufficiently large actual p≤exp((δ log2−ε)n) are excluded for every fixed ε>0, independently of the moving coefficients U, degrees k,h, or the size of B0. In particular when B0=0, c=U=1,h=2, the actual cofactor p^k+2 is excluded throughout the entire subexponential p range.

For an additional exact plus-anchor condition with h=2, c odd, U positive fixed odd, V=c−U, B0=0, write e=k+2. Odd e gives root +1 and simple odd derivative, forcing p−1≥2^v₂(F). Even e=2m instead gives
```
 F=(p²−1)(U S_m(p²)+V), S_m(w)=1+w+...+w^(m−1).
```
At each ℓ|p²−1, LTE (including ℓ=2 as p²≡1 mod8) gives v_ℓ(S_m(p²))=v_ℓ(m). If V≠0 and v_ℓ(U)+v_ℓ(m)≠v_ℓ(V), then v_ℓ(F)=v_ℓ(p²−1)+min of these two valuations. Both ℓ=2 and ℓ=3 divide p²−1 for exterior p. Thus any subexponential-p actual exception with fixed U,V≠0, even e, must have v₂(U)+v₂(m)=v₂(V) and v₃(U)+v₃(m)=v₃(V) simultaneously. Otherwise one factor p±1 is exponential from the full fixed-prime depth (at ℓ=2 the other factor has depth exactly1). For V=0 with fixed U, LTE gives v_ℓ(F)=v_ℓ(p²−1)+v_ℓ(U)+v_ℓ(m), where v_ℓ(m)=O(log n) by e log p=O(n log n), so subexponential p is excluded here too.

## 5. Deep local unit exponential block, including almost-exponential owner screens

Suppose in the deep-block identity §4 that W0=V b^k, V nonzero signed integer, b≥2,k≥0 and q∤b V c. Let R=c/(p^h V), A=1+log b, D=1+h(R), t=A D. The exact nonzero b^k−R is of q-depth at least T. The same sign/independence argument of §2, now without stripping (both q-units), gives
```
 T ≪_q t [1+log(2+k/D)]².                               (6)
```
This bound does not require any Archimedean bound on B0,k. For k=0 the rational-height bound suffices; if R=−b^k the depth is at most one. In the dependent case exponent magnitude ≤O(kA+D), so LTE gives O_q(A+log(2+kA+D)), contained in (6) because A,D≥1 and log(k+1)≤log D+log(2+k/D). In the independent case use exponents 2k,2, heights O_q(A),O_q(D); the refined exponent parameter is O_q(1+k/D).

If |B0|≤C0 Q with fixed C0≥1, then |V|b^k≤(1+C0)Q, so k≤O(n log n/A). Hence if T≥δ n, fixed δ>0, the monotonic product argument of §2 gives
```
 (1+log b)(1+h(c/(p^h V))) ≫_(q,c,C0,δ) n/(loglog n)^2.
```
This applies e.g. to a genuine actual sum Q=U a^j+V b^k with two huge exponential blocks of positive magnitudes, q|a,q∤U,b,V,c, and j v_q(a)≥δ n, irrespective of a's moving base height. One block vanishes to high q-depth; the other is a unit exponential.

If b=p^s for integer s≥1, absorb p^h into exponent m=h+sk. Then q-unit exponential V p^m−c has reduced ratio c/V, rather than c/(p^h V), and m log p≤O(n log n) under the same Archimedean bound. For T≥δ n this yields
```
 (1+log p)(1+h(c/V)) ≫ n/(loglog n)^2.
```
In particular fixed V,c exclude p≤exp(κ n/(loglog n)^2), with sufficiently small fixed κ. If q=2 and c/V=±1, elementary LTE is stronger: for c/V=1, odd m gives v₂(p^m−1)=v₂(p−1), and even m gives max(v₂(p−1),v₂(p+1))+v₂(m); for c/V=−1, odd m gives v₂(p+1) and even m only depth one. Thus for T>1,
```
 p+1≥2^(T−v₂(m)).
```
As m=O(nlogn) under the Archimedean bound, T≥δ n implies log p≥(δ log2−o(1))n. This covers any actual cofactor Q=B0+V p^k with c/V=±1, v₂(B0)≥δ n, and |B0|≤C0 Q, even if B0 has arbitrary factorial-sized magnitude. Without the Archimedean bound the exact lower T−v₂(m) remains valid, but m could be enormous and must not be dropped.

## 6. Exact scope

These are restrictions on actual multiplicative cofactor representations and actual deep local profiles, not comparisons to moving synthetic shifts. Crucially none forces an arbitrary actual cofactor into these forms. For instance changing a signed polynomial P representing Q=P(p) by (X−p) times an integer polynomial preserves Q, but changes P(a) only by a multiple of a−p; if P(a)=c is imposed then its derivative parity at an odd anchor is fixed by (P(p)−P(a))/(p−a), not freely adjustable. Similarly a congruence to an owner-base power modulo a huge interior prime power may have only an enormous least exponent; unrestricted exponents/cancellation can evade the Archimedean bounds in §5. All singleton and fixed-shift squarefree-infinitude claims remain open.
