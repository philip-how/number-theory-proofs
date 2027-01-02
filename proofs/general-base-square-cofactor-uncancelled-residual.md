# General-base near-square residual quotient theorem by bounded-orbit S-unit finiteness

2 January 2027. AI-assisted partial proof. This extends the new actual depth-two uncancelled-residual theorem from dyadic shifts to arbitrary fixed integer bases and indeed fixed finite prime support of the large square root. It uses the classical S-unit theorem only for bounded normalization menus; no effective growing-k conclusion in arbitrary bases is made.

## 1. General setting and result

Fix nonzero integer N and finite set S_0 of rational primes. Consider positive integers X,z,D with

    X²−D z²=N,   z>1,   gcd(X,z)=1,

and X an S_0-unit (every prime divisor belongs to S_0), with X→∞. Necessarily D is nonsquare for all large X, by the fixed difference-of-squares argument. For primitive u,v>0 let θ=√D, B=Dv²−u²≠0, b=|B|≤u²/2, G=gcd(b,u²), E=b/G.

**Bounded-orbit lemma.** For each fixed K, for all sufficiently large X the degree-one coefficient of

    γ_k=(X−z√D)(u−v√D)^−k

is nonzero for every k=1,…,K, except the exact ratio (u,v)=(X,z) and the explicit inherited branch

    N=s²>0 (integer s>0),  k=2,  σ=sgn B,
    X−σ s=u z/v,   b=2suv/z.                            (1)

This requires no dyadic restriction, no assumption on the factorization or signs of B and N, and is uniform over all primitive u,v satisfying the actual equation. In the integer-center case v=1 the exact ratio is impossible. In the inherited branch z² divides the half-index limb X−σ s when z is odd; if z is even, its odd part squared divides that limb. More generally the rational inherited branch has v|z, w=z/v, X−σ s=u w, b=2su/w, with w|2u. The odd parts of v,w are coprime and their squares respectively divide X+σ s and X−σ s. No assertion about the assignment of their 2-parts is needed.

Consequently, outside (1), the following full integer and rational quotient theorems hold:

* Fixed 0<δ_X≤1, 0≤β<2, u≥X^δ_X, v=1, b≤u^β. Put σ_0=1−β/2. Then log E/log u≥min{σ_0,δ_X σ_0²}−o(1), meaning the profile E≤u^η is excluded for each fixed positive η below that bound.
* Fixed λ_X>0, 0≤ε<1, 0≤ν<(1−ε)/2, D≥X^λ_X, 2≤u≤X, v≤D^ν, b≤D^ε. Then E≤D^η is excluded for every fixed
    0<η<min{(1−ε)/2, λ_X(1−ε)[(1−ε)/2−ν]/2}.
  The exact ratio is retained, and the inherited branch (1) if N>0.

In particular for actual A^n+c=z² M, fixed A≥2, c≠0 coprime to A, write j=n mod2, X=A^((n+j)/2), D=A^j M, N=−A^j c. There are only two possible fixed N, so all conclusions apply with S_0 the prime divisors of A. Positive c has no inherited branch. For negative c, (1) requires A^j |c| a square, equivalent to |c| square and A^j square under coprimality; the inherited limb is A^(j/2)(A^(n/2)−σ√|c|), which may include a fixed A-supported factor but gcd(z,A)=1. With u≥A^(δ n) or D≥A^(λ_0 n), the previous bounds become δ_X=2δ, λ_X=2λ_0 in limiting strict inequalities, giving exactly the corresponding dyadic polynomial and rational quotient windows in these arbitrary bases. If gcd(A,c)>1 the statement as written requires gcd(X,z)=1, not asserted generally.

## 2. A fixed-polynomial S-unit lemma

Let F(T) be a fixed nonconstant rational polynomial with at least two distinct algebraic roots, S_1 a fixed finite set of rational primes. There are only finitely many rationals T integral outside S_1 with F(T) a nonzero S_1-unit.

Proof: choose a fixed number field containing two distinct roots α_1,α_2 and all other roots of F. Enlarge to a finite set S of places including the places above S_1, infinite places, and those where the leading coefficient or any root is not integral (include leading coefficient's divisors as well). For every place outside S, T and all roots are integral, and F(T) is a unit. Factoring F(T) gives all T−α_i local units, because their valuations are nonnegative and their total weighted multiplicity sum is zero. Thus all T−α_i are global S-units and are nonzero. Enlarge S once more to include the divisors of α_2−α_1. Then

    (T−α_1)/(α_2−α_1) − (T−α_2)/(α_2−α_1) =1

is a nondegenerate equation in two S-units, which has finitely many solutions by the classical finite-rank theorem of Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Ann. Math. 155 (2002), 807–836, https://annals.math.princeton.edu/2002/155-3/p04. Either coordinate determines T. This proves the lemma without needing rational-root numerators to be S-smooth.

## 3. Eliminate bounded rational Pell orbits

Suppose γ_k is rational. Conjugating the exact identity gives

    X+zθ=C (u+vθ)^k,   C∈Q_{>0},
    N=C² (−B)^k.                                       (2)

If k=1, the primitive ratios and gcd(X,z)=1 force C=1 and exact (u,v)=(X,z).

If k=2h+1≥3 odd, write σ=sgn B (so sign N=−σ), C_0=|N|>0. Norm gives s_0=√(C_0/b)∈Q_{>0}, C=s_0/b^h. Put T=s_0 u>0; then (s_0 v θ)²=T²+σ C_0, and (2) becomes

    X+zθ=C_0^−h (T+√(T²+σ C_0))^(2h+1),
    C_0^h X=P(T),
    P(T)=∑_{i=0}^h binom(2h+1,2i)
                      T^(2h+1−2i)(T²+σ C_0)^i.          (3)

This is a fixed integer polynomial (given N and bounded k), of degree 2h+1, leading coefficient 2^(2h), zero constant term. Its coefficient of T^(2h−1) is σ C_0 times the strictly positive sum ∑_{i=1}^h i binom(2h+1,2i); hence it is not a monomial. A polynomial with root 0 and nonzero coefficient below the leading degree has at least one second distinct complex root. The rational root theorem applied to P(T)−C_0^h X implies the denominator of T divides 2^(2h), regardless of its numerator. The right side of (3) is an S-unit with S supported on the fixed primes of N and S_0. By the lemma in §2 only finitely many T, hence X, occur. This excludes all bounded odd k≥3 at large X, simultaneously in either sign.

If k=2h even, the norm gives N=s²>0 with positive integer s, C=s/b^h. Put

    F=(u+vθ)²/b,   Y=(F+F^−1)/2=2u²/b+σ≥3.

Norm F=1 and (2) yields X=s C_h(Y), where C_h is the Chebyshev trace polynomial C_0=1,C_1=Y,C_{h+1}=2Y C_h−C_{h−1}. For fixed h≥2 it has h distinct complex roots (indeed the real cosines cos((2i−1)π/(2h)) for 1≤i≤h). The rational root theorem applied to s C_h(Y)−X bounds the denominator of Y by s 2^(h−1). Also C_h(Y)=X/s is an S-unit outside the fixed prime set. The same lemma shows only finitely many Y, hence X, for each fixed h≥2. The bounded set of exponents leaves exactly h=1, k=2, when

    X=s(2u²/b+σ),    z=2suv/b.

This gives (1). Since gcd(X,z)=1 and z² divides X²−s², also gcd(z,s)=1. From X−σ s=u z/v we get v|z; writing w=z/v gives b=2su/w, hence w|2u. For every odd prime p|z, the two factors X±σ s are coprime at p, as their gcd divides 2s. If p|w, the first factor is divisible by p. If p also divides v, then p∤u by primitiveness and its valuation in X−σ s would be v_p(w), too small to accommodate the entire 2v_p(z). Thus the odd parts of v,w are disjoint. If p|v and p∤w, the first factor is a unit at p, so v_odd² divides the second. If p|w, w_odd² divides the first by the same no-sharing argument. With v=1 and odd z this gives the whole inherited limb. This proves the bounded-orbit lemma.

## 4. Transfer of quotient inequalities

The previous depth-two quotient proof used no property of base 2 except nonvanishing of this degree-one coefficient for finitely many k outside the exact/inherited branches. Its denominator estimate and top archimedean estimate apply to X²−D z²=N verbatim:

    Q≤b^k/G^((k−1)/2),
    |Qγ_1|≤H^k Q v [ X/u^(k+1)+u^(k−1)/(X b^k) ].

For integer centers u≥X^δ_X, ρ=log X/log u∈[1,1/δ_X]. Set g=log G/log u, d=log E/log u, s_1=1−g/2≥σ_0=1−β/2. The two terms tend to zero if (k−1)s_1<ρ<(k+1)s_1−kd. For d≤η, divide by s_1, cap η/σ_0<1, and choose K=ceil(σ_0/η). The overlapping open intervals cover the compact limiting range because η<δ_X σ_0². The bounded-orbit lemma gives nonzero |Qγ_1|≥1 outside its exceptions, contradiction.

For rational centers put x=log_D v∈[0,ν], t=log_D b∈[0,ε], g=log_D G, d=t−g, s_1=(1−g)/2+x, R=log_D X≤1/λ_X, y=R−x≥1/2+o(1) by u≤X. Actual log_D u=1/2+x+o(1). The strict inequalities are

    (k−1)s_1<y<k s_1+T−k d,   T=s_1−2x.

Uniform s_1≥(1−ε)/2, T≥(1−ε)/2−ν>0. With d capped by η choose K=ceil(T/η). The last upper endpoint is at least T s_1/η>1/λ_X under the claimed bound, intervals overlap consecutively for k<K, and boundedness/compactness gives a uniform strict margin. Again the bounded-orbit lemma contradicts integrality for the finite k menu. This proves both transfers.

The earlier effective subexponential argument requires growing-k orbit exclusion, so is not transferred by this bounded-k lemma. All results concern structured actual near-square cofactors, not a generic owner exclusion.
